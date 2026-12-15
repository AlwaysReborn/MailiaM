#!/bin/sh
#
# SPDX-FileCopyrightText: 2026 AlwaysReborn
# SPDX-License-Identifier: AGPL-3.0-only
#
set -eu

CONTAINER="${1:-test-container}"

echo "=== 1. Checking container '${CONTAINER}' ==="
if ! docker inspect "${CONTAINER}" >/dev/null 2>&1; then
    echo "FAIL: Container '${CONTAINER}' does not exist." >&2
    exit 1
fi

echo "=== 2. Refreshing and cleaning container ==="
docker exec "${CONTAINER}" sh -c '
    # Ensure sudo shim exists if missing
    if ! command -v sudo >/dev/null 2>&1; then
        printf "#!/bin/sh\nexec \"\$@\"\n" > /usr/bin/sudo && chmod +x /usr/bin/sudo
    fi
    # Stop and clean any previous installation
    service mailiam stop >/dev/null 2>&1 || true
    killall mailiam >/dev/null 2>&1 || true
    rm -rf /etc/mailiam /var/lib/mailiam /var/log/mailiam \
           /usr/local/bin/mailiam* /etc/init.d/mailiam /var/run/mailiam.pid \
           /etc/stalwart /var/lib/stalwart /var/log/stalwart
    userdel mailiam >/dev/null 2>&1 || true
'

echo "=== 3. Running install.sh from GitHub ==="
docker exec "${CONTAINER}" sh -c '
    sudo sh -c "$(curl -fsSL https://raw.githubusercontent.com/AlwaysReborn/MailiaM/main/install.sh)" -- -y
'

echo "=== 4. Verifying service status ==="
docker exec "${CONTAINER}" service mailiam status

echo "=== 5. Waiting for HTTP listener to be ready ==="
TRIES=0
while [ "$TRIES" -lt 30 ]; do
    if docker exec "${CONTAINER}" curl -s -o /dev/null http://127.0.0.1/admin; then
        break
    fi
    sleep 0.5
    TRIES=$((TRIES + 1))
done

if [ "$TRIES" -ge 30 ]; then
    echo "FAIL: Timed out waiting for HTTP listener on 127.0.0.1" >&2
    exit 1
fi

echo "=== 6. Verifying /admin HTTP endpoints ==="
# Test 302 redirect from /admin to /admin/
ADMIN_REDIRECT=$(docker exec "${CONTAINER}" curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1/admin)
if [ "${ADMIN_REDIRECT}" != "302" ]; then
    echo "FAIL: Expected HTTP 302 on /admin, got ${ADMIN_REDIRECT}" >&2
    exit 1
fi

# Test 200 OK on /admin/ and check HTML structure
ADMIN_HTML=$(docker exec "${CONTAINER}" curl -s http://127.0.0.1/admin/)
case "${ADMIN_HTML}" in
    *'<base href="/admin/"'*'assets/index-'*'.js'*)
        echo "ok: /admin/ HTML assets verified"
        ;;
    *)
        echo "FAIL: /admin/ HTML missing expected WebUI assets" >&2
        exit 1
        ;;
esac

# Test OAuth discovery endpoint used by the username prompt
DISCOVERY_JSON=$(docker exec "${CONTAINER}" curl -s http://127.0.0.1/api/discover/admin)
case "${DISCOVERY_JSON}" in
    *'"authorization_endpoint":"/login"'*)
        echo "ok: /api/discover/admin endpoint verified"
        ;;
    *)
        echo "FAIL: /api/discover/admin did not return expected auth endpoint" >&2
        exit 1
        ;;
esac

echo "=== 7. Verifying UI render (headless browser) ==="
CONTAINER_IP=$(docker inspect "${CONTAINER}" --format '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}')
if command -v google-chrome >/dev/null 2>&1; then
    DOM=$(google-chrome --headless=new --dump-dom --virtual-time-budget=5000 --no-sandbox "http://${CONTAINER_IP}:80/admin/" 2>/dev/null)
    case "${DOM}" in
        *'Enter your account name to continue'*'id="username"'*)
            echo "ok: WebUI rendered username/email input prompt successfully"
            ;;
        *)
            echo "FAIL: WebUI DOM missing username input" >&2
            exit 1
            ;;
    esac
else
    echo "google-chrome not found on host, skipped headless DOM check."
fi

echo "=== ALL E2E CHECKS PASSED ==="
