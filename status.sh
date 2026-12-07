#!/usr/bin/env bash
# 公众号：智能星云，欢迎在此进行交流！
# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}=========================================${NC}"
echo -e "${CYAN}🩺 π0.5 边缘计算系统 - 运行状态体检报告${NC}"
echo -e "${CYAN}=========================================${NC}"

# 1. 检查容器状态
echo -e "\n${YELLOW}[1] 容器运行状态:${NC}"
docker compose ps --format "table {{.Name}}\t{{.Status}}"

# 2. 检查核心接口
echo -e "\n${YELLOW}[2] 核心服务接口:${NC}"

# 检查门户网页
PORTAL_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/)
if [ "$PORTAL_STATUS" == "200" ]; then
    echo -e "  🌐 门户网页: ${GREEN}正常 (HTTP 200)${NC}"
else
    echo -e "  🌐 门户网页: ${RED}异常 (HTTP $PORTAL_STATUS)${NC}"
fi

# 检查 VLA 引擎健康度（通过日志判断，避免容器内无 curl 的问题）
if docker compose logs vla-inference 2>&1 | grep -q "listening on http://0.0.0.0:8080"; then
    echo -e "  🧠 VLA 推理引擎: ${GREEN}正常 (已监听 8080 端口)${NC}"
else
    # 如果没看到 listening，再判断是否在重启或报错
    VLA_STATUS=$(docker compose ps vla-inference --format '{{.Status}}')
    if echo "$VLA_STATUS" | grep -q "Restarting"; then
        echo -e "  🧠 VLA 推理引擎: ${RED}异常 (容器不断重启，请检查日志)${NC}"
    else
        echo -e "  🧠 VLA 推理引擎: ${YELLOW}加载中或未启动${NC}"
    fi
fi

# 检查授权网关（宿主机直接访问 8080）
LIC_STATUS=$(curl -s -o /dev/null -w "%{http_code}" -X POST http://localhost:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"pi05","messages":[]}')
if [ "$LIC_STATUS" == "403" ] || [ "$LIC_STATUS" == "200" ]; then
    echo -e "  🛡️ 授权网关: ${GREEN}正常 (拦截响应码 $LIC_STATUS)${NC}"
elif [ "$LIC_STATUS" == "502" ]; then
    echo -e "  🛡️ 授权网关: ${RED}异常 (502 说明底层 VLA 挂了)${NC}"
elif [ "$LIC_STATUS" == "429" ]; then
    echo -e "  🛡️ 授权网关: ${YELLOW}正常 (触发限流 429)${NC}"
else
    echo -e "  🛡️ 授权网关: ${RED}异常 (HTTP $LIC_STATUS)${NC}"
fi

# 3. 检查系统资源
echo -e "\n${YELLOW}[3] 硬件资源占用:${NC}"
free -h | awk 'NR==2{print "  💾 内存可用: " $7 " / " $2}'
echo -e "  🌡️ 核心温度: $(cat /sys/devices/virtual/thermal/thermal_zone*/temp 2>/dev/null | sort -nr | head -1 | awk '{print $1/1000 " °C"}')"

# 4. 检查授权状态
echo -e "\n${YELLOW}[4] 软件授权状态:${NC}"
HW_ID=$(curl -s http://localhost:8080/admin/hw_id | grep -oP '(?<="hardware_id":")[^"]*' | cut -c1-16)
echo -e "  🆔 设备指纹 (前16位): $HW_ID..."

echo -e "\n${CYAN}=========================================${NC}"