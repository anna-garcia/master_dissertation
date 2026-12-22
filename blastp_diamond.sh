## Running BLASTp with diamond:

files=$(ls ../../1_prodigal/new/*_aa.fasta)

for i in $files
do
  ## Getting inputs and samples names
  bn=$(basename $i)
  sample=${bn%%.*}
  ## Defining outputs and their names
  out1=${sample}.blastp.tsv
  out2=${sample}.blastp.log
  ## diamond blastp text parameters
  db="/data3/databases/ncbi_nr/nr"
  columns="qtitle sseqid stitle qcovhsp evalue bitscore pident length nident staxids sscinames sphylums"
  
  echo $sample
  if [ ! -f $out1 ]; then
    diamond blastp --sensitive --verbose --log --max-target-seqs 50 -p 20 -q $i -d $db -f 6 $columns -o $out1 2> $out2
  fi
done
