#!/bin/bash

grep -q "# DevSecOps Lab" README.md

if [ $? -eq 0 ]; then
   echo "Test passed!"
else
   echo "Test failed!"
   exit 1
fi
