#!/bin/bash
#SBATCH --time=01:30:00
#SBATCH --partition=gpu_a100
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus=1

set -e

date '+[%H:%M:%S-%d/%m/%y]'

#Change the directories to correspond to the ones you have saved the project and data
PROJECT_HOME="${PROJECT_HOME:-${HOME}/NLP1/Project3}"
FOLD=0
INSTRUCTION_TYPE="0-shot"
MODEL_NAME="qwen-0.5b-instruct-ft-lora"
INPUT_OOD_PATH="${PROJECT_HOME}/data/ood_set.pkl"
OUTPUT_OOD_PATH="${PROJECT_HOME}/predictions/ood"
ADAPTER_PATH="${PROJECT_HOME}/lora-models"

cd "${PROJECT_HOME}"

echo "Activating environment"
#Add the path to the virtual environment you have created
source "${NLP_VENV:-${HOME}/envs/nlp1-2026}/bin/activate"

echo "Executing python script"

# In order to generate the out-of-distribution predictions
python3 utils/generate.py \
  --fold "${FOLD}" \
  --instruction_type "${INSTRUCTION_TYPE}" \
  --model_name "${MODEL_NAME}" \
  --input_path "${INPUT_OOD_PATH}" \
  --output_path "${OUTPUT_OOD_PATH}" \
  --adapter_path "${ADAPTER_PATH}" \
  "$@"

date '+[%H:%M:%S-%d/%m/%y]'
