#!/bin/bash
BIRTHDAY="2004-03-01"
DAYS=$(( ( $(date +%s) - $(date -d "$BIRTHDAY" +%s) ) / 86400 ))
echo " $DAYS "
