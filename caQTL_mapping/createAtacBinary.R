library("rasqualTools")
library("data.table")

counts_matrix <- read.table("path/to/input_featureCounts_matrix.txt", header = T, row.names = 1)
counts_matrix <- as.data.frame(counts_matrix)

dim(counts_matrix)

counts_matrix <- counts_matrix[, 6:ncol(counts_matrix)]
dim(counts_matrix)

# creates binary file and txt file with name "<prefix>.atac_features"
saveRasqualMatrices(
  list(mySampleSet = counts_matrix),
  "path/to/output_directory",
  file_suffix = "featureCounts_atac_features"
)

