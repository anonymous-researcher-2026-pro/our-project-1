#!/bin/bash
# Start TensorBoard for FS-GRPO training monitoring

# FS-GRPO training log directory
LOGDIR="${1:-saves/qwen3vl-2b/fs-grpo/adaptive_reward/tensorboard_log}"

# Port for TensorBoard (change if needed)
PORT="${2:-6006}"

echo "🔍 Starting TensorBoard..."
echo "📂 Log directory: $LOGDIR"
echo "🌐 Port: $PORT"
echo ""
echo "⚡ Access TensorBoard at:"
echo "   Local: http://localhost:$PORT"
echo "   Remote: Use SSH port forwarding (see below)"
echo ""
echo "🔗 SSH Port Forwarding Command (run on your local machine):"
echo "   ssh -L $PORT:localhost:$PORT <username>@<server-address>"
echo ""
echo "Press Ctrl+C to stop TensorBoard"
echo "=========================================="
echo ""

# Activate conda environment
eval "$(conda shell.bash hook)"
conda activate verl

# Start TensorBoard
tensorboard --logdir=$LOGDIR --port=$PORT --bind_all
