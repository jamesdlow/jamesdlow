#!/bin/bash
awk 'FNR==1 && NR!=1 {next} {print}' *.csv > combined.csv
awk -v n=50000 'NR==1{h=$0;next} (NR-2)%n==0{f=sprintf("output_%d.csv",++i); print h > f} {print >> f}' combined.csv