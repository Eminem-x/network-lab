# network-lab

> 从五层模型原理到抓包实验、NAT 转发、ISP / 住宅与机房 IP、VPS、VPN 与多云跨云服务的计算机网络动手实验室。

详细学习计划、书目对照、实验清单、自测题与通用排障 Checklist 见 **[ROADMAP.md](./ROADMAP.md)**。

---

## 目标

- **原理与抓包**：按五层模型自底向上动手复现，用 `tcpdump` / Wireshark 逐字段验证协议行为。
- **研发排障**：打通日常研发中的接口耗时拆解、TCP / QUIC、TLS、HTTP/2 & HTTP/3 与 RPC 排查。
- **公网与流量转发**：吃透 SNAT / DNAT / 双向 NAT / 策略路由，理解 ISP 线路、住宅 IP 与机房 IP 体系，玩转 VPS 中转与内网穿透。
- **VPN 与跨云服务**：实验并落地 WireGuard / IPsec / Overlay 组网，搭建具备私有 DNS、健康检查与故障切换的跨云服务。

---

## 学习进度

**总体进度**：`[░░░░░░░░░░]` **0 / 9 阶段**（核心实验 `0 / 45`）

> 状态说明：`⬜ 未开始` · `🚧 进行中` · `✅ 已完成`（细项打卡见 [ROADMAP.md](./ROADMAP.md)）

| 阶段 | 主题 | 状态 | 核心实验 | 笔记 | 实验目录 |
|---|---|---|---|---|---|
| 0 | [环境与工具](./ROADMAP.md#阶段-0环境与工具) | ⬜ 未开始 | 0 / 1 | — | — |
| 1 | [五层模型与网络设备](./ROADMAP.md#阶段-1五层模型与网络设备物理层--链路层--网络层) | ⬜ 未开始 | 0 / 5 | — | `labs/01-link-network/` |
| 2 | [TCP / UDP / QUIC](./ROADMAP.md#阶段-2传输层-tcp--udp-完整生命周期) | ⬜ 未开始 | 0 / 4 | — | `labs/02-tcp-udp/` |
| 3 | [NAT（SNAT/DNAT）与流量转发](./ROADMAP.md#阶段-3natsnat--dnat防火墙与流量转发) | ⬜ 未开始 | 0 / 6 | — | `labs/03-nat-firewall/` |
| 4 | [DNS 与自建 DNS](./ROADMAP.md#阶段-4dns-与自建-dns) | ⬜ 未开始 | 0 / 4 | — | `labs/04-dns/` |
| 5 | [HTTP / HTTPS / RPC](./ROADMAP.md#阶段-5应用层-http--https--rpc) | ⬜ 未开始 | 0 / 5 | — | `labs/05-http-https-rpc/` |
| 6 | [ISP、住宅/机房 IP 与 VPS 实战](./ROADMAP.md#阶段-6ispip-体系住宅--机房与-vps-实战) | ⬜ 未开始 | 0 / 6 | — | `labs/06-isp-ip-vps/` |
| 7 | [VPN 与 Overlay 组网](./ROADMAP.md#阶段-7vpn-与-overlay-组网实验环境--vps-与家宽联动) | ⬜ 未开始 | 0 / 5 | — | `labs/07-vpn-overlay/` |
| 8 | [企业组网、多云与跨云服务](./ROADMAP.md#阶段-8企业组网多云互联与跨云服务搭建) | ⬜ 未开始 | 0 / 9 | — | `labs/08-multicloud-service/` |

---

## 实验环境

- **本地实验**：Mac + **Lima**（Ubuntu 虚拟机）+ Linux `netns` / `veth` / `bridge` / `tc netem` + Docker + **Containerlab**
- **抓包与调试**：`tcpdump`、`tshark`、**Wireshark**（打通虚拟机实时抓包）、**Charles**、`mtr`、`nexttrace`、`iperf3`
- **真实公网与跨云**：低配 KVM VPS + 域名 + 家庭宽带（IPv4/IPv6）+ 多云环境

---

## 目录结构

```text
network-lab/
├── README.md                 # 仓库首页与进度看板
├── ROADMAP.md                # 完整学习路线、实验清单、命令速查与排障 Checklist
├── notes/                    # 每个阶段的费曼学习笔记
│   └── _template.md          # 笔记模板
├── labs/                     # 按阶段组织的可复现实验
│   ├── _template/            # 新实验模板（README.md + setup.sh + teardown.sh）
│   ├── 01-link-network/
│   ├── 02-tcp-udp/
│   ├── 03-nat-firewall/
│   ├── 04-dns/
│   ├── 05-http-https-rpc/
│   ├── 06-isp-ip-vps/
│   ├── 07-vpn-overlay/
│   └── 08-multicloud-service/
└── pcaps/                    # 精选小体积抓包样本（默认忽略，必要时 git add -f）
```

---

## 新建与运行实验

```bash
# 1. 复制实验模板
mkdir -p labs/01-link-network
cp -r labs/_template labs/01-link-network/1.1-two-hosts-veth

# 2. 在 Lima Ubuntu 虚拟机内运行与清理
cd labs/01-link-network/1.1-two-hosts-veth
sudo ./setup.sh
# ... 执行验证与抓包 ...
sudo ./teardown.sh
```

Containerlab 类实验（阶段 7～8）使用 `topo.clab.yml`：

```bash
sudo containerlab deploy -t topo.clab.yml
sudo containerlab destroy -t topo.clab.yml
```
