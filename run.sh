#!/bin/bash

# 激活虚拟环境并运行脚本
cd "$(dirname "$0")"
source venv/bin/activate
python3 hello-prompt.py
