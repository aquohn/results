#!/usr/bin/env bash

for f in 1_* 2_* 3_*; do
	openssl dgst -sha256 -mac HMAC -macopt "hexkey:$(cat 20261212.key)" "$f";
done
printf "\n%s\n" "Commitment: https://www.linkedin.com/feed/update/urn:li:activity:7537490088142872576/"
