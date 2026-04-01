#!/bin/bash

# 自动安装脚本

# 1. 创建虚拟环境（如果不存在）
if [ ! -d "venv" ]; then
    echo "正在创建虚拟环境..."
    python3 -m venv venv
fi

# 2. 激活虚拟环境
echo "激活虚拟环境..."
source venv/bin/activate

# 3. 升级 pip
echo "升级 pip..."
pip install --upgrade pip

# 4. 安装依赖
echo "安装依赖包..."
pip install -r requirements.txt

# 5. 创建 .env 文件（如果不存在）
if [ ! -f ".env" ]; then
    echo "创建 .env 文件..."
    echo "OPENAI_API_KEY=your-api-key-here" > .env
    echo "⚠️  请编辑 .env 文件，将 'your-api-key-here' 替换为你的实际 API 密钥"
fi

echo "✅ 安装完成！"
echo "下一步：请在 .env 文件中设置你的 OPENAI_API_KEY"
echo "然后运行: python3 hello-prompt.py"
