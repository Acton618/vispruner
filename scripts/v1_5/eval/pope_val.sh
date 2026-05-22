#!/bin/bash

CKPT_DIR="/root/autodl-tmp/VisPruner"
DATA_DIR="/root/autodl-tmp/VisPruner/VisPruner/playground/data/eval"

CKPT="llava-v1.5-7b"
SPLIT="llava_pope_test"

TOKEN=${1}
RATIO=${2}

python -m llava.eval.model_vqa_loader \
    --model-path ${CKPT_DIR}/${CKPT} \
    --question-file ./playground/data/eval/pope/${SPLIT}.jsonl \
    --image-folder /root/autodl-tmp/VisPruner/VisPruner/playground/data/eval/vqav2_val/val2014 \
    --answers-file ./playground/data/eval/pope/answers/${SPLIT}/${CKPT}/n_${TOKEN}/r_${RATIO}.jsonl \
    --visual_token_num ${TOKEN} \
    --important_ratio ${RATIO} \
    --temperature 0 \
    --conv-mode vicuna_v1

python llava/eval/eval_pope.py \
    --annotation-dir ${DATA_DIR}/pope/coco \
    --question-file ./playground/data/eval/pope/${SPLIT}.jsonl \
    --result-file ./playground/data/eval/pope/answers/${SPLIT}/${CKPT}/n_${TOKEN}/r_${RATIO}.jsonl
