# 计算机网络学习路线（Roadmap）

> 目标：从原理到动手，系统掌握计算机网络，能解释生活中的网络现象，能排查工作中的网络与耗时问题，懂 ISP 线路与住宅/机房 IP 体系，能玩转 VPS 与 NAT 转发、自建 VPN、搭建企业多云网络与跨云服务。
>
> 方法：**按五层模型自底向上**推进，每个阶段都按「预习 → 原理 → 实验 → 抓包验证 → 生活/工作映射 → 自测」走一遍。
>
> 环境：Mac + **Lima**（Ubuntu 虚拟机）+ netns / Docker / Containerlab + tcpdump / Wireshark / Charles + 真实 VPS / 多云环境。

---

## 目录

- [总览](#总览)
- [学习方法](#学习方法)
- [参考书与章节对照](#参考书与章节对照)
- [阶段 0：环境与工具](#阶段-0环境与工具)
- [阶段 1：五层模型与网络设备（物理层 / 链路层 / 网络层）](#阶段-1五层模型与网络设备物理层--链路层--网络层)
- [阶段 2：传输层 TCP / UDP 完整生命周期](#阶段-2传输层-tcp--udp-完整生命周期)
- [阶段 3：NAT（SNAT / DNAT）、防火墙与流量转发](#阶段-3natsnat--dnat防火墙与流量转发)
- [阶段 4：DNS 与自建 DNS](#阶段-4dns-与自建-dns)
- [阶段 5：应用层 HTTP / HTTPS / RPC](#阶段-5应用层-http--https--rpc)
- [阶段 6：ISP、IP 体系（住宅 / 机房）与 VPS 实战](#阶段-6ispip-体系住宅--机房与-vps-实战)
- [阶段 7：VPN 与 Overlay 组网（实验环境 → VPS 与家宽联动）](#阶段-7vpn-与-overlay-组网实验环境--vps-与家宽联动)
- [阶段 8：企业组网、多云互联与跨云服务搭建](#阶段-8企业组网多云互联与跨云服务搭建)
- [附录 A：常用命令速查](#附录-a常用命令速查)
- [附录 B：目录约定](#附录-b目录约定)
- [附录 C：参考资料](#附录-c参考资料)
- [附录 D：通用网络排障 Checklist](#附录-d通用网络排障-checklist)

---

## 总览

| 阶段 | 主题 | 重点程度 | 预计时间（每周 5～8h） |
|---|---|---|---|
| 0 | 环境与工具 | 基础 | 2～3 天 |
| 1 | 五层模型、链路层、网络层、网络设备 | ⭐⭐⭐ 地基 | 1.5～2 周 |
| 2 | TCP / UDP / QUIC | ⭐⭐⭐ 核心 | 2 周 |
| 3 | NAT（SNAT/DNAT/双向 NAT）、防火墙与流量转发 | ⭐⭐⭐ 核心 | 1.5 周 |
| 4 | DNS 与自建 DNS | ⭐⭐ | 1 周 |
| 5 | HTTP / HTTPS / RPC、Charles | ⭐⭐⭐ 核心 | 2 周 |
| 6 | ISP、IP 体系（住宅/机房）与 VPS 实战 | ⭐⭐⭐ 目标 | 1.5 周 |
| 7 | VPN 与 Overlay 组网（实验 + VPS/家宽联动） | ⭐⭐⭐ 目标 | 1.5～2 周 |
| 8 | 企业组网、多云互联与跨云服务搭建 | ⭐⭐⭐ 目标 | 2～2.5 周 |

合计约 **13～16 周**。阶段 2、3、5 与日常工作及后续实战（接口耗时、流量中转、VPS/跨云排障）关联最紧密，可适当多投入。

```
应用层   HTTP/HTTPS/RPC/DNS            ── 阶段 4、5
传输层   TCP/UDP/QUIC                  ── 阶段 2
网络层   IP/路由/NAT/策略路由/ICMP     ── 阶段 1、3、8
链路层   以太网/ARP/交换/WiFi           ── 阶段 1
物理层   光纤/网线/无线                 ── 阶段 1（了解）
公网实操 ISP/线路/住宅与机房IP/VPS      ── 阶段 6（真实互联网视角）
         VPN = 隧道 + 路由 + NAT + 加密 ── 阶段 7（综合 1～6）
         跨云服务 = 多云组网 + 网关 + 治理 ── 阶段 8（综合 1～7）
```

---

## 学习方法

每个阶段按以下步骤推进：

1. **预习**：《图解 TCP/IP》对应章节，快速建立直观印象（1～2 小时）。
2. **原理**：《计算机网络：自顶向下方法》对应章节，作为主教材。
3. **实验**：在 Lima 虚拟机中动手搭建，命令与配置记录到 `labs/` 目录。
4. **抓包验证**：用 tcpdump / Wireshark 抓包，把《TCP/IP 详解 卷一》当**字典按需查阅**（不要按章通读，避免前期疲劳）。
5. **映射**：把学到的内容对应到生活（家庭网络）和工作（线上问题）中。
6. **自测**：回答每个阶段末尾的自测题，答不出的回到第 2～4 步。
7. **笔记**：每个阶段写一篇笔记到 `notes/`，用自己的话讲清楚（费曼学习法）。

> **防烂尾节奏建议**：
> - 每个阶段的实验已区分**核心主线**与**（进阶/可选）**；工作忙的周只保核心主线，不断节奏。
> - 学完**阶段 3** 后可提前入手 1 台低配 KVM VPS + 1 个便宜域名，让阶段 4（DNS）和阶段 5（HTTPS）直接在真实公网跑起来，正反馈会强很多。

---

## 参考书与章节对照

> 章节号按常见版本：《自顶向下》第 7/8 版、《详解卷一》第 2 版、《图解》第 5 版。版本不同时按章节标题对应。

| 书 | 定位 | 用法 |
|---|---|---|
| 《图解 TCP/IP》 | 轻量、直观 | 每阶段开始前预习 |
| 《计算机网络：自顶向下方法》 | 系统、主教材 | 按阶段跳读，不必按书的顺序 |
| 《TCP/IP 详解 卷一》 | 抓包驱动、细节最全 | 做实验时查阅，复现书中的抓包示例 |

| 阶段 | 图解 TCP/IP | 自顶向下 | 详解卷一 |
|---|---|---|---|
| 0 总览 | 第 1、2 章 | 第 1 章 | 第 1 章 |
| 1 链路层/网络层 | 第 3、4 章，第 5 章（ARP/ICMP/DHCP） | 第 6 章，第 4 章，第 7 章（了解 WiFi/AP） | 第 2～6 章，第 8、9 章 |
| 2 TCP/UDP | 第 6 章 | 第 3 章 | 第 10 章，第 12～17 章 |
| 3 NAT/防火墙 | 第 5 章（NAT），第 9 章（防火墙） | 第 4 章（NAT、通用转发），第 8 章（防火墙） | 第 7 章 |
| 4 DNS | 第 5 章（DNS） | 第 2 章（DNS 一节） | 第 11 章 |
| 5 应用层 | 第 8 章，第 9 章（TLS） | 第 2 章，第 8 章（TLS） | 第 18 章（TLS） |
| 6 ISP / IP / VPS | 第 7 章（AS/路由概览） | 第 1 章（网络核心/ISP）、第 5 章（BGP） | — |
| 7 VPN / Overlay | 第 5 章（IP 隧道），第 9 章（IPsec/VPN） | 第 8 章（IPsec/VPN） | 第 18 章（IPsec） |
| 8 多云与跨云服务 | 第 7 章 | 第 5 章（OSPF/BGP） | — |

---

## 阶段 0：环境与工具

**目标**：搭好实验环境，掌握抓包工具的基本用法。

### 进度

- [ ] 阅读：《自顶向下》第 1 章、《图解》第 1、2 章
- [ ] 安装 Lima 并创建虚拟机
- [ ] 虚拟机内安装 Docker、Containerlab、网络工具
- [ ] Mac 上安装 Wireshark，打通「虚拟机抓包 → Mac 实时查看」
- [ ] 完成 Wireshark 入门练习

### 环境搭建

```bash
# Mac 上
brew install lima
brew install --cask wireshark
limactl start --cpus 4 --memory 8 --disk 40     # 创建名为 default 的 Ubuntu 虚拟机

# 日常使用
lima                      # 进入虚拟机
limactl stop default      # 关机
limactl start default     # 开机
limactl list              # 查看状态
limactl delete default    # 删除重建

# 虚拟机内
curl -fsSL https://get.docker.com | sudo sh
sudo usermod -aG docker $USER                     # 之后 exit 再重新 lima 进入
bash -c "$(curl -sL https://get.containerlab.dev)"
sudo apt install -y tcpdump tshark iproute2 iputils-ping traceroute mtr-tiny whois \
  ethtool netcat-openbsd dnsutils curl iptables nftables conntrack \
  wireguard-tools strongswan bridge-utils iperf3 haproxy
```

### 抓包链路

```bash
# Mac 终端：虚拟机内抓包，Mac 上 Wireshark 实时查看
lima sudo tcpdump -i any -U -w - | wireshark -k -i -

# 实验时关闭网卡卸载，避免出现超大包和校验和错误
sudo ethtool -K eth0 tso off gso off gro off tx off rx off
```

> **Lima 避坑提示**：
> - Lima 默认把 Mac 家目录**只读**挂载进虚拟机；如需在虚拟机里直接往本仓库的 `pcaps/` 写文件，启动时可加 `--mount-writable`（或在 `~/.lima/default/lima.yaml` 仅给本仓库目录配置 `writable: true`），否则先写到 `/tmp` 再拷回。
> - Apple Silicon（M 系列）Mac 跑 Containerlab 时，优先选择支持 `arm64` 的多架构镜像（如 `frrouting/frr`、`alpine`、`wbitt/network-multitool`）。

### Wireshark 入门练习

- [ ] 理解**抓包过滤**（BPF，如 `port 53`）与**显示过滤**（如 `tcp.flags.syn==1`）的区别
- [ ] 使用 Follow TCP Stream、Statistics → Conversations / IO Graph / Flow Graph
- [ ] 在 Mac 上抓一次「打开网页」，找到 DNS 查询、TCP 握手、TLS 握手、HTTP 请求

### 自测

- 五层模型每一层的作用是什么？各层的数据单位分别叫什么（比特/帧/包/段/报文）？
- 封装与解封装是怎么回事？一个 HTTP 请求从应用层到网线经历了哪些封装？

---

## 阶段 1：五层模型与网络设备（物理层 / 链路层 / 网络层）

**目标**：理解数据在局域网内和跨网段是如何传递的；搞懂家里每个网络设备的作用。

### 进度

- [ ] 阅读：《图解》第 3、4、5 章；《自顶向下》第 6 章、第 4 章、第 7 章（WiFi 部分）
- [ ] 实验 1.1～1.5
- [ ] 画出家庭网络拓扑
- [ ] 笔记：`notes/01-link-and-network-layer.md`

### 知识点

**物理层（了解）**
- 双绞线、光纤、无线；带宽与时延
- 光猫（ONT）：光电转换、PON、PPPoE 拨号

**链路层**
- 以太网帧结构、MAC 地址、MTU
- ARP：IP → MAC 的解析过程，ARP 缓存，免费 ARP
- 交换机：MAC 地址学习、转发、泛洪；广播域与冲突域
- VLAN：二层隔离
- WiFi：AP、SSID、2.4G/5G、信道、Mesh

**网络层**
- IPv4 地址、子网掩码、CIDR、网关、私有地址段
- 路由表、最长前缀匹配、默认路由
- ICMP：ping、Destination Unreachable、TTL 超时与 traceroute
- IP 分片与 MTU
- DHCP：DORA 四步
- IPv6 基础：地址格式、SLAAC

**网络设备对照**

| 设备 | 工作层 | 作用 | 生活中 |
|---|---|---|---|
| 光猫 | 物理/链路（路由模式时到网络层） | 光电转换、拨号 | 运营商装的那个盒子 |
| 交换机 | 链路层 | 按 MAC 转发 | 扩展网口 |
| 网桥 | 链路层 | 软件实现的交换机 | Linux bridge、Docker 的 docker0 |
| AP | 链路层 | 无线接入，相当于无线交换机 | 无线路由器的 AP 模式、吸顶 AP |
| 路由器 | 网络层 | 跨网段转发，通常兼 NAT/DHCP/DNS/防火墙 | 家用无线路由器 |

### 实验

- [ ] **1.1 两台主机直连**：两个 netns 用 veth 直连，配置 IP，互 ping；抓 ARP 请求/应答和 ICMP。
- [ ] **1.2 网桥当交换机**：三个 netns 接入同一个 Linux bridge；观察 `bridge fdb show` 中的 MAC 学习表；在 bridge 上抓包看广播与单播的区别。
- [ ] **1.3 路由器连通两个子网**：一个 netns 开启 `ip_forward` 充当路由器，连接 `10.0.1.0/24` 与 `10.0.2.0/24`；配置默认网关；traceroute 观察 TTL；抓包对比路由前后 MAC 地址的变化（IP 不变、MAC 逐跳改变）。
- [ ] **1.4 多跳路由与路由故障**：串联两个路由器，配置静态路由；故意删掉一条路由，观察 ICMP 不可达；制造路由环路，观察 TTL 耗尽。
- [ ] **1.5 DHCP**：在网桥上运行 dnsmasq 作为 DHCP 服务器，客户端 netns 获取地址，抓 DORA 四个包。
- [ ] **（可选）1.6 MTU 与分片**：降低链路 MTU，发送大包，观察分片；设置 DF 位观察 ICMP Fragmentation Needed。
- [ ] **（可选）1.7 VLAN**：在 bridge 上开启 vlan_filtering，验证不同 VLAN 间隔离。

### 生活映射

- [ ] 登录家里路由器管理页面，找到：WAN 口地址、LAN 网段、DHCP 地址池、已连接设备列表
- [ ] 检查家里是否分配了**公网 IPv6 前缀**（`/56` 或 `/60`），了解终端 SLAAC / DHCPv6 获取地址的方式
- [ ] 画出家庭网络拓扑：光猫 → 路由器 → 交换机/AP → 终端
- [ ] 判断光猫是**桥接模式**还是**路由模式**，路由器是否存在**双重 NAT**
- [ ] 在 Mac 上执行 `netstat -rn`、`arp -a`、`traceroute baidu.com`，解释每一行

### 自测

- 同一网段内 A ping B，完整过程是什么？跨网段呢？
- 为什么数据包经过路由器后 MAC 地址变了而 IP 地址不变？
- 交换机和路由器的本质区别是什么？AP 模式和路由模式的区别是什么？
- 为什么光猫建议改成桥接，由路由器拨号？
- traceroute 的原理是什么？为什么有些跳显示 `* * *`？

---

## 阶段 2：传输层 TCP / UDP 完整生命周期

**目标**：彻底搞懂 TCP 从建立、传输到断开的全过程，以及可靠传输和拥塞控制机制；理解 UDP 和 QUIC。

### 进度

- [ ] 阅读：《图解》第 6 章；《自顶向下》第 3 章（《详解卷一》第 10、12～17 章抓包时按需查阅）
- [ ] 核心实验 2.1、2.4、2.6、2.7（进阶：2.2、2.3、2.5）
- [ ] 笔记：`notes/02-tcp-udp.md`

### 知识点

**UDP**
- 报文结构、无连接、不可靠；适用场景（DNS、音视频、游戏、QUIC）

**TCP 连接管理**
- 报文头部：端口、序列号、确认号、标志位、窗口、选项（MSS、窗口缩放、SACK、时间戳）
- 三次握手：为什么是三次；初始序列号；SYN 队列与 Accept 队列；SYN Flood
- 四次挥手：为什么是四次；半关闭；TIME_WAIT 的作用与时长；CLOSE_WAIT 堆积的原因
- RST：何时出现（端口未监听、异常关闭、SO_LINGER）
- TCP 状态机

**可靠传输**
- 确认与累计确认、超时重传（RTO）、快速重传、SACK
- 滑动窗口与流量控制、零窗口探测
- Nagle 算法与延迟确认

**拥塞控制**
- 慢启动、拥塞避免、快速恢复
- Cubic 与 BBR
- 带宽时延积（BDP）、长肥管道

**其他**
- Keepalive
- QUIC：为什么基于 UDP、0-RTT、连接迁移、解决队头阻塞

### 实验

- [ ] **2.1 完整生命周期**：用 `nc` 建立服务端与客户端，发送数据后关闭；抓包看三次握手 → 数据传输 → 四次挥手，对照状态机；用 `ss -tan` 观察 TIME_WAIT。
- [ ] **（进阶）2.2 RST 场景**：连接一个未监听的端口；服务端进程被强制杀掉时客户端继续发送。
- [ ] **（进阶）2.3 半连接与全连接队列**：服务端只 listen 不 accept，压测观察队列溢出（`ss -lnt`、`netstat -s`）。
- [ ] **2.4 丢包与重传**：用 `tc netem` 注入丢包和乱序，观察超时重传、快速重传、SACK、重复 ACK。
- [ ] **（进阶）2.5 流量控制**：接收方故意不读数据，观察窗口缩小到 0 和零窗口探测。
- [ ] **2.6 拥塞控制**：用 `tc netem` 设置延迟和限速，`iperf3` 压测，分别使用 cubic 和 bbr，用 `ss -ti` 观察 cwnd、rtt，并用 Wireshark 的 TCP Stream Graph 对比。
- [ ] **2.7 UDP 对比**：用 `nc -u` 发送 UDP，与 TCP 抓包对比；在丢包环境下观察 UDP 的表现。

```bash
# tc netem 示例：给 veth 加 100ms 延迟、1% 丢包、限速 10Mbit
sudo ip netns exec h1 tc qdisc add dev veth1 root netem delay 100ms loss 1% rate 10mbit
sudo ip netns exec h1 tc qdisc del dev veth1 root
```

### 工作映射

- [ ] 读懂 TTNet 中的 `srtt`、`ttfb`、`body_recv`、`rd_rsp_bdy_io_pd_cnt`、`quic.fin_rcv` 等字段
- [ ] 理解连接池、Keep-Alive、连接复用对接口耗时的影响
- [ ] 理解常见报错：`connection reset by peer`、`connection refused`、`i/o timeout`、`broken pipe`

### 自测

- 画出 TCP 状态机，并说出每个状态在什么时机出现。
- 为什么握手是三次、挥手是四次？挥手能变成三次吗？
- TIME_WAIT 为什么是 2MSL？服务器大量 TIME_WAIT / CLOSE_WAIT 分别说明什么问题？
- 流量控制和拥塞控制的区别是什么？
- 一个 100KB 的响应、RTT 120ms，在慢启动下大约需要几个 RTT 传完？
- QUIC 相比 TCP + TLS 省掉了哪些往返？

---

## 阶段 3：NAT（SNAT / DNAT）、防火墙与流量转发

**目标**：彻底搞懂 Netfilter 包流向、SNAT / DNAT / 双向 NAT / Hairpin NAT、有状态防火墙与策略路由，能用 Linux 实现「家用路由器」和「四层流量中转机」。

### 进度

- [ ] 阅读：《图解》第 5 章（NAT）、第 9 章（防火墙）；《自顶向下》第 4 章（NAT）、第 8 章（防火墙）（《详解卷一》第 7 章按需查阅）
- [ ] 核心实验 3.1～3.4、3.6、3.8（进阶：3.5、3.7、3.9）
- [ ] 笔记：`notes/03-nat-firewall.md`

### 知识点

**Netfilter 与包流向（核心）**
- 五个 Hook 点与路由判决的先后关系：`PREROUTING → 路由判决 → INPUT / FORWARD → OUTPUT → POSTROUTING`
- 为什么 **DNAT 必须在 PREROUTING（路由前）**，而 **SNAT 必须在 POSTROUTING（路由后）**
- iptables 四表五链（raw / mangle / nat / filter）与 nftables 基础
- conntrack 连接跟踪：NAT 只对连接的**首包**查表，后续包和回程包由 conntrack 自动完成地址还原

**NAT 全景（SNAT / DNAT / 双向 NAT / 透明代理）**
- **SNAT vs MASQUERADE**：固定公网 IP 用 SNAT（指定源地址、开销更低），动态公网 IP（如家宽 PPPoE）用 MASQUERADE
- **DNAT / 端口映射**：改写目的 IP/端口，实现公网入口暴露内网服务或流量中转
- **双向 NAT（DNAT + SNAT / Full NAT）**：跨机端口转发（`客户端 → 中转机 → 目标机`）时为何必须同时做 SNAT，否则触发**非对称路由**导致回包直接发给客户端并被 RST
- **Hairpin NAT（NAT 回流 / 反射）**：内网主机通过公网 IP/域名访问同网段另一台内网主机时的回流问题与解法
- **1:1 NAT 与透明代理**：`REDIRECT` 与 `TPROXY` 的区别与适用场景
- NAT 类型：完全锥形、受限锥形、端口受限锥形、对称型；STUN 与 P2P 打洞
- 运营商级 NAT（CGNAT）、公网 IP、DDNS、UPnP、DMZ；**无公网 IPv4 时的公网 IPv6 直连与路由器 IPv6 防火墙放行**

**流量转发与策略路由（PBR）**
- 四层转发（iptables / nftables / LVS / HAProxy TCP）vs 七层转发（Nginx 反向代理）：本阶段先建立概念边界（性能、源 IP 保留与 PROXY Protocol / `X-Forwarded-For`），七层实操放阶段 5/6
- Linux 策略路由：`ip rule` + 多路由表（`/etc/iproute2/rt_tables`）、`fwmark` 标记分流
- `rp_filter`（反向路径过滤）：多网卡、非对称路由、隧道转发场景下的经典大坑

**防火墙与云上对照**
- 有状态防火墙（`ESTABLISHED,RELATED`）与无状态 ACL；`DROP` 与 `REJECT` 的区别
- 云上**安全组**（有状态）与**网络 ACL**（无状态）的区别

### 实验

- [ ] **3.1 Linux 当家用路由器（SNAT / MASQUERADE）**：内网 netns 通过「路由器 netns」访问「公网」；分别用 SNAT 和 MASQUERADE 实现，抓包对比 NAT 前后的源 IP 和端口。
- [ ] **3.2 端口映射（DNAT）**：用 DNAT 把「公网」端口映射到内网的 HTTP 服务，对比入站与回程报文。
- [ ] **3.3 conntrack 观察**：用 `conntrack -L` / `conntrack -E` 实时观察连接跟踪条目，理解 NAT 回程报文如何被还原。
- [ ] **3.4 防火墙规则**：默认拒绝入站、放行已建立连接（`ct state established,related`）；对比 `DROP` 与 `REJECT` 抓包表现。
- [ ] **（进阶）3.5 双重 NAT**：串联两级 NAT，复现「光猫路由模式 + 路由器」场景，观察端口映射为何失效。
- [ ] **3.6 跨机流量中转（DNAT + SNAT 双向 NAT）**：搭建 `client → relay → target` 三节点拓扑；先在 `relay` 上只配 DNAT，抓包观察**非对称路由**与 RST；再补上 SNAT 打通中转。
- [ ] **（进阶）3.7 Hairpin NAT（NAT 回流）**：让内网主机 A 访问路由器公网 IP 的映射端口（指向同网段主机 B），复现失败并用双向 NAT 修复。
- [ ] **3.8 策略路由与多出口分流**（阶段 7 分流前置）：给路由器接两条「外网」链路，使用 `ip rule` + 多路由表实现按源 IP 或目标网段走不同出口；顺带验证开启严格 `rp_filter=1` 时非对称路由为何丢包。
- [ ] **（可选）3.9 观察 Docker**：查看 Docker 自动生成的 iptables 规则，理解 `-p 8080:80` 和容器出网的 NAT 实现。

### 生活映射

- [ ] 对比路由器 WAN 口 IP 与 `curl ifconfig.me` 的结果，判断家里是公网 IPv4 还是 CGNAT
- [ ] 若为 CGNAT，检查家宽公网 IPv6 与路由器 IPv6 防火墙设置，理解「无 NAT 的公网直连 + 防火墙最小放行」
- [ ] 了解路由器的端口转发、NAT 回流、DMZ、UPnP 设置
- [ ] 了解 DDNS 的作用与局限

> **里程碑建议**：完成阶段 3 后，如果手痒可以提前买 1 台便宜 KVM VPS + 1 个域名，把阶段 4（DNS）和阶段 5（HTTPS / 自动证书）直接在真实公网跑起来，正反馈更强。

### 自测

- 画出 Netfilter 五个 Hook 点与路由判决的流程图：为什么 DNAT 在 PREROUTING、SNAT 在 POSTROUTING？
- SNAT 和 MASQUERADE 的本质区别是什么？什么场景该用哪个？
- 做跨机端口中转（A → B → C）时，只配 DNAT 不配 SNAT 会发生什么？如果希望 C 看到 A 的真实源 IP 有哪些方案？
- 什么是 Hairpin NAT？为什么内网访问自己的 DDNS 域名有时会不通？
- 内网主机访问外网时，NAT 设备做了什么？回包如何找回内网主机？
- 为什么 NAT 后外部无法主动访问内网？P2P 打洞是怎么绕过的？
- DROP 和 REJECT 对客户端来说表现有什么不同？云上安全组和网络 ACL 的区别是什么？

---

## 阶段 4：DNS 与自建 DNS

**目标**：理解域名解析的完整过程，能自建权威 DNS 和递归 DNS，能排查解析问题。

### 进度

- [ ] 阅读：《图解》第 5 章（DNS）；《自顶向下》第 2 章（DNS 一节）（《详解卷一》第 11 章按需查阅）
- [ ] 核心实验 4.1～4.3、4.5（进阶：4.4）
- [ ] 笔记：`notes/04-dns.md`

### 知识点

- 域名层级：根、顶级域、二级域；根服务器
- 递归解析与迭代解析；递归解析器、权威服务器、转发器
- 记录类型：A、AAAA、CNAME、NS、SOA、MX、TXT、PTR、SRV
- TTL 与多级缓存（浏览器、操作系统、路由器、递归解析器）
- DNS 报文格式；UDP 53 与 TCP 53；EDNS
- DNS 与 CDN：GSLB、ECS、HTTPDNS
- 安全：DNS 污染、劫持、DNSSEC、DoH、DoT
- 内外网解析不同（Split-horizon）、条件转发、私有区域

### 实验

- [ ] **4.1 跟踪真实解析**：`dig +trace www.example.com`，逐级解释输出；抓包看 DNS 报文。
- [ ] **4.2 自建权威 DNS**：用 CoreDNS 或 bind 托管 `lab.internal` 区域，配置 A、CNAME、MX 记录。
- [ ] **4.3 自建递归 DNS**：用 unbound 做递归解析器，对接 4.2 的权威服务器；观察缓存命中与 TTL 递减。
- [ ] **（进阶）4.4 Split-horizon**：同一个域名对内网和外网返回不同结果。
- [ ] **4.5 条件转发**：指定域名转发到特定 DNS（为阶段 8 的跨云解析做准备）。
- [ ] **（可选）4.6 真实域名实操**：若已提前购置域名，配置真实 A / AAAA / CNAME / TXT 记录，用不同公共 DNS（`1.1.1.1` / `223.5.5.5`）验证缓存与 TTL 生效过程。

### 生活与工作映射

- [ ] 在家里部署 AdGuard Home 或 Pi-hole（可以跑在 Lima 或闲置设备上），理解它如何实现去广告
- [ ] 理解「修改 DNS 后不生效」的原因及排查方法
- [ ] 理解 TTNet 中的 `dns` 字段、HTTPDNS 与 `url_dispatch` 换域名

### 自测

- 浏览器输入一个域名，到拿到 IP 的完整过程是什么？
- 为什么 CNAME 不能和其他记录同时用在根域名上？
- DNS 什么时候走 TCP？
- CDN 是如何利用 DNS 把用户调度到最近节点的？

---

## 阶段 5：应用层 HTTP / HTTPS / RPC

**目标**：掌握 HTTP 各版本、TLS 握手和 RPC 的原理，熟练使用 Wireshark 和 Charles 分析应用层流量。

### 进度

- [ ] 阅读：《图解》第 8、9 章；《自顶向下》第 2 章、第 8 章（TLS）（《详解卷一》第 18 章按需查阅）
- [ ] 核心实验 5.2～5.4、5.6、5.7（进阶：5.1、5.5）
- [ ] 笔记：`notes/05-http-https-rpc.md`

### 知识点

**HTTP**
- HTTP/1.1：报文结构、方法、状态码、头部、Keep-Alive、分块传输、缓存（Cache-Control、ETag）、Cookie
- HTTP/2：二进制分帧、多路复用、HPACK、流与优先级；TCP 层的队头阻塞
- HTTP/3：基于 QUIC，解决队头阻塞，0-RTT
- 代理：正向代理、反向代理、CDN

**HTTPS / TLS**
- 对称加密、非对称加密、数字签名、证书、CA、证书链
- **ACME 与真实证书自动化**：Let's Encrypt（HTTP-01 / DNS-01 验证）、Caddy / Certbot 自动签发与续期
- TLS 1.2 与 TLS 1.3 握手对比；会话复用；0-RTT
- SNI、ALPN
- 中间人攻击与证书校验

**RPC**
- RPC 的本质：IDL + 序列化 + 传输 + 服务治理
- gRPC：HTTP/2 + Protobuf；Thrift
- RPC 与 HTTP API 的对比

**工具**
- Wireshark：解密 TLS、解析 HTTP/2、gRPC、QUIC
- Charles：代理原理、MITM 根证书、断点、Map Local/Remote、Rewrite、弱网模拟
- curl：`-v`、`--trace-time`、`-w` 输出各阶段耗时

### 实验

- [ ] **（进阶）5.1 手写 HTTP**：用 `nc` 手工发送 HTTP/1.1 请求，观察原始报文。
- [ ] **5.2 自签证书与真实 HTTPS**：用 openssl 生成 CA 和服务端证书，nginx 配置 HTTPS；`openssl s_client` 查看握手和证书链（若已有公网域名 + VPS，顺手用 Caddy 或 Certbot 体验一次 Let's Encrypt 自动签发真实证书）。
- [ ] **5.3 解密 HTTPS**：导出 TLS 密钥给 Wireshark 解密流量，对比 TLS 1.2 与 TLS 1.3 的握手往返次数。（避坑：Ubuntu / macOS 默认自带 `curl` 通常**不支持** `SSLKEYLOGFILE`，建议直接用 `openssl s_client -keylogfile`、Chrome/Firefox 或 Go `tls.Config.KeyLogWriter` 导出密钥。）
- [ ] **5.4 HTTP/1.1 vs HTTP/2 vs HTTP/3**：同时开启三者，抓包对比；在丢包环境下（`tc netem`）对比队头阻塞的影响。（避坑：Ubuntu apt 默认 nginx 可能未编译 HTTP/3 模块，建议用官方 `nginx:1.27` Docker 镜像或 `Caddy`。）
- [ ] **（进阶）5.5 gRPC**：用 Go 写一个最小 gRPC 服务，抓包看 HTTP/2 帧与 Protobuf 编码。
- [ ] **5.6 Charles**：给手机配置代理并安装根证书，抓 App 请求；使用 Map Local 做 Mock、Throttle 模拟弱网。
- [ ] **5.7 接口耗时拆解**：用 `curl -w` 拆分 DNS、建连、TLS、首包、传输各阶段耗时。

```bash
curl -o /dev/null -s -w 'dns=%{time_namelookup} tcp=%{time_connect} tls=%{time_appconnect} ttfb=%{time_starttransfer} total=%{time_total}\n' https://example.com
```

### 工作映射

- [ ] 对照 TTNet 字段理解一次请求的耗时构成（DNS / 建连 / TLS / TTFB / body）
- [ ] 理解 `server-timing`、CDN 回源、`x-tt-logid` 链路追踪的作用
- [ ] 理解公司内部 RPC 框架的传输协议与序列化方式

### 自测

- HTTPS 握手过程中，对称密钥是怎么协商出来的？
- 为什么 Charles 能抓 HTTPS？需要什么前提？App 做了证书锁定（Pinning）会怎样？
- HTTP/2 解决了什么问题，又遗留了什么问题？HTTP/3 是怎么解决的？
- 为什么内部服务间调用多用 RPC 而不是 HTTP+JSON？

---

## 阶段 6：ISP、IP 体系（住宅 / 机房）与 VPS 实战

**目标**：搞懂真实公网的运营体系（ISP / ASN / 线路），理解住宅 IP、商宽 IP 与机房 VPS IP 的本质差异和风控原理，掌握 VPS 选型、内核调优、流量转发与内网穿透实战。

### 进度

- [ ] 阅读：《自顶向下》第 1 章（网络核心与 ISP 结构）、第 5 章（ISP 间路由与 BGP 概览）
- [ ] 实战 6.1～6.6
- [ ] 笔记：`notes/06-isp-ip-vps.md`

### 知识点

**ISP 与真实互联网线路**（注：本阶段从**运维与观测视角**理解 ASN 与 BGP 广播，阶段 8 再用 FRR 动手配置 BGP 协议）
- 互联网分层：Tier 1 / Tier 2 / Tier 3 运营商、IXP（互联网交换中心）
- 运营商互联方式：Peering（对等互联）与 Transit（转接购买）；AS（自治系统）与 ASN
- 国内三大运营商骨干网与常见国际线路：
  - 电信：163 骨干网（AS4134）、CN2 GT / CN2 GIA（AS4809）
  - 联通：AS4837、AS9929（A 网）
  - 移动：CMI（AS58453）、CMIN2（AS58807）
  - 机房线路：单线、BGP 多线、国际线路（NTT / Cogent / HE / Telia / PCCW 等）
- 去程路由与回程路由（非对称路由很常见）；晚高峰拥塞、跨网与国际出口丢包的成因

**IP 体系：住宅 IP vs 商宽 IP vs 机房（VPS）IP**
- IP 分配与归属：RIR（APNIC / ARIN / RIPE 等）、WHOIS、PTR 反向解析、BGP 广播与第三方地理/属性数据库（MaxMind / IPinfo / Scamalytics）
- 三类 IP 对比：
  - **住宅 IP（家宽 / Residential）**：归属消费级 ISP ASN；常见 PPPoE 动态 IP 或 CGNAT；上下行不对称；通常封锁 80/443/25 端口；目标网站风控权重最低
  - **商宽 / 专线 IP**：归属 ISP 企业线；固定公网 IP、上下行对等、有 SLA，部分可备案/开放端口
  - **机房 IP（Datacenter / Hosting / VPS）**：归属云厂商或 IDC ASN；带宽大、延迟稳、常为 BGP 多线；但容易被目标站点识别为服务器流量并触发风控/验证码
- **原生 IP vs 广播 IP**：原生 IP（RIR 注册归属地与物理机房一致）vs 广播 IP（把 A 地段 IP 通过 BGP 播到 B 地机房，常导致地理库和流媒体区域识别不一致）；Anycast 原理；「双 ISP / 家宽 VPS」的本质
- **网站风控与泄露检测原理**：IP 类型（`isp` / `hosting` / `proxy`）、ASN、IP 复用度与黑名单、DNS 泄露、WebRTC 泄露、TLS 指纹（JA3/JA4）与环境一致性

**VPS 底层与网络实战**
- 虚拟化差异：**KVM**（独立内核，可开启 BBR、配置 WireGuard、自由操作 iptables/nftables）vs **OpenVZ / LXC**（共享宿主机内核，网络调优与隧道能力受限）
- VPS 选型关注点：地域与三网回程线路、虚拟化类型、IPv4/IPv6 双栈、IP 纯净度、带宽限速与流量计费、云厂商安全组
- 安全加固与防火墙：SSH 密钥登录、禁用密码与 root 登录、fail2ban、云控制台安全组 + 机内 nftables/ufw 双层放行
- Linux 网络内核调优（`sysctl`）：`ip_forward`、TCP BBR + fq 队列、按 BDP 调整 `rmem/wmem` 缓冲、`rp_filter`、conntrack 表大小
- VPS 常见网络玩法：
  - 四层/七层端口中转（iptables/nftables DNAT+SNAT、HAProxy、socat、Nginx stream）
  - 内网穿透（frp、反向 SSH 隧道、Cloudflare Tunnel）：家宽无公网 IP 时通过 VPS 暴露内网服务

### 实战

- [ ] **6.1 路由与 ASN 侦察**：用 `mtr`、`nexttrace`、`whois` 跟踪从家里到国内不同云厂商及海外节点的去程路径，识别沿途 ASN 与线路类型（163 / 4837 / CMI 等）。
- [ ] **6.2 IP 属性体检**：对比家庭宽带 IP（含公网 IPv6）、手机蜂窝网络 IP、云 VPS IP 的 WHOIS、ASN、IP 类型（ISP vs Hosting）、PTR 记录与地理库结果。
- [ ] **6.3 购买并加固第一台 VPS**：选一台低配 KVM VPS（建议支持 IPv4/IPv6 双栈），完成 SSH 密钥登录、安全组与 nftables 最小放行、开启 BBR，用 `iperf3` 对比开启 BBR 前后及不同窗口大小下的单线程吞吐（若有域名，可顺手用 Caddy 挂一个自动 HTTPS 站点）。
- [ ] **6.4 回程路由测试**：在 VPS 上向国内三网（电信/联通/移动）测试回程路径，对比自己家里的去程路由，观察非对称路由与晚高峰丢包变化。
- [ ] **6.5 VPS 流量中转（端口转发）**：用阶段 3 的知识在 VPS 上配置 `nftables/iptables`（DNAT + SNAT）和 HAProxy TCP 转发，实测转发前后的延迟、吞吐以及目标端看到的源 IP。
- [ ] **6.6 内网穿透实战**：在无公网 IP 的家庭网络（或 Lima）中，借助 VPS 部署 `frp`（或 SSH 反向隧道）把本地服务暴露到公网，抓包理解控制通道与数据通道的工作方式。

### 自测

- Tier 1、Tier 2、Tier 3 运营商如何分层？Peering 和 Transit 的区别是什么？
- 为什么同一台 VPS 白天顺畅、晚高峰丢包严重？为什么去程和回程走的线路常常不一样？
- 网站是如何区分「住宅 IP」和「机房 VPS IP」的？原生 IP 和广播 IP 的区别是什么？
- KVM 和 LXC/OpenVZ 的 VPS 在做网络实验和内核调优时有哪些关键区别？
- 家里没有公网 IP 时，通过 VPS 做内网穿透（如 frp）数据包是怎么流动的？

---

## 阶段 7：VPN 与 Overlay 组网（实验环境 → VPS 与家宽联动）

**目标**：理解 VPN 与现代 Overlay 组网的原理，能在实验环境中搭建 WireGuard 和 IPsec，并把 VPS 与家庭住宅网络打通（双向互联与分流）。

### 进度

- [ ] 阅读：《图解》第 5 章（IP 隧道）、第 9 章（IPsec/VPN）；《自顶向下》第 8 章（IPsec/VPN）（《详解卷一》第 18 章按需查阅）
- [ ] 核心实验 7.2、7.3、7.4、7.6（进阶：7.1、7.5）
- [ ] VPS + 家宽联动实战
- [ ] 笔记：`notes/07-vpn-overlay.md`

### 知识点

- 隧道与封装：GRE、IPIP、VXLAN（了解）
- VPN 分类：远程接入（Client-to-Site）与站点到站点（Site-to-Site）
- WireGuard：密钥对、Peer、AllowedIPs（路由即访问控制）、基于 UDP、内核态性能
- IPsec：IKEv1/IKEv2、SA、ESP/AH、传输模式与隧道模式、NAT-T（UDP 4500）
- OpenVPN（了解）：基于 TLS
- **现代 Overlay 组网**：Tailscale / Headscale / WireGuard Mesh 原理（控制面与数据面分离、STUN 打洞直连 + DERP 中继兜底）
- 路由与出口控制：全局路由 vs 分流路由（Split Tunnel）、结合阶段 3 的策略路由（`ip rule` + 多路由表）做按源/按目标分流、Exit Node（出口节点）原理
- 常见问题：MTU / MSS（能 ping 通但大包/HTTPS 卡住）、NAT 后面的 Peer、Keepalive、DNS 泄露

### 实验（Containerlab）

- [ ] **（进阶）7.1 GRE 隧道**：先搭一个不加密的隧道，理解「封装」与外层/内层报头。
- [ ] **7.2 WireGuard 站点到站点**：两个站点通过「公网」打通内网，配置静态路由；抓包看外层 UDP 和内层流量。
- [ ] **7.3 WireGuard 远程接入**：模拟「笔记本」接入「公司内网」，对比全局路由与分流路由。
- [ ] **7.4 IPsec 站点到站点**：用 strongSwan 配置 IKEv2；抓包看 IKE 协商（UDP 500）和 ESP。
- [ ] **（进阶）7.5 NAT 穿越**：一端放在 NAT 后面，观察 IPsec 切换到 UDP 4500；WireGuard 配置 `PersistentKeepalive`。
- [ ] **7.6 MTU 问题**：复现「ping 通但 HTTPS 卡住」，用 MSS Clamping 修复。

### VPS 与家宽联动实战

- [ ] 在阶段 6 准备好的 VPS 上部署 WireGuard 服务端，Mac 和手机作为客户端接入
- [ ] 让家里的设备（路由器 / 闲置主机 / NAS）也作为 Peer 接入，实现**方向一**：在外面安全访问家庭内网（NAS、路由器管理页、局域网服务）
- [ ] 实现**方向二（家宽出口实验）**：在组网内结合 `ip rule` 策略路由与 NAT，将指定测试流量经由住宅节点出口，验证出口 IP 变为住宅 IP、检查 DNS 是否泄露、抓包验证 MTU 与延迟变化
- [ ] **（可选）家宽公网 IPv6 直连**：若家宽有公网 IPv6（无公网 IPv4），配合 IPv6 DDNS + 路由器 IPv6 防火墙放行 WireGuard UDP 端口，体验不经 VPS 中转直接连回家的延迟对比
- [ ] （可选）部署自建 Headscale + Tailscale 客户端，对比手动维护 WireGuard 配置与 Overlay 自动打洞的体验
- [ ] 抓包对比：VPN 开启前后，同一个请求在公网上的样子

> ⚠️ 自建 VPN 与网络互联须遵守当地法律法规和公司规定；本阶段用于学习组网和远程访问自有网络。

### 自测

- VPN 的本质是什么？一个包进入隧道前后的结构是怎样的？
- WireGuard 的 `AllowedIPs` 同时承担了哪两个作用？
- IPsec 为什么需要 NAT-T？Tailscale / Headscale 相比传统静态配置的 WireGuard 解决了什么问题？
- 为什么 VPN 环境下容易出现 MTU 问题？如何定位与解决？
- 当流量经由远程出口节点（如家宽 Exit Node）出网时，需要配合哪些路由、NAT 和 DNS 配置？

---

## 阶段 8：企业组网、多云互联与跨云服务搭建

**目标**：理解企业网络与云网络架构，能在实验环境中搭建「多云 + 办公室」互联网络，并能在真实多云/多 VPS 环境上**部署一套高可用的跨云服务**。

### 进度

- [ ] 阅读：《图解》第 7 章；《自顶向下》第 5 章（OSPF、BGP）
- [ ] 实验 8.1～8.8（Containerlab）
- [ ] 实战 8.9～8.11（真实多云 / 跨云服务搭建）
- [ ] 笔记：`notes/08-enterprise-multicloud.md`

### 知识点

**动态路由**
- 静态路由与动态路由
- OSPF：链路状态、区域
- BGP：AS、eBGP / iBGP、路径属性、路由通告与过滤

**云网络与多云互联**
- VPC、子网、路由表、互联网网关、NAT 网关、安全组、网络 ACL
- 跨云互联方案选型与成本/性能对比：
  - 云上 VPN 网关（IPsec + BGP，默认双隧道）
  - 自建 Overlay 组网（WireGuard Mesh / Tailscale / Headscale）
  - 专线（AWS Direct Connect / 阿里云高速通道）与云企业网（CEN / Transit Gateway）
- 办公网、IDC、云之间的拓扑：Hub-Spoke 与 Full Mesh；网段规划与重叠时的 NAT 解法
- 跨云私有 DNS：私有区域、条件转发
- 高可用：双隧道主备、BGP 收敛、BFD（了解）

**搭建跨云服务（应用与流量治理）**
- **跨云统一入口与流量调度**：DNS 轮询 / GeoDNS / Anycast / 云 LB；边缘接入网关（Nginx / HAProxy / Envoy）做七层/四层跨云反代
- **跨云服务发现**：跨云私有 DNS（CoreDNS 条件转发）或注册中心（Consul），屏蔽底层 IP 变化
- **跨云高可用与容灾**：主动健康检查与故障摘除、主备切换（Active-Passive）vs 多活（Active-Active）
- **跨云延迟与性能调优**：同城（1～3ms）vs 跨省（30ms）vs 跨国（150ms+）对长连接复用、连接池大小、超时/重试策略的影响；数据库/缓存跨云访问陷阱（同步复制 vs 异步复制、就近读/中心写）
- **跨云安全边界**：后端服务**不暴露公网端口**（仅监听私网/隧道 IP）、安全组最小权限、服务间 mTLS（公网直连 vs 隧道内网的取舍）

### 实验拓扑（Containerlab）

```
   AWS VPC 10.1.0.0/16          阿里云 VPC 10.2.0.0/16
   [aws-vm]──[aws-gw]            [ali-gw]──[ali-vm]
                 \  公网 IP       公网 IP  /
                  \                       /
                   ─────[ inet 公网 ]─────
                             │
                        [office-gw] (NAT 后面)
                             │
                     [office-pc] 192.168.1.0/24
```

- [ ] **8.1 OSPF 入门**：三台 FRR 路由器跑 OSPF，断开链路观察收敛。
- [ ] **8.2 BGP 入门**：两个 AS 之间建立 eBGP，通告与过滤路由。
- [ ] **8.3 多云 IPsec 互联**：按上面的拓扑，三方之间建立 IPsec 隧道，先使用静态路由打通。
- [ ] **8.4 隧道上跑 BGP**：把静态路由换成 BGP，模拟云厂商 VPN 网关的工作方式。
- [ ] **8.5 双隧道高可用**：每对站点之间建立两条隧道，断开主隧道，观察 BGP 切换与业务中断时间。
- [ ] **8.6 跨云私有 DNS**：各站点部署 DNS，通过条件转发实现 `*.aws.internal`、`*.ali.internal`、`*.office.internal` 互相解析。
- [ ] **（可选）8.7 网段重叠**：让两个 VPC 使用相同网段，用双向 NAT 实现互通。
- [ ] **（可选）8.8 Hub-Spoke**：以办公室为中心转发云之间的流量，对比 Full Mesh 的优缺点。

### 真实跨云服务搭建实战

> **费用避坑策略**：
> - **8.9～8.11 跨云服务实战**优先用两台便宜/按量 VPS（或不同云的免费额度主机）+ **WireGuard / strongSwan** 完成，几乎零额外网络费。
> - AWS / 阿里云的**原生 VPN 网关、NAT 网关、EIP** 均按小时计费（忘删会持续扣费），仅在最后开 **1～2 小时**做控制台对照验证，设好闹钟**测完立刻销毁**。

- [ ] **8.9 跨云底层打通**：在云 A 与云 B 之间用 WireGuard（或 strongSwan IPsec）打通私网，记录 MTU、延迟与吞吐基线。
- [ ] **8.10 部署跨云微服务 Demo**：
  - **云 A（入口层）**：部署 Nginx / Caddy / HAProxy 网关（公网域名 + 自动 HTTPS）+ Go API Gateway，负责公网 TLS 终结、上游健康检查与连接池复用
  - **云 B（后端层）**：部署 Go HTTP/gRPC 业务服务 + Redis/DB，**安全组关闭公网业务端口**，仅通过私网/隧道 IP 接收来自云 A 的流量
  - **跨云域名解析**：配置私有 DNS（CoreDNS 条件转发），云 A 通过 `svc.cloudb.internal` 调用云 B 服务
- [ ] **8.11 故障切换与端到端性能验证**：
  - 准备备用后端节点（如在云 A 或另一台 VPS），手动断开云 B 服务或隧道，观察网关健康检查摘除与自动切换时间
  - 用 `curl -w` / `iperf3` / tcpdump 拆解一次跨云请求的完整耗时（客户端 → 云 A TLS → 跨云隧道 RTT → 云 B 业务处理），对比开启 Keep-Alive/HTTP2 连接复用前后的差异
- [ ] **（按需限时体验）云原生 VPN 网关对照**：在 AWS / 阿里云创建 VPC + 原生 VPN 网关与另一端建 IPsec 隧道，对照实验环境逐项核对 VPC 路由表、安全组、BGP 配置后**立即释放所有计费资源**

### 自测

- 云上 VPN 网关为什么默认提供两条隧道？为什么推荐使用 BGP 而不是静态路由？
- 自建 WireGuard Overlay 互联、云厂商 VPN 网关、专线三种跨云方案分别适合什么阶段与场景？
- 两个 VPC 网段重叠时有哪些解决方案？
- 隧道通了但跨云的域名解析不了，应该怎么排查和设计？
- 跨云服务间调用用「公网 HTTPS + mTLS」还是「内网 VPN/Overlay 隧道」，各有什么利弊？
- 当服务间 RTT 从 2ms 增加到 60ms，HTTP/RPC 的连接池、超时、重试和数据库读写架构需要做什么调整？

---

## 附录 A：常用命令速查

```bash
# 接口与地址
ip addr / ip link / ip -br a
# 路由与策略路由
ip route / ip route get 8.8.8.8 / ip rule show / ip route show table all
# 邻居（ARP）
ip neigh
# netns
ip netns add h1 / ip netns exec h1 <cmd> / ip -n h1 addr
# veth / bridge
ip link add veth1 type veth peer name veth2
ip link add br0 type bridge && ip link set veth1 master br0
bridge fdb show
# 连接与套接字
ss -tanp / ss -ti / ss -lnt / netstat -s
# 抓包
tcpdump -i any -nn -e 'tcp port 80'
tcpdump -i eth0 -w x.pcap
# 网络损伤模拟
tc qdisc add dev eth0 root netem delay 100ms loss 1%
# NAT、防火墙与内核调优
iptables -t nat -L -n -v / nft list ruleset / conntrack -L / conntrack -E
sysctl net.ipv4.ip_forward net.ipv4.tcp_congestion_control net.ipv4.conf.all.rp_filter
# 线路、ASN 与 IP 信息
mtr -rwzc 10 1.1.1.1 / nexttrace 1.1.1.1 / whois 1.1.1.1 / curl ipinfo.io
# DNS
dig +trace example.com / dig @1.1.1.1 example.com A +short
# HTTP / TLS
curl -v / openssl s_client -connect example.com:443 -servername example.com
# VPN / 压测 / Containerlab
wg show / iperf3 -s / iperf3 -c <ip>
containerlab deploy -t topo.clab.yml / containerlab destroy -t topo.clab.yml
```

**Wireshark 常用显示过滤**

```
arp                         icmp
tcp.flags.syn==1            tcp.flags.reset==1
tcp.analysis.retransmission tcp.analysis.zero_window
dns                         http / http2 / quic
tls.handshake.type==1       ip.addr==10.0.0.1
isakmp / esp                udp.port==51820（WireGuard）
```

---

## 附录 B：目录约定

```
internet/
├── ROADMAP.md          # 本文件：学习路线与进度
├── notes/              # 每个阶段的学习笔记（用自己的话讲清楚）
├── labs/               # 实验：脚本、拓扑文件、配置
│   ├── 01-link-network/
│   ├── 02-tcp-udp/
│   ├── 03-nat-firewall/
│   ├── 04-dns/
│   ├── 05-http-https-rpc/
│   ├── 06-isp-ip-vps/
│   ├── 07-vpn-overlay/
│   └── 08-multicloud-service/
└── pcaps/              # 有代表性的抓包文件（体积大的不提交）
```

每个实验目录建议包含：
- `README.md`：实验目标、拓扑图、步骤、预期现象、实际观察、结论
- `setup.sh` / `teardown.sh` 或 `*.clab.yml`：可一键复现

---

## 附录 C：参考资料

**书籍**
- 《网络是怎样连接的》：从浏览器到光纤，与生活结合最紧密
- 《图解 TCP/IP》
- 《计算机网络：自顶向下方法》（配套 Wireshark 实验在官网可下载）
- 《TCP/IP 详解 卷一：协议》

**在线**
- 小林 coding「图解网络」
- Containerlab 官方文档：containerlab.dev
- Lima 官方文档：lima-vm.io
- WireGuard 官方文档：wireguard.com
- strongSwan 文档：docs.strongswan.org
- FRRouting 文档：docs.frrouting.org
- Cloudflare Learning Center（DNS、CDN、TLS 等科普）

---

## 附录 D：通用网络排障 Checklist

遇到「访问不通」或「访问很慢 / 偶发卡住」时，按以下顺序自底向上定位：

### 场景 1：完全不通（Timeout / Refused / Reset）

1. **看目标与解析**：`dig` / `nslookup` 确认域名解析出的 IP（IPv4/IPv6）是否正确，是否命中陈旧缓存或错误 Split-horizon。
2. **看本机路由与策略路由**：`ip route get <目标IP>` + `ip rule show`，确认包从哪张网卡、哪个源 IP 发出（多网卡/VPN 场景最常见）。
3. **看对端端口是否监听**：目标机执行 `ss -lntp`（或 `-lnup`），确认监听地址是 `0.0.0.0` / 隧道 IP 还是只绑了 `127.0.0.1`（`connection refused` 常见原因）。
4. **查双层防火墙与转发开关**：
   - 云控制台**安全组 / 网络 ACL** 是否放行对应协议与端口
   - 机内 `nft list ruleset` / `iptables -L -n -v` / `iptables -t nat -L -n -v`
   - 转发/中转节点检查 `sysctl net.ipv4.ip_forward`（必须为 1）和 `rp_filter`（多出口/非对称路由时设为 0 或 2）
   - `conntrack -L` 确认 NAT 与状态跟踪条目是否符合预期
5. **两端同时抓包定界（终极武器）**：在源端、中转端、目标端同时 `tcpdump -i any -nn host <IP> and port <PORT>`：
   - 源发出但目标没收到 → 路由 / 中间防火墙 / 安全组 / NAT 问题
   - 目标收到并发出回包但源没收到 → **回程路由 / 非对称路由 / 缺少 SNAT / `rp_filter` 丢包**
   - 收到 `RST` → 端口未监听、非对称路由、防火墙 `REJECT` 或连接被对端强制关闭

### 场景 2：能通但很慢 / 偶发卡住（如 ping 通但 HTTPS 卡死）

1. **优先怀疑 MTU / MSS 黑洞**（VPN / 隧道 / PPPoE 场景高频）：用 `ping -M do -s 1472 <IP>` 逐步降包大小探测路径 MTU；在转发/隧道侧检查 MSS Clamping。
2. **查公网链路与丢包**：双向跑 `mtr -rwzc 30 <IP>` / `nexttrace`，区分是去程绕路、回程绕路还是某一跳拥塞丢包。
3. **拆解应用层耗时**：`curl -w` 拆分 DNS / TCP 建连 / TLS / TTFB / Body 传输，定位瓶颈在网络层还是服务端处理。
4. **看 TCP 状态与拥塞窗口**：`ss -ti` 查看 `rtt`、`cwnd`、`retrans`、拥塞控制算法（cubic vs bbr）和接收窗口（是否零窗口）。
5. **查连接复用与架构参数**：高 RTT（如跨云/海外）场景下，是否未开 Keep-Alive / HTTP2 连接复用、连接池过小、或超时重试触发雪崩。
