#!/usr/bin/env bash

# Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo "Error: 'jq' is required. Install it using: sudo apt install jq"
    exit 1
fi

COIN="${1:-bitcoin}"  # Default to bitcoin if no argument passed
CURRENCY="${2:-usd}"  # Default to USD

echo "Fetching live price for $COIN in $CURRENCY..."

# Fetch API data from CoinGecko
RESPONSE=$(curl -s "https://api.coingecko.com/api/v3/simple/price?ids=${COIN}&vs_currencies=${CURRENCY}")

# Extract price using jq
PRICE=$(echo "$RESPONSE" | jq -r ".${COIN}.${CURRENCY}")

if [ "$PRICE" != "null" ]; then
    echo "=========================================="
    echo " Current Price of ${COIN^^}: \$${PRICE} ${CURRENCY^^}"
    echo " Updated at: $(date +'%Y-%m-%d %H:%M:%S')"
    echo "=========================================="
else
    echo "Error: Could not fetch price. Make sure coin name '$COIN' is correct."
fi
