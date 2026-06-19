#!/usr/bin/env bash
set -euo pipefail
RPC="${RPC_URL:-https://ethereum-sepolia-rpc.publicnode.com}"
case "${1:-help}" in
  deploy)  echo "🐆 deploy paymaster → Sepolia (RPC=$RPC)"; echo "TODO: forge create VerifyingPaymaster" ;;
  balance) cast balance "${2:?addr}" --rpc-url "$RPC" ;;
  help|*)  echo "usage: deploy | balance <addr>" ;;
esac
