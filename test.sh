#!/bin/bash

LANGUAGE=${1:-cpp}

case "$LANGUAGE" in
    cpp)
        g++ -std=c++23 -O2 code.cpp -o code &&
        ./code < input.txt > output.txt
        ;;
    rust)
        rustc +1.89.0 code.rs -o code &&
        ./code < input.txt > output.txt
        ;;
    js)
        node code.js < input.txt > output.txt
        ;;
    *)
        echo "Usage: ./test.sh [cpp|rust|js]"
        exit 1
        ;;
esac

echo "----- OUTPUT -----"
cat output.txt