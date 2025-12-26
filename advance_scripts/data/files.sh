#!/bin/bash

function create_files {
	for ((i=1;i<=5;i++));
	do
	   echo "This is a file number: $i" > file_$i.txt
	done
}

function remove_files {
	for ((i=1;i<=5;i++));
	do
		rm file_$i.txt
	done
}

create_files
#remove_files
