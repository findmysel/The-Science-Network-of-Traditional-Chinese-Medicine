#!/bin/bash

echo "========================================"
echo "  中医文化科普网络系统 - 前端启动"
echo "========================================"
echo ""

# 获取脚本所在目录
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR/frontend"

echo "[1/3] 检查环境..."

# 检查Node.js
if ! command -v node &> /dev/null; then
    echo "❌ 错误: 未检测到Node.js环境，请先安装Node.js"
    exit 1
fi

# 检查npm
if ! command -v npm &> /dev/null; then
    echo "❌ 错误: 未检测到npm，请先安装Node.js"
    exit 1
fi

echo "✓ Node.js环境正常"
echo "✓ npm环境正常"
echo ""

echo "[2/3] 检查依赖..."
if [ ! -d "node_modules" ]; then
    echo "首次运行，正在安装依赖..."
    echo "这可能需要几分钟时间，请耐心等待..."
    echo ""
    npm install
    if [ $? -ne 0 ]; then
        echo ""
        echo "❌ 依赖安装失败，尝试使用国内镜像..."
        npm install --registry=https://registry.npmmirror.com
    fi
else
    echo "✓ 依赖已安装"
fi

echo ""
echo "[3/3] 启动前端服务..."
echo "启动中，请稍候..."
echo ""

npm run dev
