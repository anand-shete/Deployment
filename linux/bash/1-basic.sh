#!/bin/bash



# echo is used to print
echo i love bash



# -e is required for escape characters to work
echo -e "\nnew line added"
echo ""



# ' do not allow any substitutions
echo 'date is $(date)'



# $() is used for command substitution
echo "date is $(date)"