#!/bin/bash

set -x

# reading the input:

calc(){
	local a="$1" op="$2" b="$3"
	#echo "the expression received is $a $op $b"
	
	if [[ -z "$a" || -z "$op" || -z "$b" ]]; then
		echo "the format (<number> <operator> <number>) is incorrect"
		return 1
	fi
	if [[ "$op" == "/" ]] || [[ "$op" == "%" ]] && [[ "$b" == 0 ]]; then
		echo "division is not possible with divisor as 0"
		return 1
	fi
	echo "the expression received is $a $op $b"	
}

read -rp "Enter first number: " A
read -rp "Enter operator (+, -, *, x, /, %, ^): " op
read -rp "Enter second number: " B

calc "$A" "$op" "$B"
