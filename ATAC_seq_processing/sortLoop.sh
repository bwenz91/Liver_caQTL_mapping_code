for i in /path/to/raw_bams/*.bam; do
  bsub -o ${i}.sortOut.txt -e ${i}.sortErr.txt -n 4 -M 13000 "samtools sort $i -T ${i}_temp -o ${i}.sorted.bam"
done

