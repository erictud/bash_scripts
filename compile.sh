#!/bin/bash

# verifies parameters validity
if test ! -f ./$1; then
	echo "$0 usage: you need to pass a file as a first param"
       	exit 1
fi

# creates executabile name
EXEC_NAME=$(basename $1 .c)

# compiles including <math.h>
if test ! -z $2; then
	if test $2 = "-math"; then
		gcc -Wall ./$1 -o $EXEC_NAME -lm
		./$EXEC_NAME
		exit 0
	fi
fi

# normal compilation
gcc -Wall ./$1 -o $EXEC_NAME
./$EXEC_NAME
