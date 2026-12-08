#!/usr/bin/env bash
set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

RUN_ID="$(date +%Y%m%d_%H%M%S)"

export QKD_METRICS_RUN_ID="$RUN_ID"
export QKD_POSTPROC_METRICS_DIR="$ROOT/applications_on_qline/Q_digital_signatures/qkd_baseline/results"

mkdir -p "$QKD_POSTPROC_METRICS_DIR"

echo "========================================"
echo "QKD post-processing baseline"
echo "Run ID: $RUN_ID"
echo "Metrics: $QKD_POSTPROC_METRICS_DIR"
echo "========================================"

zellij --layout qkd-postproc-layout.kdl
