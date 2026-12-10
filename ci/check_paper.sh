#!/usr/bin/env bash
# Checks the final compile log against the paper's submission rules.
LOG=conference_101719.log
FAIL=0

PAGES=$(grep -o 'Output written on .* (\([0-9]*\) page' "$LOG" | grep -o '([0-9]*' | tr -d '(')
echo "Pages: $PAGES (limit 6)"
if [ -z "$PAGES" ] || [ "$PAGES" -gt 6 ]; then echo "FAIL: more than 6 pages"; FAIL=1; fi

ERRORS=$(grep -c '^!' "$LOG")
echo "Errors: $ERRORS"
if [ "$ERRORS" -gt 0 ]; then echo "FAIL: compile errors"; FAIL=1; fi

UNDEF=$(grep -c 'undefined' "$LOG")
echo "Undefined references: $UNDEF"
if [ "$UNDEF" -gt 0 ]; then echo "FAIL: undefined references (?? in the PDF)"; FAIL=1; fi

TOKEN=$(grep -c 'Token not allowed' "$LOG")
echo "Bookmark warnings: $TOKEN"
if [ "$TOKEN" -gt 0 ]; then echo "FAIL: Token not allowed in a PDF string"; FAIL=1; fi

OVER=$(grep -o 'Overfull \\hbox ([0-9.]*pt' "$LOG" | grep -o '[0-9.]*' | awk '$1 > 1' | wc -l)
echo "Overfull boxes over 1pt: $OVER"
if [ "$OVER" -gt 0 ]; then echo "FAIL: overfull boxes over 1pt"; FAIL=1; fi

exit $FAIL
