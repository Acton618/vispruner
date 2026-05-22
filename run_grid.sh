#!/bin/bash
cd /root/autodl-tmp/VisPruner/VisPruner

# 设置离线模式，避免联网下载 CLIP 配置文件
export HF_HUB_OFFLINE=1
export TRANSFORMERS_OFFLINE=1

# 定义要测试的 token 数量和比例
token_numbers=(576 256 128 64 32)
ratios=(0.3 0.5 0.7)

mkdir -p ./grid_results

for token in "${token_numbers[@]}"; do
  for ratio in "${ratios[@]}"; do
    echo "=========================================="
    echo "Running: token=$token, ratio=$ratio"
    echo "=========================================="
    log_file="./grid_results/pope_t${token}_r${ratio}.log"
    bash scripts/v1_5/eval/pope_val.sh $token $ratio 2>&1 | tee "$log_file"
  done
done

echo "All done. Results in ./grid_results/"
