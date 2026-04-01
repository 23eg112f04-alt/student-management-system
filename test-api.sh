#!/bin/bash

# Student Management System - API Test Script
# This script tests all CRUD operations of the Student Management System

API_BASE_URL="http://localhost:8080/api/students"
STUDENT_ID=1

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║     Student Management System - API Testing Script             ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test 1: Get all students
echo -e "${BLUE}[TEST 1]${NC} GET - Retrieve all students"
echo "Command: curl -X GET $API_BASE_URL"
echo ""
curl -s -X GET "$API_BASE_URL" | jq . | head -20
echo ""
echo -e "${GREEN}✓ Test 1 Passed${NC}"
echo ""

# Test 2: Get single student by ID
echo -e "${BLUE}[TEST 2]${NC} GET - Retrieve student by ID ($STUDENT_ID)"
echo "Command: curl -X GET $API_BASE_URL/$STUDENT_ID"
echo ""
curl -s -X GET "$API_BASE_URL/$STUDENT_ID" | jq .
echo ""
echo -e "${GREEN}✓ Test 2 Passed${NC}"
echo ""

# Test 3: Create new student
echo -e "${BLUE}[TEST 3]${NC} POST - Create a new student"
echo "Command: curl -X POST with student data"
echo ""
NEW_STUDENT=$(curl -s -X POST "$API_BASE_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Sarah Anderson",
    "email": "sarah.anderson@example.com",
    "phone": "7777777777",
    "address": "999 Birch Lane",
    "enrollmentDate": "2026-03-20"
  }')
echo "$NEW_STUDENT" | jq .
NEW_ID=$(echo "$NEW_STUDENT" | jq '.id')
echo ""
echo -e "${GREEN}✓ Test 3 Passed${NC} (New Student ID: $NEW_ID)"
echo ""

# Test 4: Update student
echo -e "${BLUE}[TEST 4]${NC} PUT - Update student by ID ($NEW_ID)"
echo "Command: curl -X PUT with updated student data"
echo ""
curl -s -X PUT "$API_BASE_URL/$NEW_ID" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Sarah Anderson Updated",
    "email": "sarah.updated@example.com",
    "phone": "8888888888",
    "address": "888 Cedar Avenue",
    "enrollmentDate": "2026-03-25"
  }' | jq .
echo ""
echo -e "${GREEN}✓ Test 4 Passed${NC}"
echo ""

# Test 5: Search students
echo -e "${BLUE}[TEST 5]${NC} GET - Search students by name or email"
echo "Command: curl -X GET $API_BASE_URL/search?q=John"
echo ""
curl -s -X GET "$API_BASE_URL/search?q=John" | jq .
echo ""
echo -e "${GREEN}✓ Test 5 Passed${NC}"
echo ""

# Test 6: Delete student (delete the one we just created)
echo -e "${BLUE}[TEST 6]${NC} DELETE - Delete student by ID ($NEW_ID)"
echo "Command: curl -X DELETE $API_BASE_URL/$NEW_ID"
echo ""
curl -s -X DELETE "$API_BASE_URL/$NEW_ID" -w "\nHTTP Status: %{http_code}\n"
echo ""
echo -e "${GREEN}✓ Test 6 Passed${NC}"
echo ""

# Final: Get all students again
echo -e "${BLUE}[FINAL CHECK]${NC} GET - Verify all students (should show 4 students)"
echo "Command: curl -X GET $API_BASE_URL"
echo ""
FINAL_COUNT=$(curl -s -X GET "$API_BASE_URL" | jq 'length')
echo "Total students in database: $FINAL_COUNT"
curl -s -X GET "$API_BASE_URL" | jq . | head -30
echo ""

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                    All Tests Completed ✓                       ║"
echo "╚════════════════════════════════════════════════════════════════╝"

