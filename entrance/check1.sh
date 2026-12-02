#!/usr/bin/env bash

ROOT="$(dirname $PWD)"
ASSETS="$ROOT/.assets"
LVL=1
NXT=$(($LVL+1))

echo $ROOT > "$ASSETS/.gameroot"

cp -r "$ASSETS/L2/" "./L2"
cp "$ASSETS/.gameroot" "./L$NXT"

echo "SUCCESS! A new passage opens!"



