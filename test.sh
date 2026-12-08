#!/bin/bash

echo "Starting application tests"

if [ -f index.html ]; then
    echo "PASS: index.html exists"
else
    echo "FAIL: index.html missing"
    exit 1
fi

if grep -q "<html>" index.html; then
    echo "PASS: HTML tag found"
else
    echo "FAIL: HTML tag missing"
    exit 1
fi

echo "All tests passed"
