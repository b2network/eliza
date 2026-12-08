#!/bin/bash
for i in $(seq 1 20); do
  curl -s -m 5 -X PATCH -H "recaptcha-v3-response: test" "https://testnet-backend.bsquared.network/api/v2/tokens/0xf3514202e0297ebf4272376d19b3b47d8eaf3b2f/instances/$i/refetch-metadata" >/dev/null 2>&1
  sleep 1
done
