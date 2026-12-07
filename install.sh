#!/usr/bin/env bash
# 公众号：智能星云，欢迎在此进行交流！
set -e

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "=========================================="
echo "    开始安装 AI边缘计算智能平台"
echo "=========================================="

echo "-> 1. 加载离线镜像 (耗时约 3-5 分钟)..."
for img in images/*.tar; do
    echo "   加载: $img"
    docker load -i "$img"
done

echo "-> 2. 启动服务..."
docker compose up -d
# 如果存在监控栈，则一并启动
if [ -f "docker-compose.monitoring.yml" ]; then
    docker compose -f docker-compose.monitoring.yml up -d

    python3 jetson-orin-exporter/jetson_exporter.py &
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

echo "✅ 安装完成！"
echo -e "🌐 请在浏览器访问 http://<工控机IP> 查看门户页面。"
echo -e "📊 监控大屏: http://<工控机IP>:3000 (如果启用了监控)"