#!/usr/bin/env bash
# 公众号：智能星云，欢迎在此进行交流！
# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}🚀 启动 π0.5 智能分拣边缘计算系统${NC}"
echo -e "${GREEN}=========================================${NC}"

# 检查是否有演示模式参数
if [ "$1" == "--demo" ]; then
    echo -e "${YELLOW}🎬 当前为【演示模式】（数据回放）${NC}"
    docker compose --profile demo up -d
else
    echo -e "${GREEN}🏭 当前为【生产模式】（真实相机与机械臂）${NC}"
    # 1. 启动核心服务栈
    docker compose up -d
    
    # 2. 如果存在监控栈，则一并启动
    if [ -f "docker-compose.monitoring.yml" ]; then
        echo -e "${YELLOW}📊 检测到监控组件，正在启动 Prometheus + Grafana...${NC}"
        docker compose -f docker-compose.monitoring.yml up -d

        python3 jetson-orin-exporter/jetson_exporter.py &
    fi
fi

echo -e "\n${YELLOW}⏳ 等待 VLA 模型加载 (视硬件性能需 1-3 分钟)...${NC}"

# 轮询检查 manage-gate 是否就绪（因为它是 VLA 的前置）
RETRY=0
MAX_RETRY=60
while [ $RETRY -lt $MAX_RETRY ]; do
    # 检查 vla-inference 日志中是否有 listening 字样
    if docker compose logs vla-inference 2>&1 | grep -q "listening on"; then
        echo -e "\n${GREEN}✅ VLA 引擎加载完毕！${NC}"
        break
    fi
    sleep 3
    RETRY=$((RETRY+1))
    echo -n "."
done

echo "-> 3. 检查状态..."
sleep 5
docker compose ps

if [ $RETRY -eq $MAX_RETRY ]; then
    echo -e "\n${RED}⚠️ VLA 加载超时，请执行 ./status.sh 或查看日志排查。${NC}"
else
    echo -e "\n${GREEN}🎉 所有服务已成功启动！${NC}"
    echo -e "🌐 门户网页: http://<工控机IP>"
    echo -e "📊 监控大屏: http://<工控机IP>:3000 (如果启用了监控)"
fi