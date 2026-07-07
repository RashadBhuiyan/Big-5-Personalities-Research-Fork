#!/bin/bash
#SBATCH --job-name=train_models
#SBATCH --account=def-cfwelch
#SBATCH --cpus-per-task=16
#SBATCH --mem=400G
#SBATCH --time=7:59:00
#SBATCH --gres=gpu:h100:2
#SBATCH --mail-user=bhuiyr2@mcmaster.ca
#SBATCH --mail-type=BEGIN,END
#SBATCH --output=logs/slurm/train_models_output.out

module load python/3.11
module load StdEnv/2023
module load gcc/12.3
module load cuda/12.2
module load cudnn/9.2.1.18
module load arrow/18.1.0

source .env/bin/activate
python train.py --base_model roberta-base --output_dir models/roberta-base-pandora
python train.py --base_model bert-base-uncased --output_dir models/bert-base-uncased-pandora
python train.py --base_model distilbert-base-uncased --output_dir models/distilbert-pandora