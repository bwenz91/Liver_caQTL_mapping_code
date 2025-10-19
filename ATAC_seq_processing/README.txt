ATAC-seq Processing Pipeline Scripts

1. fastPLoop.sh                – Run fastp to trim and filter paired FASTQ files
2. alignLoop.sh                – Align filtered reads with BWA-MEM and create BAMs
3. sortLoop.sh                 – Sort BAM files using samtools
4. markDupsLoop.sh             – Remove PCR duplicates with Picard
5. indexLoop.sh                – Index BAM files for downstream analyses
6. check_mtDNA.sh              – Calculate percentage of mitochondrial reads per sample
7. checkMTloop.sh              – Loop through BAMs to collect mtDNA percentages
8. remove_non_auto_chr.sh      – Filter BAMs to retain only autosomal chromosomes
9. bamSortName.sh              – Sort BAMs by read name (for Genrich peak calling)

