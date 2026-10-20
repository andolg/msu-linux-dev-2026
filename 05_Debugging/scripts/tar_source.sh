#!/bin/bash

package=range-0.1
work=$(mktemp -d)
mkdir -p "$work/$package"

cp range.c \
   div_by_5.gdb \
   elements_28_to_35.gdb \
   div_by_5_expected.txt \
   elements_28_to_35_expected.txt \
   Makefile \
   "$work/$package/"

tar -czf $package.tar.gz \
    -C "$work" $package

tar -tzf $package.tar.gz