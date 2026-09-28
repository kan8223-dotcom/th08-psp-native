#!/usr/bin/env bash
# v0.4.1: public r249 native GE / MECC audio with the Scarlet Team shot fix.
# Keep diagnostic logs and CPU usage graphs disabled in the public product.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
exec bash tools/build_go_r249_release_20260922.sh \
  TH08_PSP_LOGGING=0 TH08_PSP_USAGE_METER=0 \
  TH08_PSP_BUILD_ID=r249T-scarletfix-nolog-20260928 \
  'PSP_EBOOT_TITLE=Touhou 8 PSP Native (Go v0.4.1)' "$@"
