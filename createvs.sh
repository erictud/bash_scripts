#!/bin/bash

touch $1
echo "#include <stdio.h>" > ./$1
echo "" >> ./$1
echo "int main(){}" >> ./$1
code ./$1
