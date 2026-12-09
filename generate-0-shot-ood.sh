#!/bin/bash
#SBATCH --time=00:10:00
#SBATCH --partition=gpu_a100
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus=1

set -e

date '+[%H:%M:%S-%d/%m/%y]'

#Change the directories to correspond to the ones you have saved the project and data
PROJECT_HOME="${PROJECT_HOME:-${HOME}/NLP1/Project3}"
INSTRUCTION_TYPE="0-shot"
MODEL_NAME="qwen-0.5b-instruct"
INPUT_OOD_PATH="${PROJECT_HOME}/data/ood_set.pkl"
OUTPUT_OOD_PATH="${PROJECT_HOME}/predictions/ood"

cd "${PROJECT_HOME}"

echo "Activating environment"
#Add the path to the virtual environment you have created
source "${NLP_VENV:-${HOME}/envs/nlp1-2026}/bin/activate"

echo "Executing python script"
#Generating the out-of-distribution predictions
python3 utils/generate.py \
  --fold 0 \
  --instruction_type "${INSTRUCTION_TYPE}" \
  --model_name "${MODEL_NAME}" \
  --input_path "${INPUT_OOD_PATH}" \
  --output_path "${OUTPUT_OOD_PATH}" \
  "$@"

date '+[%H:%M:%S-%d/%m/%y]'
