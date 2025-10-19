import os
import re
import sys

# ---------- USER VARIABLES ----------
BASE_DIR = "/path/to/project"
SCRIPT_NAME = "makeRasqualScripts.py"
DATASET_NAME = "example_dataset"
DATE_TAG = "YYYYMMDD"
STEP_SIZE = 100
MAX_INDEX = 2518653
# ------------------------------------

iter_num = 1

for i in range(0, MAX_INDEX, STEP_SIZE):
    print(f"Processing {i} to {i + STEP_SIZE} (iter {iter_num})")
    command = (
        f"python {SCRIPT_NAME} {i} {i + STEP_SIZE} {iter_num}"
    )
    os.system(command)
    iter_num += 1

