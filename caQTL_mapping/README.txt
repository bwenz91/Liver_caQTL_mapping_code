1. Feature Counts:
Run peak-level read quantification using:
featureCounts.sh

2. Normalize Feature Counts and Get PEER Factors:
Normalize the feature count data and estimate PEER factors to account for hidden confounders:
normalization_and_peer.R

3. Create RASQUAL Input Files:
Generate all required input files for RASQUAL, including normalized binary matrices, offset files, and covariate files:
createAtacBinary.R
getRasqualOffsetFile.R
createRasqualFinalCovs.R

4. Get Genotype Principal Components:
Load PLINK and compute genotype PCs for use as covariates:
module load plink/1.9-20210416
getPlinkEigenvec.sh

5. Load RASQUAL Environment:
Restore or manually load the appropriate modules prior to running RASQUAL:
module restore rasqual
# or manually:
module unload R/4.3
module unload gcc/10.2.0
module load htslib/1.9
module load lapack/3.11.0
module load rasqual/1.1

6. Generate RASQUAL Scripts:
Create per-feature job scripts for RASQUAL execution:
makeRasqualScripts.py
executeScriptMaking.py

7. Submit RASQUAL Jobs:
Submit all RASQUAL jobs to the cluster for execution:
submitRasqualJobs.sh

