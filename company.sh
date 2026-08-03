#!/bin/bash

URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -s "$URL" |
mlr --icsv --ocsv cut -f Security,"Headquarters Location",Founded |
mlr --icsv --ocsv sort -f Founded