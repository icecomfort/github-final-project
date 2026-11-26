#!/bin/bash
# This script calculates simple interest given principal,
# annual rate of interest and time period in years.
# Do not use this in production. Sample purpose only.
# Author: Upkar Lidder (IBM)
# Additional Authors:
# icecomfort

echo "Enter the principal:"
read -r p || exit 1
echo "Enter time period in years:"
read -r t || exit 1
echo "Enter rate of interest per year:"
read -r r || exit 1

number='^([0-9]+([.][0-9]*)?|[.][0-9]+)$'
if ! [[ $p =~ $number && $t =~ $number && $r =~ $number ]]; then
    echo "Enter nonnegative numbers for principal, time, and rate." >&2
    exit 1
fi

s=$(echo "scale=2; $p * $t * $r / 100" | bc) || exit 1
echo "The simple interest is:"
echo "$s"
