for i in /path/to/sorted_bams/*.sorted.bam; do
  bsub -e ${i}.markDupsJob.err.txt -o ${i}.markDupsJob.out.txt -n 5 -M 34000 "java -jar \$PICARD_JAR MarkDuplicates INPUT=$i OUTPUT=${i}.PCRDupesRemoved.bam ASSUME_SORTED=true METRICS_FILE=${i}.dups.txt REMOVE_DUPLICATES=true"
done

