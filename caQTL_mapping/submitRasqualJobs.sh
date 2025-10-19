for i in `seq ${START_INDEX} ${END_INDEX}`; do

bsub -e /path/to/job_outputs/${JOB_NAME}_${DATE}.${i}.err.txt \
     -o /path/to/job_outputs/${JOB_NAME}_${DATE}.${i}.out.txt \
     -M 5000 -R "rusage[mem=5000]" \
     sh /path/to/scripts/${SCRIPT_PREFIX}_${JOB_NAME}_${DATE}.${i}.sh

done

