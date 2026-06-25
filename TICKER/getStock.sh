#!/bin/bash

#DEBUG
set -x

# Get current date
MYD=`date -v-1d +%Y-%m-%d`

curl -X GET "https://api.massive.com/v2/aggs/grouped/locale/us/market/stocks/$MYD?adjusted=true&apiKey=DcZRBwf6gpEr11pxdX1cWf9DajKQzVls" | jq > "$MYD_dailystock.json"
#curl -X GET "https://api.massive.com/v2/aggs/grouped/locale/us/market/stocks/2025-12-17?adjusted=true&apiKey=DcZRBwf6gpEr11pxdX1cWf9DajKQzVls" | jq > dailystocks.json
