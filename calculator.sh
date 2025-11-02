#!/bin/bash

set -x
#set -euo pipefail

# the calculation function
calc(){

	# reading the input
	local a="$1" op="$2" b="$3"
	
	# assessing the inputs
	if [[ -z "$a" || -z "$op" || -z "$b" ]]; then
		echo "the format (<number> <operator> <number>) is incorrect"
		return 1
	fi

	# assessing the division rule
	if [[ "$op" == "/" ]] || [[ "$op" == "%" ]] && [[ "$b" == 0 ]]; then
		echo "division is not possible with divisor as 0"
		return 1
	fi
	
	# establishing the arithemetic expression
	case "$op" in
		+|-|\*|/|%|^) expr="$a $op $b" ;;
		*) echo "unidentified operator $op";  return 1 ;;
	esac
	
	# calculation and printing the output
	echo "scale=10; $expr" | bc -l 
}

read -rp "Enter first number: " A
read -rp "Enter operator (+, -, *, x, /, %, ^): " op
read -rp "Enter second number: " B

calc "$A" "$op" "$B"
