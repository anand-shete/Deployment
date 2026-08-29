#!/bin/bash


# variable are used to store data
# everything is stored in a text string
name="alice"
x=3



# $ is used to access variables
echo "my name is $name"
echo "3 square is $((3**2))"
echo ""



# 0 means True in bash (0 errors occured in program)
# 1 to 255 means False
echo "/home directory contains: $(ls /home)";
echo "math operation: $(("four" + 1))"
echo "did previous code executed successfully: $?"
echo ""



# (( )) is used to execute math
x=3+3
echo "value of x is $x"
echo "value of x is $((x))"
echo ""



# let forces bash to interpret as integer expression
a=5
let a+=5



# you can add spaces, but you will need to use "
let "a = a * 4"
echo "a times 4 is $a"