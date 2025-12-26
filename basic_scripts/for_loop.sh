#!/bin/bash

mkdir demo_dir
cd demo_dir

# This is a for loop
for (( num=$2; num<=$3; num++ ));
do
	mkdir "$1$num"
done
