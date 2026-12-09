#!/bin/bash
#SBATCH --time=02:00:00
#SBATCH --partition=gpu_a100
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus=1

set -e

date '+[%H:%M:%S-%d/%m/%y]'

PROJECT_HOME="${PROJECT_HOME:-${HOME}/NLP1/Project3}"
MODEL_NAME="qwen-0.5b-instruct"
INPUT_PATH="${PROJECT_HOME}/data/cross_validation_sets.pkl"
OUTPUT_DIR="${PROJECT_HOME}/lora-models"

cd "${PROJECT_HOME}"

echo "Activating environment"
source "${NLP_VENV:-${HOME}/envs/nlp1-2026}/bin/activate"

echo "Starting fine-tuning"
python3 utils/fine_tuning.py \
  ${SLURM_ARRAY_TASK_ID:+--fold "$SLURM_ARRAY_TASK_ID"} \
  --model_name "${MODEL_NAME}" \
  --input_path "${INPUT_PATH}" \
  --output_dir "${OUTPUT_DIR}" \
  --use_bf16 \
  --per_device_train_batch_size 64 \
  --per_device_eval_batch_size 64 \
  --num_train_epochs 1 \
  --eval_strategy epoch \
  --logging_steps 5 \
  "$@"

date '+[%H:%M:%S-%d/%m/%y]'
