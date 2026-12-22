# 📊 AI容器化边缘算力底座
    导语：一台崭新的边缘算力盒子摆在桌上，研发工程师却高兴不起来。装底层系统、配环境、打驱动、编译开源算法库等等，三天三夜后，环境终于跑通了。但下周换了个新工程师，或者工控机供应商又寄来一台新机器，同样的“渡劫”又要再来一遍。
    
    作为工控机供应商的负责人，你是否经常陷入这样的困境：
    无底洞般的“环境地狱”：开发 VLA（视觉-语言-动作）应用，不仅要装系统，还要配底层驱动、各种机器人中间件、开源算法依赖。版本冲突、依赖报错、库文件缺失，高级算法工程师的时间全耗在了“配环境”上。
    “在我电脑上能跑”的魔咒：研发在工控机上跑通了，打包发给现场实施团队，却又因为环境差异、网络断开、系统版本不同而疯狂报错。
    量产交付的灾难：一台台全新的工控机，都要靠人肉“复制粘贴”去部署，效率极低不说，一旦漏装了一个组件，到了产线现场就是停机事故。
    硬件利润本就微薄，如果研发和售后的精力都被“重复造轮子”的部署工作拖垮，企业还怎么在 AI 浪潮中抢占先机？
    针对这些痛点，我们推出了一套“极致瘦身 + 跨机抹平差异 + 开箱即用”的标准化边缘软件底座，帮你彻底终结“人肉配环境”的历史。

    🚀 核心能力一：抹平环境差异，研发只需“写一次”
    我们摒弃了传统的“跑脚本、装软件”的裸机部署方式，将底层的操作系统、驱动、中间件以及所有的依赖库，进行了全栈深度封装。
    一次配置，万机复用：研发工程师在实验室调通一次，打包成标准环境包。这套包发到任何一台同型号的工控机上，环境、路径、版本百分之百一致。
    研发精力彻底解放：新同事入职，不需要再对着文档配三天环境。一条指令导入，三分钟直接进入核心业务开发。

    如果还用传统方式部署，流程大概是这样：
    > 新机器到手 → 装系统 → 打驱动 → 装中间件 → 配依赖库 → 编译算法库 → 调版本冲突 → 现场复现问题 → 重新排查
    一台机器顺利的话可能要半天，遇到驱动、网络、版本问题，三天三夜也不稀奇。
    而用 ZYOS 的思路，是把系统、驱动、中间件、依赖库一次性封装成标准底座：
    > 实验室调通一次 → 打包标准环境包 → 同型号机器导入 → 一条指令启动 → 直接进入业务开发
    
    以前是新机器从头渡劫，现在是标准包三分钟开工。
| 项目 | 传统部署 | ZYOS 部署 |
|---|---|---|
| 环境一致性 | 靠人、靠文档、靠运气 | 同型号机器统一版本 |
| 新工程师上手 | 配环境 1~3 天 | 导入后进入业务开发 |
| 现场问题 | 难以复现 | 底座一致，便于排查 |
| 运维方式 | 人工逐台处理 | 一键启停、状态查看 |

    🛠️ 核心能力二：极致瘦身，把内存和存储还给业务
    工控机的算力板寸土寸金。传统打包方式往往会带入大量无用的开发工具链和冗余库，导致系统臃肿，模型跑起来卡顿。
    缩小 70% 的体积：通过底层重构，我们将软件底座从数十 GB 硬生生压缩至极简状态（甚至不到 3GB）。
    榨干每一滴性能：不占用宝贵的内存和存储，让边缘盒子把所有算力都集中在 VLA 算法推理上，跑得更稳、更快。

    🛡️ 核心能力三：傻瓜式运维，量产交付只需一条指令
    现场实施人员不需要懂底层代码，不需要敲复杂的命令。
    一键控制面板：无论是启动、停止、重启，还是查看设备健康状态，一条指令全部自动完成。
    断电自恢复：设备重启后，底层服务和业务进程自动拉起，无需人工干预，确保产线 24 小时不间断运行。
    远程监控探针：内置硬件指标采集服务，设备发到全国各地的工厂，售后在办公室大屏上就能看到设备的温度、功耗、内存。提前预警，杜绝现场非计划停机。

    🎁 你的硬件，从此有了标准化的“灵魂”
    这套标准化的软件底座，不仅是研发的福音，更是你向客户展示实力的王牌。结合我们提供的白牌化工具，你可以把底层环境彻底封装成你自己的“专属操作系统”，客户看到的只有你高大上的品牌界面。
    把繁琐的底层环境交给我们，把硬件销售和客户关系交给你。

    欢迎使用 π0.5 视觉-语言-动作 (VLA) 边缘计算系统。本交付包已包含底层硬件加速镜像、预编译的模型引擎、白牌化门户以及管理系统。无需了解 ROS 2、TensorRT 或 Docker 的底层细节，只需按照以下步骤即可完成产线部署、品牌定制。
    本项目提供了一套基于 NVIDIA Jetson Orin NX 16GB (JetPack 6.2.1) 的容器化边缘计算基线。通过 EagleVLA-Edge (GGUF) 推理引擎运行 π0.5 视觉-语言-动作 (VLA) 模型，配合YOLO 进行视觉检测，并通过 ROS 2 Humble 完成从感知到动作指令发布的闭环桥接。

    📋 前置要求
    项目	规格
    硬件	Jetson Orin NX 16GB 开发套件
    系统	Ubuntu 22.04 + JetPack 6.2.1 (L4T r36.4.0, CUDA 12.6, TensorRT 10.x)
    存储	至少 64GB 剩余空间（模型权重约 11GB + 编译产物）
    网络	可访问 Hugging Face 镜像（用于下载 GGUF 权重）
    其他	Docker + NVIDIA Container Toolkit 已安装

# 📦 交付物清单
    工程目录结构：
    zyos/
    ├── images/                  # 离线镜像包
    ├── engines/                 # YOLO 视觉引擎
    ├── models/                  # π0.5 GGUF 模型
    ├── manage-data/             # 授权数据库自动保存目录
    ├── docker-compose.yml       # 生产环境编排文件
    ├── install.sh               # 一键安装脚本
    ├── docs/                    # 工程文档目录
    ├── README.md                # 使用手册
    ├── factory-test.sh          # 产线治具测试
    ├── restart.sh               # 一键重启 
    ├── start.sh                 # 一键启动
    ├── status.sh                # 查看状态
    └── stop.sh                  # 一键停止

# 🚀 快速部署
## 下载工程
    浏览器打开下载：https://gitcode.com/sheji105/zyos
    或指令下载：git clone https://gitcode.com/sheji105/zyos

## 准备 π0.5 GGUF 权重
    使用 Hugging Face 国内镜像下载 EagleVLA-Edge 预转换的 GGUF 权重：    
    export HF_ENDPOINT=https://hf-mirror.com
    mkdir -p ./models/eaglevla-gguf
    # 使用新版 hf 命令行（或 huggingface-cli）
    hf download diantoudefengshan/EagleVLA-GGUF \
    pi05/pi_llm.gguf pi05/mmproj-model-f16.gguf \
    --local-dir ./models/eaglevla-gguf
## 下载镜像包
    百度网盘中下载离线压缩包。
    链接: https://pan.baidu.com/s/1J3vofs_zKsf5b6BbwUr-jw?pwd=zhey
##  执行一键安装
    chmod +x install.sh
    ./install.sh
    该脚本会自动导入离线镜像并启动所有服务，耗时约 3-5 分钟。
##  验证启动
    在浏览器中访问工控机 IP（如 http://192.168.1.100），打开门户页面，看到绿灯亮起即表示底层 VLA 服务已加载完毕。

# 🚀 设备激活
    初始默认24小时试用版本，长期使用需要激活设备，步骤如下：
    在门户页面上 http://<工控机IP>，复制设备指纹 (HW_ID)发送给供应商（获取授权码），然后粘贴供应商提供的授权码激活设备。

    获取授权码地址：
    https://item.taobao.com/item.htm?id=1106259529898&spm=a213gs.v2success.0.0.3239483158Jaw1
    

    在工控机终端界面上验证，执行：
    for i in {1..15}; do
    echo -n "第 $i 次请求: "
    curl -s -o /dev/null -w "%{http_code}\n" -X POST http://localhost:8080/v1/chat/completions \
        -H "Content-Type: application/json" \
        -d '{"model": "pi05", "messages": [{"role": "user", "content": "pick"}]}'
    done
    预期结果：所有 15 次请求全部返回 200，说明设备被激活。
    第 1 次请求: 200
    第 2 次请求: 200
    第 3 次请求: 200
    第 4 次请求: 200
    第 5 次请求: 200
    第 6 次请求: 200
    第 7 次请求: 200
    第 8 次请求: 200
    第 9 次请求: 200
    第 10 次请求: 200
    第 11 次请求: 200
    第 12 次请求: 200
    第 13 次请求: 200
    第 14 次请求: 200
    第 15 次请求: 200

    授权模式说明
    试用版 (Trial)：有效期 1天， 7天， 30天， 90天， 365天。
    正式版 (Perpetual)：永久有效。

# 📊 日常运维与监控
    第一层：基础设施与系统状态
    1.1 系统版本确认
    cat /etc/nv_tegra_release   # 期望 L4T R36.4.x
    nvcc --version              # 期望 CUDA 12.6

    1.2 容器状态总览
    docker compose ps
    预期输出：
    vla-inference: Up
    ros2-bridge: Up

    1.3 内存余量检查
    free -h
    通过标准：available 内存应 ≥ 3GB。如果低于 2GB，检查 docker-compose.yml 中 vla-inference 的 -c 参数是否已设置为 4096 或更低。

    第二层：VLA 推理服务（vla-inference）
    2.1 健康端点检查
    curl -s http://localhost:8080/health
    通过标准：返回 {"status":"ok"}。

    2.2 推理冒烟测试（Smoke Test）
    curl -s -X POST http://localhost:8080/v1/chat/completions \
    -H "Content-Type: application/json" \
    -d '{
        "model": "pi05",
        "messages": [{"role": "user", "content": "pick up the package"}],
        "max_tokens": 16
    }'
    通过标准：返回包含 choices 字段的 JSON 响应，说明模型能正常处理请求。如果没有，则需要激活设备。

    2.3 容器日志检查
    docker compose logs --tail=50 vla-inference
    通过标准：日志中应包含 model loaded 和 listening on http://0.0.0.0:8080，且无 OOMKilled 或 Killed 信息。

    第三层：视觉检测（vision-detect）
    3.1 引擎文件确认
    ls -lh ./engines/
    通过标准：应存在 yolo11n.engine 或 yolo11n_dla0.engine，大小约 10-20MB。

    第四层：ROS 2 桥接（ros2-bridge）
    4.1 节点运行状态
    docker compose logs -f ros2-bridge
    通过标准：日志中应包含：
    text
    ✅ [Bridge] VLA 服务已就绪！
    🚀 [Bridge] 启动 ROS 2 桥接节点...
    [INFO] [pi05_bridge]: Bridge Node 已启动，等待检测结果...
    且无 Package not found 或 InvalidParameterTypeException。

    4.2 手动触发桥接验证
    由于桥接节点依赖 /detections 话题，可以在容器内手动发送一个空检测消息，观察是否触发 VLA 请求和轨迹发布：
    # 进入桥接容器
    docker compose exec ros2-bridge bash
    source /opt/ros/humble/setup.bash
    source /ros2_ws/install/setup.bash

    # 查看当前活跃话题
    ros2 topic list

    # 监听关节轨迹输出（在另一个终端执行）
    ros2 topic echo /joint_trajectory

    第五层：监控指标（monitor-agent）
    网页端监控：访问 http://<工控机IP>，页面底部的状态灯会实时显示 VLA 引擎健康状况。
    硬件指标接口：http://<工控机IP>:3000 (如果启用了监控)，显示了 Jetson 的内存、温度、功耗等底层数据，可直接接入工厂的 Prometheus 监控大屏。试用版本不支持。


# ⚠️ 常见问题排查 (Troubleshooting)
    Q1：网页显示“服务异常”怎么办？
    A：VLA 模型较大，首次启动需要 1-2 分钟加载。请稍等片刻，待 docker compose logs vla-inference 出现 model loaded 后即可恢复正常。

    Q2：提示 Trial rate limit exceeded？
    A：当前设备处于试用模式且请求过快。请联系供应商签发正式授权即可解除限制。

    Q3：更换了工控机主板或网卡，授权失效了？
    A：因为硬件指纹 (HW_ID) 发生了改变。请重新获取新的 HW_ID，并重新签发一次授权。

    Q4：如何升级模型或镜像？
    A：将新版本的 *.tar 镜像文件上传至 images/ 目录，执行 docker load -i images/新镜像.tar，然后 docker compose up -d 即可完成热升级。

    如需进一步的技术支持，请联系供应商。

# 已安装的主要软件
| 软件/组件名称 | 版本 | 核心用途 |
|---|---|---|
| NVIDIA JetPack | 6.2.1 | 边缘盒子的操作系统基座，提供 CUDA 和 TensorRT 加速能力。 |
| Docker & NVIDIA Toolkit | Latest | 运行环境容器化，保证算法服务不污染宿主机，即插即用。 |
| EagleVLA-Edge | 编译版 | 系统的“大脑”，高效加载并运行 VLA 大模型，速度极快。 |
| π0.5 GGUF 权重 | F16 | 预训练的具身智能模型，根据指令和图像生成机械臂动作轨迹。 |
| YOLO11 + TensorRT | v11n / 10.x | 系统的“眼睛”，负责在画面中快速框选并定位包裹（生成 engine 引擎文件）。 |
| Nginx | Alpine 版 | 网页门户，负责展示业务状态。 |
| ROS 2 Humble | Humble | 机器人通信中间件，负责将大模型的动作翻译成机械臂听得懂的轨迹。 |
| ros-humble-ros2-control | Humble | 硬件控制框架 |
| ros-humble-message-filters | Humble | 时间戳对齐（多模态融合） |
| ros-humble-tf2-ros | Humble | 坐标变换 |
| ros-humble-vision-msgs | Humble | 视觉目标检测消息定义 |
| rclpy / rclcpp | ROS 2<br>Humble 自带 | ROS 2 的 Python 和 C++ 客户端库。研发工程师用其编写桥接节点，接收图像和状态，调用 VLA 并发布动作。 |
| OpenCV | 4.5（随 cv_bridge 引入） | 计算机视觉基础库。用于图像缩放、颜色空间转换，以及将 ROS 2 的 sensor_msgs/Image 转为模型需要的矩阵格式。 |
| cv_bridge / image_transport | ROS 2 Humble 自带 | ROS 2 图像传输桥接包。负责相机图像消息与 OpenCV 图像格式的互相转换。 |
| geometry_msgs / trajectory_msgs | ROS 2 Humble 自带 | 消息定义包。用于将 VLA 输出的动作数组封装为机械臂可理解的 JointTrajectory 指令。 |
| Fast DDS / Cyclone DDS | ROS 2 Humble 默认 | 底层实时通信协议。负责 ROS 2 节点间的高频数据分发与发现。 |
| CMake | 3.22 | 跨平台构建工具。用于编译 C++ 推理引擎（如 EagleVLA-Edge、llama.cpp）和 ROS 2 工作空间。 |
| GCC / G++ | 11.4 | C++ 编译器。用于将 C++ 源码编译为可在 Jetson 上执行的二进制文件。 |
| colcon | 随 python3-colcon-common-extensions 安装 | ROS 2 专属构建工具。用于编译自定义的桥接节点包。 |
| strip | 系统自带 | 用于剥离编译产物的符号表，进一步减小镜像体积 |
| trtexec | 系统自带 | TensorRT 自带的引擎性能压测工具 |
| htop / jtop | 系统自带 | 宿主机资源排查工具 |

# 🛠️ 研发工程师二次开发指南
    本案例采用高内聚低耦合的容器架构，研发人员可按需修改：
## 💡 场景一：更换机械臂或修改控制逻辑（最高频）
    目标：将系统从默认的 7 轴机械臂，适配到 UR、节卡、越疆等特定品牌的机械臂，或修改动作平滑度。
    修改点：ros2-bridge/src/pi05_bridge/pi05_bridge/bridge_node.py
    核心逻辑与接口：
    1.解析 VLA 输出：bridge_node.py 中接收 VLA 返回的 (50, 32) 动作块，并截取前 7 维。
    2.反归一化：使用训练集的 q01/q99 将归一化动作转为物理角度。
    3.发布轨迹：将动作封装为 trajectory_msgs/JointTrajectory 并发布到 /joint_trajectory。
    开发步骤：
    修改发布频率：在 bridge_node.py 的 JointTrajectoryPoint 中调整 time_from_start，匹配目标机械臂的控制周期（如 100Hz）。
    适配厂商协议：如果目标机械臂不支持 ROS 2 原生 ros2_control，可以在 bridge_node.py 中引入厂商的 Python SDK（如 urx、jaka_sdk），将动作直接转换为 TCP/IP 报文发出，替代 self.pub.publish(traj)。
    重新编译：
    docker compose build ros2-bridge
    docker compose up -d --no-deps ros2-bridge
    联调验证：使用 rviz2 订阅 /joint_trajectory，观察虚拟模型的运动轨迹是否符合预期。
## 👁️ 场景二：替换视觉检测模型或优化 YOLO
    目标：将 YOLO11n 换成 YOLO11s/m，或接入工业级深度相机，或替换为自定义训练的检测模型。
    修改点：scripts/export_yolo_dla.py 和 docker-compose.yml
    开发步骤：
    更换模型：在 export_yolo_dla.py 中修改 MODEL_NAME 和 ENGINE_PATH。
    ENGINE_PATH = Path("/engines/yolo11s.engine")
    MODEL_NAME = "yolo11s.pt"
    1.调整导出参数：如果换用更高精度的模型，需注意显存占用。可以调整 workspace 大小，或改回 device="0" 确保纯 GPU 运行。
    清除旧引擎并重导：
    rm ./engines/*.enginedocker 
    compose up -d --no-deps vision-detect
    2.接入深度信息：在 bridge_node.py 的 detection_callback 中，除了订阅 Detection2DArray，还需订阅相机的 Image 或 PointCloud2 话题，结合相机内参矩阵，将 2D 检测框反投影为 3D 坐标。
## 🧠 场景三：升级 VLA 模型或调整推理参数
    目标：引入微调后的 π0.5 GGUF 权重，或调整推理时的上下文长度、温度参数等。
    修改点：docker-compose.yml 中的 vla-inference 服务。
    开发步骤：
    1.放置新模型：将新的 pi_llm.gguf 和 mmproj-model-f16.gguf 放入 ./models/eaglevla-gguf/pi05/。
    2.调整推理参数：
    command: >
    /opt/EagleVLA-Edge/build/bin/llama-server
    -m /models/pi_llm.gguf
    --mmproj /models/mmproj-model-f16.gguf
    -ngl 99 --chat-template vicuna
    --host 0.0.0.0 --port 8080
    -np 1 -c 2048 -t 8 -tb 8   # 调整 -c 控制上下文内存占用
    3.修改 Prompt 模板：如果新的微调模型使用了不同的 chat-template（如 llama3），需同步在 command 中修改 --chat-template 参数。
    4.热更新验证：重启容器后，通过 curl 发送一次推理请求，确认返回的动作维度是否与新的模型匹配。
## 📊 场景四：增加新的传感器或业务节点
    目标：在分拣线上增加条码扫描器、称重传感器，或增加一段业务逻辑（如抓取失败重试）。
    开发步骤：
    1.创建新节点：在 ros2-bridge/src/ 下新建 ROS 2 包（如 pi05_sensors），编写自定义节点。例如，订阅扫码枪的串口数据，并发布为 /barcode_data 话题。
    2.集成到编排：在 docker-compose.yml 中新增服务，或将该节点合并到 ros2-bridge 容器中（如果逻辑较轻量）。
    3.更新 bridge_node.py：让主桥接节点订阅新话题，结合扫码结果调整 VLA 的 Prompt（如：“抓取二维码为 A123 的包裹”），实现业务闭环。
## 💡 二次开发的安全边界（重要）
    作为研发工程师，在修改代码时必须遵守边界：
    1.不要在 vla-inference 容器内安装新软件：容器是只读的固化环境。所有的 Python 依赖或新软件，必须写进 Dockerfile 或 requirements.txt，然后重新 docker compose build。直接 docker exec 进去 pip install，一旦容器重启就会丢失。
## ❓ 常见问题 (FAQ)
    Q1：网页打开显示“No Data”或“服务异常”？
    原因：VLA 模型较大，首次启动加载需 1-2 分钟；或者网关未授权拦截了请求。
    解决：执行 docker compose logs vla-inference 确认是否出现 listening on http；并使用 ./status.sh 检查授权状态。
    Q2：请求推理时报错 403 Unauthorized？
    原因：当前设备未激活授权。
    解决：获取硬件指纹，使用内部私钥生成授权码。
    Q3：设备运行一段时间后，提示内存不足或服务被杀（OOM）？
    原因：VLA 引擎占用过高，或宿主机未释放缓存。
    解决：检查 docker-compose.yml 中 vla-inference 的 -c 4096 参数是否被改大；执行 free -h 确认 16GB swap 虚拟内存是否正常挂载。
    Q4：授权码换一台机器能通用吗？
    原因：不能。
    解决：换了主板或算力板，必须重新获取 HW_ID 并重新签发授权码。
    Q5：如何彻底重启并清空所有环境重新安装？
    解决：在项目目录执行：
    docker compose down -v
    rm -rf manage-data/*
    ./install.sh

# 🚀 方案设计
![封面](docs/pic/0.png)
![1](docs/pic/1.png)
![2](docs/pic/2.png)
![3](docs/pic/3.png)
![架构](docs/pic/5.png)

# 📊 其它
    使用说明书见目录docs/

# 公众号：智能星云，欢迎在此进行交流！
![公众号：智能星云](docs/pic/6.png)