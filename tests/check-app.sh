#!/bin/bash
if curl -fsS http://localhost:18081 >/dev/null; then
    echo "PASS: Nerdience application is responding"
else
    echo "FAIL: Nerdience application is unavailable"
    exit 1
fi
