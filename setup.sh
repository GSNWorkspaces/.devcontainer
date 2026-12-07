#!/usr/bin/env bash

set -euo pipefail

cd /workspace

uv add \
  jupyterlab \
  ipykernel \
  numpy \
  pandas \
  matplotlib \
  seaborn \
  scikit-learn

uv add --dev \
  ruff \
  pytest

uv run python -m ipykernel install \
  --user \
  --name projeto-dados \
  --display-name "Python - Data Analysis"
