#!/bin/bash
set -euo pipefail

curl -LO https://github.com/RXTX4816/cockpit-compose/releases/latest/download/cockpit-compose-latest.tar.gz
curl -LO https://github.com/RXTX4816/cockpit-compose/releases/latest/download/cockpit-compose-latest.tar.gz.sha256
sha256sum -c cockpit-compose-latest.tar.gz.sha256
tar -xzf cockpit-compose-latest.tar.gz
mkdir -p /usr/share/cockpit/cockpit-compose
cp -r cockpit-compose/* /usr/share/cockpit/cockpit-compose/
