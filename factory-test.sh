#!/usr/bin/env bash
# 供产线治具使用，测试硬件与软件是否健康
# 公众号：智能星云，欢迎在此进行交流！
echo "--- 1. 健康检查 ---"
if curl -sf http://localhost:8080/health | grep -q "ok"; then
    echo "✅ VLA 模型加载正常"
else
    echo "❌ VLA 模型加载失败"; exit 1
fi

echo "--- 2. 内存压力自检 ---"
AVAIL_MEM=$(free -m | awk '/Mem:/ {print $7}')
if [ "$AVAIL_MEM" -gt 2000 ]; then
    echo "✅ 内存余量健康 (${AVAIL_MEM}MB)"
else
    echo "❌ 内存不足，可能导致 OOM"; exit 1
fi

echo "--- 3. ROS 2 节点检查 ---"
if docker compose logs ros2-bridge | grep -q "Bridge Node 已启动"; then
    echo "✅ ROS 2 桥接节点运行正常"
else
    echo "❌ ROS 2 节点未启动"; exit 1
fi

echo "=== 产测通过 ==="