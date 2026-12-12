#!/usr/bin/env bash
set -euo pipefail
SITE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
needs_setup=0
command -v getfacl >/dev/null || needs_setup=1
for user in dana yossi noa; do
    getent passwd "$user" >/dev/null || needs_setup=1
done
for helper in linux_users.py linux_access.py; do
    if ! sudo -n /usr/bin/python3 -I "/usr/local/lib/bit-cafe/$helper" --check >/dev/null 2>&1; then
        needs_setup=1
    fi
done
if [ "$needs_setup" -eq 1 ]; then
    bash "$SITE_DIR/setup.sh"
fi
bash "$SITE_DIR/start.sh"
python3 - <<'CHECK'
import time
from urllib.request import urlopen
for attempt in range(40):
    try:
        with urlopen('http://127.0.0.1:8080/login.html',timeout=1) as response:
            if response.status == 200:
                print('BIT login page is ready on port 8080. Open it from Ports.')
                break
    except OSError:
        pass
    time.sleep(0.25)
else:
    raise SystemExit('BIT server did not become ready. Check /tmp/bit-cafe-<uid>/server.log')
CHECK
