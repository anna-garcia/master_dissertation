{bash cache=TRUE}

cd /data2/analysis/carol/triatomines/results/1_processing/1_trimming/

#!/bin/bash
## Running TrimGalore! :

read_1=$(ls /data2/analysis/carol/triatomines/resources/samples/*_1.fastq.gz)
read_2=$(ls /data2/analysis/carol/triatomines/resources/samples/*_2.fastq.gz)

for i in $read_1
do
  ## Trim Galore! parameters
  params="--fastqc --paired --length 75 -o ./"
  ## Getting inputs and samples names
  bn_1=$(basename $i)
  name_1=${bn_1%%_1.*}
  for j in $read_2
  do
    bn_2=$(basename $j)
    name_2=${bn_2%%_2.*}
    ## Comparing names to get read pairs
    if [[ "$name_1" == "$name_2" ]]
    then
        R1=$i
        R2=$j
        echo "processing $name_1 sample: $i and $j pair"
        trim_galore $params $R1 $R2
    fi
  done 
done
