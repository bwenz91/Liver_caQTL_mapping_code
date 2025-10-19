for i in /path/to/processed_fastq/*R1_001.fastq.gz.fastpProcessed.fastq.gz; do
  j=${i/R1_001.fastq.gz.fastpProcessed.fastq.gz/R2_001.fastq.gz.fastpProcessed.fastq.gz}
  bsub -e ${i}.alignLoop.err.txt -o ${i}.alignLoop.out.txt -M 10000 "bwa mem -t 12 /path/to/bwa/index/genomeIndexPrefix $i $j | samtools view -S -b -q 10 -f 2 -@ 12 - > ${i}.bam"
done

