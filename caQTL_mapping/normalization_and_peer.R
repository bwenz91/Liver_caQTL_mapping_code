library(ggplot2)
library(ggfortify)
library(grid)
library(gridExtra)
library(peer)
library(data.table)

#define functions
r_tpm <- function(dfr,len)
{
  dfr1 <- sweep(dfr,MARGIN=1,(len/10^4),'/')
  scf <- colSums(dfr1)/(10^6)
  return(sweep(dfr1,2,scf,'/'))
}

quantile_normalisation <- function(df){
  df_rank <- apply(df,2,rank,ties.method="min")
  df_sorted <- data.frame(apply(df, 2, sort))
  df_mean <- apply(df_sorted, 1, mean)
  
  index_to_mean <- function(my_index, my_mean){
    return(my_mean[my_index])
  }
  
  df_final <- apply(df_rank, 2, index_to_mean, my_mean=df_mean)
  rownames(df_final) <- rownames(df)
  return(df_final)
}

#read in feature counts table
dataMat <- fread('path/to/featureCounts_input.txt',header=TRUE)
dataMat <- as.data.frame(dataMat)

#grab only "expression" values
readValues <- dataMat[, 7:ncol(dataMat)]

#grab length of each feature for norm.
length<-dataMat[,6]

#call tpm function
readValuesTPM <- r_tpm(readValues,length)

#normalize values
quantNormReadValuesTPM <- quantile_normalisation(readValuesTPM)

#code from Shweta/Casey - transforms distribution to quantiles of standard normal
qn_gex = apply(quantNormReadValuesTPM, 1, function(x) qqnorm(x, plot.it=FALSE)$x)

#transpose
tran_qn_gex<-t(qn_gex)

#write to file
write.table(tran_qn_gex,col=F,row=F,sep="\t",quote=F,
            file="path/to/output/scaledQuantNormReadValuesTPM.txt")

#read in normalized/transformed data for peer (could just use tran_qn_gex data frame too)
expr <- tran_qn_gex

#transpose matrix - The data matrix is assumed to have N rows and G columns, where N is the number of samples, and G is the number of genes.
expr <- t(expr)

#convert to numeric matrix
expr <- matrix(as.numeric(unlist(expr)),nrow=nrow(expr))

#Now we can create the model object,
model = PEER()

#set the observed data,
PEER_setPhenoMean(model,as.matrix(expr))

#(NULL response means no error here), say we want to infer K=10 hidden confounders,
PEER_setNk(model,25)
PEER_update(model)

PEER_plotModel(model)

#write to files
factors = PEER_getX(model)
write.table(factors,col=F,row=F,sep="\t",quote=F,
            file="path/to/output/peerFactors.txt")

weights = PEER_getW(model)
write.table(weights,col=F,row=F,sep="\t",quote=F,
            file="path/to/output/peerWeights.txt")

precision = PEER_getAlpha(model)
write.table(precision,col=F,row=F,sep="\t",quote=F,
            file="path/to/output/peerPrecision.txt")

residuals = PEER_getResiduals(model)
write.table(residuals,col=F,row=F,sep="\t",quote=F,
            file="path/to/output/peerResiduals.txt")

