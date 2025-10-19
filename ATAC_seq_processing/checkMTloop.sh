for i in /path/to/your/bam/files/*.PCRDupesRemoved.bam; do
  ./check_mtDNA.sh "$i" >> allSamplesMTpercent.txt
done

