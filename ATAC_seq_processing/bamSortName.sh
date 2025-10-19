for i in /path/to/bamFiles/*.bam; do
  bsub -e sortErr.${i}.err.txt -o sortOut.${i}.txt -M 40000 "samtools sort -n $i | samtools view -h -o ${i}.nameSort.bam"
done

