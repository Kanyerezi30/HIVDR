#!/usr/bin/env bash

## @Feature: This is a script to extract contents of our Json file and add them to a google sheet
## @Inputs: Json
## @Outputs: google sheet

grep "Resistance.level" $1  | cut -f2 -d":" | sed 's/"//g; s/,//' | sed -z 's/\n/\t/g; s/\t$/\n/' > resistance.csv
grep above $1 | tail +2 | cut -f2 -d":" | sed 's/""/NA/; s/"//g; s/,$//' | sed -z 's/\n/\t/g; s/\t$/\n/' > mutations.csv

echo $1 | awk -F"/" '{print $NF}'  | sed 's/.json//' > id.csv

paste -d"\t" id.csv mutations.csv resistance.csv >> fin.csv 

python bin/create_excel.py
