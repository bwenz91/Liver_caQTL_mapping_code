for i in /path/to/your/bam/files/*.bam; do
  bsub -e ${i}.autoJob.err.txt -o ${i}.autoJob.out.txt "samtools view -b -@12 $i 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 > ${i}.auto.bam"
done

