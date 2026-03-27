#!/bin/bash

# CAIE past paper mass downloader
### Configuration
###
URL="https://pastpapers.papacambridge.com/directories/CAIE/CAIE-pastpapers/upload/"
OUTPUT_DIR="${HOME}/Downloads/PastPaper/"

SUBJECT="2210"
SERIES="s w m"
YEARS="25 24 23 22 21 20"
TYPES="qp ms in"
VARIANTS="11 12 13 21 22 23"
###
###

LRED='\033[0;91m' YELLOW='\033[0;33m' LGREEN='\033[0;92m' NC='\033[0m'
fetch() {
    local file="${SUBJECT}_${2}${1}_${3}_${4}.pdf"
    local url="${URL}${file}"
    local status=$(curl -s -o /dev/null -w "%{http_code}" "$url")
    
    if [ "$status" -eq 200 ]; then
        echo -ne "${LGREEN}✓ Downloading:${NC} ${YELLOW}${file}${NC}"
        curl -s -o "${OUTPUT_DIR}${file}" "$url"
        echo -e "${LGREEN} (DONE)${NC}"
    else
        echo -e "${LRED}✗ Skipping:${NC} ${YELLOW}${file}${NC} ${LRED}(HTTP $status)${NC}"
    fi
}

mkdir -p "$OUTPUT_DIR"
for YEAR in $YEARS; do
    for SESSION in $SERIES; do
        for TYPE in $TYPES; do
            for VARIANT in $VARIANTS; do
                fetch "$YEAR" "$SESSION" "$TYPE" "$VARIANT"
            done
        done
    done
done
