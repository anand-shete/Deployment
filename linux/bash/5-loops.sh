#!/bin/bash

# If-else statement
echo "Enter a:"
read a
echo "Enter b:"
read b
if [[ $a -gt $b ]]; then
 	echo "$a is greater than $b"
else
 	echo "$a is less than $b"
fi

# while loops
echo "Enter a number"
read n
i=1
while [[ i -lte n ]]; do
 	echo "i is $i"
	(( i+=1 ))
done
