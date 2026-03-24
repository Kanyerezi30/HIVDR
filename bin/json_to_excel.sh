#!/usr/bin/env bash

## @Feature: This is a script to extract contents of our Json file and add them to a google sheet
## @Inputs: Json
## @Outputs: google sheet

grep "Resistance.level" $1  | cut -f2 -d":" | sed 's/"//g; s/,//' | sed -z 's/\n/\t/g; s/\t$/\n/' > resistance.csv
