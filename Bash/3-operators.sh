#!/bin/bash



# arithematic operators
let a=5; let b=2
echo "$a+$b is $((a + b))"
echo "$a-$b is $((a - b))"
echo "$a*$b is $((a * b))"
echo "$a/$b is $((a / b))"
echo "$a%$b is $((a % b))"
echo "$a^$b is $((a**b))"
echo -e "\n"




# bitwise operators
a=3
echo "3 & 2 is $((a & 2))"
echo "3 | 2 is $((a | 2))"
echo "3 ^ 2 is $((a ^ 2))"
echo "~3 is $((~a))"
echo "3 << 2 is $((a << 2))"
echo "3 >> 2 is $((a >> 2))"
echo -e "\n"




# assignment operators
echo "assign a value $((a=10))"
echo "a += 2 is $((a+=4))"
echo "a -= 2 is $((a-=2))"
echo "a -= 2 is $((a*=2))"
echo "a /= 2 is $((a/=2))"
echo "a %= 2 is $((a%=2))"
echo "a <= 2 is $((a<<=2))"
echo "a >= 2 is $((a>>=2))"
echo "a &= 2 is $((a&=2))"
echo "a |= 2 is $((a|=2))"
echo -e "\n"




# comparison operators
# for string comparison, use symbols
str="anand"
[[ $str == "hello" ]]
echo "str == hello is $?"

[[ $str < "hello" ]]
echo "str < hello is $?"

[[ $str > "hello" ]]
echo "str > hello is $?"

[[ $str =~ ^[a-z] ]]
echo "str =~ ^[a-z] is $?"

[[ -z $str ]] 
echo "is length of str 0: $?"

[[ -n $str ]]
echo "is length of str not 0: $?"



## for numeric comparison, use text
a=3; b=2
echo "$a < $b is $((a<b))"

[[ a -gt b ]]
echo "$a > $b is $?"

[[ 3 -ge 3 ]]
echo "3 >= 3 is $?"

[[ 4 -ne 5 ]]
echo "4 != 5: $?"
echo -e "\n"




## logical AND executes second statement only if first one was true
true && echo "second statement executed"

## logical OR executes if any statement is true
echo 'first' || echo 3

## logical NOT is used to invert a statement
[[ ! -f 1-demo.sh ]]
echo "file 1-demo.sh does not exist? $?"
echo -e "\n"




# file test operators
echo "file 1-basic.sh exists: $([[ -e ./1-basic.sh ]] && echo true || echo false)"
echo "/lib is regular file: $([[ -f /lib ]] && echo true || echo false)"
echo "/lib is directory: $([[ -d /lib ]] && echo true || echo false)"
echo "file exists and size is not zero: $([[ -s ./demo.sh ]] && echo true || echo false)"
echo "1-basic is readable by current user: $([[ -r ./1-basic.sh ]] && echo true || echo false)"
echo "1-basic is writable by current user: $([[ -w ./1-basic.sh ]] && echo true || echo false)"
echo "1-basic is executable by current user: $([[ -x ./1-basic.sh ]] && echo true || echo false)"
echo "/lib is a symlink: $([[ -L /lib ]] && echo true || echo false)"
echo "1-basic.is sh newer than 2-variable.sh: $([[ ./1-basic.sh -nt ./2-variable.sh ]] && echo true || echo false)"
echo "1-basic.is sh older than 2-variable.sh: $([[ ./1-basic.sh -ot ./2-variable.sh ]] && echo true || echo false)"
echo -e "\n"




# control, pipe and redirection operators
## | (pipe) routes left stdout into stdin to right
echo "line count of google.com is $(curl -s https://google.com | wc -l)"

## > overwrites a file with command output
echo "go into black hole" > /dev/null

## >> appends to a file
echo "append to black hole" >> /dev/null

## < is used to read input from a file
grep "if" < 4-conditionals.sh | wc -l 

## ; is used for sequential execution in single line
echo "first"; echo "second"
