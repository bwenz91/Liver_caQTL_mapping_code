#!/bin/bash

#### Calculate percentage of reads mapped to mitochondrial genome (mtDNA) using SAMtools idxstats
#### Can be useful for ATAC-seq data. Requires an indexed BAM file:

## Input BAM file as the first argument
bam_file=$1

## Check if index is present. If not, create it:
if [[ ! -e ${bam_file}.bai ]]; then
  echo '[INFO]: File does not seem to be indexed. Indexing now:'
  samtools index "$bam_file"
fi

## Calculate %mtDNA:
mtReads=$(samtools idxstats "$bam_file" | grep -w 'MT' | cut -f 3)
totalReads=$(samtools idxstats "$bam_file" | awk '{SUM += $3} END {print SUM}')

echo "${bam_file} ==> mtDNA Content:" $(bc <<< "scale=2;100*$mtReads/$totalReads")'%'

