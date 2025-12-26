#!/bin/bash

dir_name="basic_scripts"
mkdir -p $dir_name

for file in *.sh; do
    [ -f "$file" ] && mv "$file" "$dir_name"
done

