#!/usr/bin/env bash
set -euo pipefail

# Calculate simple interest: SI = (principal * rate * time) / 100

validate_number() {
    local value="$1"
    local label="$2"

    # Match non-negative integers or decimals (e.g., 1000, 5.5, .5)
    if [[ ! "$value" =~ ^([0-9]+(\.[0-9]*)?|\.[0-9]+)$ ]]; then
        echo "Error: $label must be a non-negative number." >&2
        exit 1
    fi
}

read -r -p "Enter the principal amount: " p
validate_number "$p" "Principal amount"

read -r -p "Enter the annual rate of interest (%): " r
validate_number "$r" "Rate of interest"

read -r -p "Enter the time period (in years): " t
validate_number "$t" "Time period"

awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN {
    si = (p * r * t) / 100
    total = p + si
    printf "Simple Interest: %.2f\n", si
    printf "Total Amount:    %.2f\n", total
}'
