#!/bin/bash

read -p "Enter the number: " num


:<< doc 
for simple string tests use []
for advanced regex use [[]]
for arithmetic operations use (())
doc

# This is function definition
function check_num(){

# Error handling with conditional
if ! [[ "$num" =~ ^-?[0-9]+$ ]]; then
   echo "Please enter a valid number!"
   exit 1
fi


if (( num % 2 == 0 )); then
    echo "$num is an even number, $1"
else
    echo "$num is an odd number, $1"
fi
}

check_num "John" 
