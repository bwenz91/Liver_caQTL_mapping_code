library(rasqualTools)
library(data.table)

peer <- read.table('path/to/peer_factors.txt')

featCountsOrder <- fread("path/to/featCounts_sampleOrder.txt", header = FALSE)

#specify number of PEER factors to include
numPeer <- 13
peer <- peer[0:nrow(peer), 1:numPeer]

#check dim
dim(peer)

#read in genotype PCs
genPC <- read.table("path/to/plink.eigenvec")

#grab first 3 genotype PCs
genPC <- genPC[, 3:5]

dim(genPC)

#read in sex,batch covariates
sexBatch <- read.table("path/to/sample_covariates.txt", header = TRUE)

#grab only sex,batch information
sexBatch <- sexBatch[0:175, 2:3]

#combine PEER + genotype PCs
finalCovariatesMatrix <- cbind(peer, genPC, sexBatch)

#write to output
write.table(finalCovariatesMatrix, "path/to/finalCovariatesMatrix.txt")

library(rasqualTools)
covs <- read.table("path/to/finalCovariatesMatrix.txt")

#save binary file and txt to directory
saveRasqualMatrices(
  list(caQTLcovs = covs),
  "path/to/output_directory",
  file_suffix = "PEER13_Geno3PCs_sexBatch_atac_covariates"
)

