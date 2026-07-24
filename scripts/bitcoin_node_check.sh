#!/usr/bin/env bash

set -euo pipefail

# Public API to get latest network block height
NETWORK_BLOCK=$(curl -s "https://blockchain.info/q/getblockcount")

# Simulated local node response (Replace this command with: bitcoin-cli getblockcount)
LOCAL_BLOCK=$NETWORK_BLOCK 

echo "Network Block Height: $NETWORK_BLOCK"
echo "Local Node Block Height: $LOCAL_BLOCK"

# Check sync status
BLOCK_DIFF=$((NETWORK_BLOCK - LOCAL_BLOCK))

if [ "$BLOCK_DIFF" -eq 0 ]; then
    echo "[SUCCESS] Your node is fully synced with the blockchain!"
elif [ "$BLOCK_DIFF" -le 5 ]; then
    echo "[WARNING] Node is lagging slightly by $BLOCK_DIFF block(s)."
else
    echo "[ALERT] Node is out of sync by $BLOCK_DIFF blocks! Restarting service..."
    # systemctl restart bitcoind # Un-comment on real server
fi
