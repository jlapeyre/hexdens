#!/bin/sh

rm -f  *.html
rm -f  *.save
rm -f  .history.hexdens
rm -f  *.dat
rm -f  *.pdf
rm -f  *.ps
rm -f  *.eps
rm -f  *.png
rm -f  *.svg
rm -f  *.tmp
perldoc -u hexdens > DOC.pod
