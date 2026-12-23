#!/bin/bash
## Running BLASTx with diamond against NCBI clustered NR database - retrieved in April of 2025:

files=$(ls ../../3_assembly/top_contigs/*hard.fasta.gz)

for i in $files
do
  ## Getting inputs and samples names
  bn=$(basename $i)
  name=${bn%%.*}
  sample=${name%%_abv_1kb_hard}
  ## Defining outputs and their names
  out1=${sample}.blastx.tsv
  out2=${sample}.blastx.log
  ## diamond blastx text parameters
  db="/data3/databases/ncbi_clust_nr/nr_cluster_seq"
  columns="qtitle sseqid stitle qcovhsp evalue bitscore pident length nident staxids sscinames sphylums"
  
  #echo $bn $name $sample
  if [ ! -f $out1 ]; then
    diamond blastx -p 20 --sensitive --verbose --log -q $i -d $db -f 6 $columns -o $out1 2> $out2
  fi  
done
