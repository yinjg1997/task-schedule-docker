#!/bin/bash
set -e

pip install -i https://mirrors.tencent.com/pypi/simple playwright==1.58.0 patchright==1.58.2
playwright install chromium
playwright install-deps chromium
patchright install chromium

exec /bin/bash /app/bin/docker-init.sh