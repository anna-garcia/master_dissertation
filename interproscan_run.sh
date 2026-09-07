#!/bin/bash
## Running InterproScan:

files=$(ls ../*.fasta)

for i in $files
do
  ## Getting inputs and samples names
  bn=$(basename $i)
  name=${bn%%.*}

  ## Defining outputs and their names
  out1=${name}

  if [ ! -f $out1 ]; then
    /data3/databases/interproscan/interproscan-5.77-108.0/interproscan.sh -appl CDD -i $i -f tsv -b $out1
  fi  
done
