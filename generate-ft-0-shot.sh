#!/bin/bash
#SBATCH --time=01:30:00
#SBATCH --partition=gpu_a100
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus=1

set -e

date '+[%H:%M:%S-%d/%m/%y]'

PROJECT_HOME="${PROJECT_HOME:-${HOME}/NLP1/Project3}"
INSTRUCTION_TYPE="0-shot"
MODEL_NAME="qwen-0.5b-instruct-ft-lora"
INPUT_ID_PATH="${PROJECT_HOME}/data/cross_validation_sets.pkl"
OUTPUT_ID_PATH="${PROJECT_HOME}/predictions"
ADAPTER_PATH="${PROJECT_HOME}/lora-models"

cd "${PROJECT_HOME}"

echo "Activating environment"
source "${NLP_VENV:-${HOME}/envs/nlp1-2026}/bin/activate"

echo "Executing python script"
python3 utils/generate.py \
  ${SLURM_ARRAY_TASK_ID:+--fold "$SLURM_ARRAY_TASK_ID"} \
  --instruction_type "${INSTRUCTION_TYPE}" \
  --model_name "${MODEL_NAME}" \
  --input_path "${INPUT_ID_PATH}" \
  --output_path "${OUTPUT_ID_PATH}" \
  --adapter_path "${ADAPTER_PATH}" \
  "$@"

date '+[%H:%M:%S-%d/%m/%y]'
