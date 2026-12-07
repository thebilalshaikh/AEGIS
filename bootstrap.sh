#!/bin/bash
set -euo pipefail

install -d -m 0755 /srv/aegis
printf 'AEGIS served by %s\n' "$(hostname)" > /srv/aegis/index.html
printf 'ok\n' > /srv/aegis/health
chmod 0644 /srv/aegis/index.html /srv/aegis/health

cat > /etc/systemd/system/aegis-web.service <<'UNIT'
[Unit]
Description=AEGIS lab HTTP server
After=network.target

[Service]
DynamicUser=yes
AmbientCapabilities=CAP_NET_BIND_SERVICE
ExecStart=/usr/bin/python3 -m http.server 80 --bind 0.0.0.0 --directory /srv/aegis
Restart=on-failure

[Install]
WantedBy=multi-user.target
UNIT

systemctl daemon-reload
systemctl enable --now aegis-web.service
