import os
import sys
import re

# Command-line arguments
start = sys.argv[1]
end = sys.argv[2]
iter_num = sys.argv[3]

# ---------- USER VARIABLES ----------
BASE_DIR = "/path/to/project"
DATASET_NAME = "ExampleDataset"
DATE_TAG = "YYYYMMDD"
SAMPLE_COUNT = "XXX"  # e.g., 149
ANALYSIS_DIR = f"{BASE_DIR}/analysis/{DATASET_NAME}"
SCRIPT_OUT_DIR = f"{ANALYSIS_DIR}/rasqual"
FEATURE_DIR = f"{ANALYSIS_DIR}/features"
VCF_PATH = f"{ANALYSIS_DIR}/genotypes/example_dataset.vcf.gz"
BIN_PATH = f"{ANALYSIS_DIR}/bins/feature_counts.bin"
SIZE_FACTORS_PATH = f"{ANALYSIS_DIR}/bins/feature_size_factors.bin"
COVARIATES_PATH = f"{ANALYSIS_DIR}/covariates/covariates_file.bin"
OUTPUT_PATH = f"{SCRIPT_OUT_DIR}/Output"
# ------------------------------------

# Output script
out_script = os.path.join(
    SCRIPT_OUT_DIR,
    f"rasqualJobAllSNPSAllOut_{DATASET_NAME}_{DATE_TAG}.{iter_num}.sh"
)
out = open(out_script, "w")

# Peak coordinate lists (replace with your own file paths)
out.write(f"IFS=$'\\n' read -d '' -r -a peakCoords < {FEATURE_DIR}/peakCoords.txt\n")
out.write(f"IFS=$'\\n' read -d '' -r -a peakStarts < {FEATURE_DIR}/peakStarts.txt\n")
out.write(f"IFS=$'\\n' read -d '' -r -a peakEnds < {FEATURE_DIR}/peakEnds.txt\n")
out.write(f"IFS=$'\\n' read -d '' -r -a featureCounts < {FEATURE_DIR}/featureCounts.txt\n")
out.write(f"IFS=$'\\n' read -d '' -r -a cisCounts < {FEATURE_DIR}/cisCounts.txt\n")
out.write(f"IFS=$'\\n' read -d '' -r -a featureID < {FEATURE_DIR}/featureID.txt\n")

# Begin loop
out.write(f"for i in `seq {start} {end}`; do\n")
out.write('  a=${peakCoords[$i]}\n')
out.write('  b=${peakStarts[$i]}\n')
out.write('  c=${peakEnds[$i]}\n')
out.write('  d=${featureCounts[$i]}\n')
out.write('  e=${cisCounts[$i]}\n')
out.write('  f=${featureID[$i]}\n')
out.write('  ((g=i+1))\n')

# RASQUAL command (identical structure, just with generic paths)
out.write(
    f"  tabix {VCF_PATH} $a | rasqual "
    f"-y {BIN_PATH} "
    f"-k {SIZE_FACTORS_PATH} "
    f"-n {SAMPLE_COUNT} "
    f"-j $g -l $e -m $d -s $b -e $c -f $f "
    f"-x {COVARIATES_PATH} >> {OUTPUT_PATH}/rasqualJobAllSNPSAllOut_{DATASET_NAME}_{DATE_TAG}_rasqual.{iter_num}.txt\n"
)

# End loop
out.write("done\n")
out.close()

