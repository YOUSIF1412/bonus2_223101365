#!/bin/bash
count=$#
memory=()
if [[ "$1" -lt 1 || "$1" -gt 5 ]]; then
    echo "frame count from 1 to 5"
    exit 1
fi

if [ "$count" -lt 2 ]; then
    echo "add arguments"
    exit 1
else
    for arg in "${@:2}"; do
	if [ "$arg" -lt 1 ]; then
	    echo "non negative numbers only"
	    exit 1
	else
	    hit=0
	    for pages in "${memory[@]}"; do
		if [[ "$arg" -eq "$pages" ]]; then
		    hit=1
		    break
		fi
	    done
	    if [ "$hit" -eq 1 ]; then
		echo "$arg HIT ${memory[*]}"
	    else
		memory+=("$arg")
		if [ "${#memory[@]}" -gt "$1" ]; then 
		    memory=("${memory[@]:1}")
		fi
		echo "$arg FAULT ${memory[*]}"
	    fi
	fi
    done
fi
