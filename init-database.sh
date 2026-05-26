#!/bin/bash

echo "========================================"
echo "  中医文化科普网络系统 - 数据库初始化"
echo "========================================"
echo ""

# 获取脚本所在目录
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

echo "[1/3] 检查MySQL环境..."
if ! command -v mysql &> /dev/null; then
    echo "❌ 错误: 未检测到MySQL，请先安装MySQL 8.0"
    exit 1
fi
echo "✓ MySQL环境正常"
echo ""

echo "[2/3] 连接MySQL并初始化数据库..."
echo "请输入MySQL root密码（默认：123456）"
echo ""

read -sp "密码: " password
echo ""
if [ -z "$password" ]; then
    password="123456"
fi

echo ""
echo "正在初始化数据库结构..."
mysql -u root -p"$password" < "sql/init_final.sql"
if [ $? -ne 0 ]; then
    echo "❌ 数据库结构初始化失败"
    echo "请检查："
    echo "1. MySQL服务是否启动"
    echo "2. root密码是否正确"
    echo "3. SQL文件是否存在"
    exit 1
fi
echo "✓ 数据库结构初始化成功"

echo ""
echo "[3/3] 导入示例数据..."
mysql -u root -p"$password" < "sql/sample_data_final.sql"
if [ $? -ne 0 ]; then
    echo "❌ 示例数据导入失败"
    exit 1
fi
echo "✓ 示例数据导入成功"

echo ""
echo "========================================"
echo "  ✓ 数据库初始化完成！"
echo "========================================"
echo ""
echo "数据库名称: tcm_science_network"
echo "已创建的表:"
echo "  - user (用户表)"
echo "  - herb (药材表)"
echo "  - prescription (方剂表)"
echo "  - article (文章表)"
echo "  - collection (收藏表)"
echo ""
echo "测试账号:"
echo "  管理员: admin / admin123"
echo "  用户: testuser / 123456"
echo ""
echo "现在可以启动后端和前端了！"
echo ""
