for i in /path/to/input/fastq/files/*R1_001.fastq.gz; do
  j=${i/R1_001.fastq.gz/R2_001.fastq.gz}
  bsub -e ${i}.fastp.err.txt -o ${i}.fastp.out.txt "/path/to/fastp -y -c -g -j ${i}.json -h ${i}.html -i $i -I $j -o ${i}.fastpProcessed.fastq.gz -O ${j}.fastpProcessed.fastq.gz"
done

