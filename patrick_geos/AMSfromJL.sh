#!/bin/bash

njobs=$(cat $1 | wc -l)

dump=rkffiles
mkdir -p $dump
for n in $(seq 1 $njobs); do
	JOB=$(head -$n $1 | tail -1)
	runams2025 $JOB
	mv ${JOB::-4}{.rkf,.t10,.t13,_AMS.*,_ADF.*} $dump
done
