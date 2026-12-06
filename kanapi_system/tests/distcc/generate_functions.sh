#!/bin/bash

echo "int fun_0() { return 0; }" > functions.h
MAX=50000
for i in `seq 1 $MAX`
do
    echo -n -e "\r$i"
    prev=$(($i - 1))
    echo "int fun_$i() { return $i - fun_${prev}(); }" >> functions.h
done

echo "int fun() { return fun_$MAX(); }" >> functions.h


