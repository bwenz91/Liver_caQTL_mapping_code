library("rasqualTools")
library(data.table)

counts_matrix <- fread("path/to/input_featureCounts_matrix.txt", header = TRUE)
counts_matrix <- as.data.frame(counts_matrix)

dim(counts_matrix)

counts_matrix <- counts_matrix[, 6:ncol(counts_matrix)]

# read in metadata with GC content
gene_metadata <- read.table("path/to/input_GC_content_file.txt")

# add column names
colnames(gene_metadata) <- c("peak_chr","peak_start","peak_end","pct_at", 
                             "percentage_gc_content","num_A","num_C","num_G",
                             "num_T","num_N","num_oth","seq_len")

# create unique ID column to be used as gene_id column
uniqueID <- paste(gene_metadata$peak_chr, gene_metadata$peak_start, gene_metadata$peak_end, sep = ":")

# add uniqueID column to beginning of gene_metadata data frame
gene_metadata <- cbind(uniqueID, gene_metadata)

# change name of uniqueID column to gene_id that function is looking for
colnames(gene_metadata) <- c("gene_id","peak_chr","peak_start","peak_end","pct_at",
                             "percentage_gc_content","num_A","num_C","num_G","num_T",
                             "num_N","num_oth","seq_len")

gene_id <- gene_metadata$gene_id
row.names(counts_matrix) <- gene_id

# with GC correction
size_factors <- rasqualCalculateSampleOffsets(counts_matrix, gene_metadata, gc_correct = TRUE)

# save binary file and txt to directory
saveRasqualMatrices(
  list(mySampleSet = size_factors),
  "path/to/output_directory",
  file_suffix = "featureCounts_size_factors_gc_correct"
)

