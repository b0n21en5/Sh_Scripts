#!/bin/bash

<< readme
This is a script with 5 day rotation

Usage:
./backup.sh <path to source> <path to backup dir>
readme

function display_usage {
	echo "Usage: ./back.sh <path to source> <path to backup dir>"
}

if [ $# -eq 0 ]; then
	display_usage
fi

source_dir=$1
backup_dir=$2
timestamp=$(date '+%Y-%m-%d-%H-%M-%S')

function create_backup {
	cd "$source_dir" || exit 1
	zip -r "${backup_dir}/backup_${timestamp}.zip" . > /dev/null
	
	if [ $? -eq 0 ]; then
	   echo "backup generated successfully for ${timestamp}"
   	else
	   echo "backup failed"
	   exit 1
	fi
}

function perform_rotation {
	backups=($(ls -t "${backup_dir}/backup_"*.zip 2>/dev/null))
	
	if [ ${#backups[@]} -gt 5 ]; then
		echo "Performing rotation for 5 days"

		backups_to_remove=("${backups[@]:5}")

		for backup in ${backups_to_remove[@]};
		do
			rm -f $backup
		done
	fi
}

create_backup
perform_rotation
