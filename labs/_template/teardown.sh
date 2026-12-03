#!/usr/bin/env bash
set -euo pipefail

# 实验环境清理脚本（幂等：资源不存在也不报错）
echo "[-] Cleaning up network topology..."

# === 在此处删除本次实验创建的 netns / bridge / veth / 临时规则 ===
# ip netns del h1 2>/dev/null || true
# ip netns del h2 2>/dev/null || true
# ip link del br0 2>/dev/null || true

echo "[-] Teardown complete."
