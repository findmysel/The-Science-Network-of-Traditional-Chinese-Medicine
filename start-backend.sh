#!/bin/bash

echo "========================================"
echo "  中医文化科普网络系统 - 后端启动"
echo "========================================"
echo ""

# 获取脚本所在目录
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR/backend"

echo "[1/2] 检查环境..."

# 检查Java
if ! command -v java &> /dev/null; then
    echo "❌ 错误: 未检测到Java环境，请先安装JDK 17或21"
    exit 1
fi

# 检查Maven
if ! command -v mvn &> /dev/null; then
    echo "❌ 错误: 未检测到Maven，请先安装Maven"
    exit 1
fi

echo "✓ Java环境正常"
echo "✓ Maven环境正常"
echo ""

echo "[2/2] 启动后端服务..."
echo "启动中，请稍候..."
echo ""

mvn spring-boot:run
