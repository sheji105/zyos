#!/usr/bin/env bash
# 公众号：智能星云，欢迎在此进行交流！
# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$SCRIPT_DIR"

echo -e "${YELLOW}🔄 正在重启系统...${NC}"

# 调用停止脚本
./stop.sh

# 调用启动脚本，透传参数（例如 ./restart.sh --demo）
./start.sh "$@"