#!/usr/bin/env bash
# 公众号：智能星云，欢迎在此进行交流！
# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${YELLOW}=========================================${NC}"
echo -e "${YELLOW}🛑 正在停止 π0.5 智能分拣边缘计算系统${NC}"
echo -e "${YELLOW}=========================================${NC}"

# 1. 停止监控栈
if [ -f "docker-compose.monitoring.yml" ]; then
    docker compose -f docker-compose.monitoring.yml down 2>/dev/null
    killall python3 # jetson_exporter.py
fi

# 2. 停止主服务栈
docker compose down --remove-orphans

echo -e "\n${GREEN}✅ 所有服务已停止，内存已释放。${NC}"
free -h | grep "Mem:"