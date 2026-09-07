{bash, cache=TRUE}
cd /data2/analysis/carol/triatomines/results/1_processing/2_mapping/

#!/bin/bash
## Running STAR software - genome was already indexed :

read_1=$(ls /data2/analysis/carol/triatomines/results/1_processing/1_trimming/*val_1.fq.gz)
read_2=$(ls /data2/analysis/carol/triatomines/results/1_processing/1_trimming/*val_2.fq.gz)

for i in $read_1
do
  ## STAR alignment mode parameters:
  params="--runMode alignReads --runThreadN 15 --genomeDir /data2/analysis/carol/triatomines/resources/genomes/STAR_indexes/rhodnius/ --readFilesCommand zcat --outReadsUnmapped Fastx --outFilterMultimapNmax 50 --outSAMtype BAM Unsorted"
  ## Getting inputs and samples names for forward reads:
  bn_1=$(basename $i)
  name_1=${bn_1%%_1_val_1.*}
  
  for j in $read_2
  do
  ## Getting inputs and samples names for reverse reads:
    bn_2=$(basename $j)
    name_2=${bn_2%%_2_val_2.*}
    ## Comparing names to get read pairs:
    if [[ "$name_1" == "$name_2" ]]
    then
        sample=${name_1/%/_}
        R1=$i
        R2=$j
        echo "processing $name_1 sample: $i and $j pair"
        STAR $params --outFileNamePrefix $sample --readFilesIn $R1 $R2
    fi
  done 
done
