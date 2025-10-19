for i in /path/to/dups_removed_bams/*.PCRDupesRemoved.bam; do
  bsub -e ${i}.indexJob.err.txt -o ${i}.indexJob.out.txt "samtools index $i"
done

