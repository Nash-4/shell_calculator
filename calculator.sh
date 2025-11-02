#!/bin/bash

set -x

# reading the input:

calc(){
	local a="$1" op="$2" b="$3"
	echo "the expression received is $a $op $b"
}

read -rp "Enter first number: " A
read -rp "Enter operator (+, -, *, x, /, %, ^): " op
read -rp "Enter second number: " B

calc "$A" "$op" "$B"
