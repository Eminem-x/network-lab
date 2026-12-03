#!/usr/bin/env bash
set -euo pipefail

# 实验环境初始化脚本（需在 Linux / Lima 虚拟机内以 root 运行）
# 先清理可能残留的同名资源，保证重复执行安全
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"${SCRIPT_DIR}/teardown.sh" >/dev/null 2>&1 || true

echo "[+] Creating network topology..."

# === 在此处编写 netns / veth / bridge / ip / route / nftables 配置 ===
# ip netns add h1
# ip netns add h2
# ip link add veth-h1 type veth peer name veth-h2
# ip link set veth-h1 netns h1
# ip link set veth-h2 netns h2
# ip -n h1 addr add 10.0.0.1/24 dev veth-h1
# ip -n h2 addr add 10.0.0.2/24 dev veth-h2
# ip -n h1 link set lo up && ip -n h1 link set veth-h1 up
# ip -n h2 link set lo up && ip -n h2 link set veth-h2 up

echo "[+] Setup complete."
echo "    Try: sudo ip netns exec h1 ping -c 3 10.0.0.2"
