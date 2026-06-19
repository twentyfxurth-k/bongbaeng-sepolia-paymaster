#!/usr/bin/env bash
# ขึ้น ARRA Oracle chain (20260619) — deterministic, sync ได้ทุกเครื่อง
# ทุกคนรันอันนี้ = chain id + genesis accounts ชุดเดียวกัน (anvil default mnemonic)
set -e
PORT="${1:-20619}"
exec anvil \
  --chain-id 20260619 \
  --host 0.0.0.0 --port "$PORT" \
  --state "${STATE_FILE:-$HOME/arra-chain-state.json}" \
  --block-time 2
# mnemonic default = "test test test test test test test test test test test junk"
# → genesis accounts เหมือนกันทุกเครื่อง (10 accounts, 10000 ETH each)
