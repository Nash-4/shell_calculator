#!/bin/bash

# reading the input:

read -rp "Enter first number: " A
read -rp "Enter operator (+, -, *, x, /, %, ^): " op
read -rp "Enter second number: " B

echo "the expression is $A $op $B"
