#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  seed.sh  —  Populate demo student data into the blockchain
#  Usage:  chmod +x seed.sh && ./seed.sh
# ─────────────────────────────────────────────────────────────

API="http://127.0.0.1:8080"
GREEN="\033[0;32m"
CYAN="\033[0;36m"
YELLOW="\033[1;33m"
RESET="\033[0m"

echo ""
echo -e "${CYAN}⛓  Blockchain Student Record System — Demo Seeder${RESET}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if API is up
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$API/")
if [ "$STATUS" != "200" ]; then
  echo -e "${YELLOW}⚠  Backend is not running. Start it with: cargo run${RESET}"
  exit 1
fi

echo -e "${GREEN}✓ API is online${RESET}"
echo ""

add_student() {
  echo -e "${CYAN}Adding:${RESET} $1"
  RESPONSE=$(curl -s -X POST "$API/students" \
    -H "Content-Type: application/json" \
    -d "$2")
  BLOCK=$(echo "$RESPONSE" | grep -o '"index":[0-9]*' | head -1 | grep -o '[0-9]*')
  HASH=$(echo "$RESPONSE" | grep -o '"hash":"[^"]*"' | head -1 | sed 's/"hash":"//;s/"//')
  echo -e "  ${GREEN}✓ Mined Block #${BLOCK}${RESET}  hash: ${HASH:0:20}..."
  echo ""
  sleep 0.5
}

# ── Student 1 ────────────────────────────────────────────────
add_student "Gunturi Tharani" '{
  "name": "Gunturi Tharani",
  "roll_number": "2411CS070018",
  "department": "Blockchain Technology",
  "email": "tharani@mru.edu",
  "year": 2, "semester": 2,
  "attendance": 88.5,
  "certificates": ["Python Basics", "Solidity Fundamentals"],
  "grades": [
    {"subject": "Blockchain Fundamentals", "marks": 92.0, "grade": "A+"},
    {"subject": "Data Structures",         "marks": 85.0, "grade": "A"},
    {"subject": "Cryptography",            "marks": 78.0, "grade": "B+"},
    {"subject": "Web Technologies",        "marks": 90.0, "grade": "A+"},
    {"subject": "Mathematics-II",          "marks": 82.0, "grade": "A"}
  ]
}'

# ── Student 2 ────────────────────────────────────────────────
add_student "Tumu Sai Surya Sri Manohar" '{
  "name": "Tumu Sai Surya Sri Manohar",
  "roll_number": "2411CS070035",
  "department": "Blockchain Technology",
  "email": "manohar@mru.edu",
  "year": 2, "semester": 2,
  "attendance": 91.0,
  "certificates": ["AWS Cloud Practitioner", "Ethereum Developer"],
  "grades": [
    {"subject": "Blockchain Fundamentals", "marks": 95.0, "grade": "A+"},
    {"subject": "Data Structures",         "marks": 89.0, "grade": "A+"},
    {"subject": "Cryptography",            "marks": 88.0, "grade": "A"},
    {"subject": "Web Technologies",        "marks": 84.0, "grade": "A"},
    {"subject": "Mathematics-II",          "marks": 91.0, "grade": "A+"}
  ]
}'

# ── Student 3 ────────────────────────────────────────────────
add_student "Baswa Rupesh Satya Sai Ram" '{
  "name": "Baswa Rupesh Satya Sai Ram",
  "roll_number": "2411CS070005",
  "department": "Blockchain Technology",
  "email": "rupesh@mru.edu",
  "year": 2, "semester": 2,
  "attendance": 79.5,
  "certificates": ["Linux Essentials"],
  "grades": [
    {"subject": "Blockchain Fundamentals", "marks": 76.0, "grade": "B+"},
    {"subject": "Data Structures",         "marks": 80.0, "grade": "A"},
    {"subject": "Cryptography",            "marks": 72.0, "grade": "B"},
    {"subject": "Web Technologies",        "marks": 83.0, "grade": "A"},
    {"subject": "Mathematics-II",          "marks": 74.0, "grade": "B+"}
  ]
}'

# ── Student 4 ────────────────────────────────────────────────
add_student "Uppari Praveen" '{
  "name": "Uppari Praveen",
  "roll_number": "2411CS070067",
  "department": "Blockchain Technology",
  "email": "praveen@mru.edu",
  "year": 2, "semester": 2,
  "attendance": 85.0,
  "certificates": ["Python Basics", "Docker Fundamentals", "Git & GitHub"],
  "grades": [
    {"subject": "Blockchain Fundamentals", "marks": 88.0, "grade": "A"},
    {"subject": "Data Structures",         "marks": 91.0, "grade": "A+"},
    {"subject": "Cryptography",            "marks": 85.0, "grade": "A"},
    {"subject": "Web Technologies",        "marks": 79.0, "grade": "B+"},
    {"subject": "Mathematics-II",          "marks": 87.0, "grade": "A"}
  ]
}'

# ── Verify ───────────────────────────────────────────────────
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
STATS=$(curl -s "$API/stats")
BLOCKS=$(echo "$STATS" | grep -o '"total_blocks":[0-9]*' | grep -o '[0-9]*')
STUDENTS=$(echo "$STATS" | grep -o '"total_students":[0-9]*' | grep -o '[0-9]*')
VALID=$(echo "$STATS" | grep -o '"chain_valid":[a-z]*' | grep -o '[a-z]*$')

echo ""
echo -e "  Total blocks   : ${GREEN}${BLOCKS}${RESET}"
echo -e "  Total students : ${GREEN}${STUDENTS}${RESET}"
echo -e "  Chain valid    : ${GREEN}${VALID}${RESET}"
echo ""

VALIDATE=$(curl -s "$API/chain/validate")
IS_VALID=$(echo "$VALIDATE" | grep -o '"valid":[a-z]*' | grep -o '[a-z]*$')
if [ "$IS_VALID" = "true" ]; then
  echo -e "${GREEN}✓ Blockchain integrity verified — all hashes match!${RESET}"
else
  echo -e "${YELLOW}⚠ Chain validation failed!${RESET}"
fi

echo ""
echo -e "${CYAN}Open blockchain_frontend.html in your browser to explore.${RESET}"
echo ""
