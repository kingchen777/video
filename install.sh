#!/usr/bin/env bash
# FB 商品视频广告工具包：一键安装（macOS / Linux）
# 用法：bash install.sh
# 可选：先设置 CLIPFORGE_LLM_API_KEY 等环境变量，ClipForge MCP 会带上它们。
set -u

ok()   { printf '\033[32m✓ %s\033[0m\n' "$*"; }
warn() { printf '\033[33m! %s\033[0m\n' "$*"; }
step() { printf '\n\033[1m== %s ==\033[0m\n' "$*"; }

step "1/6 检查环境"
need_fail=0
for c in node npx python3 claude; do
  if command -v "$c" >/dev/null 2>&1; then ok "$c 已安装"; else warn "缺少 $c"; need_fail=1; fi
done
command -v ffmpeg >/dev/null 2>&1 && ok "ffmpeg 已安装" || warn "缺少 ffmpeg（下一步 ffmpeg-skill setup 会尝试安装）"
command -v docker >/dev/null 2>&1 && ok "docker 已安装" || warn "缺少 docker（ClipForge 本体需要它或桌面版）"
if [ "$need_fail" = 1 ]; then
  warn "请先装好 Node.js 18+（https://nodejs.org）、Python 3 和 Claude Code（npm i -g @anthropic-ai/claude-code），再重新运行。"
  exit 1
fi

step "2/6 ffmpeg-skill（本地剪辑，免费）"
npx -y ffmpeg-skill@latest setup && ok "ffmpeg-skill 已装到 ~/.claude/skills" || warn "ffmpeg-skill 安装失败"

step "3/6 edge-tts（免费配音 + 字幕）"
if command -v uv >/dev/null 2>&1; then uv tool install edge-tts; else python3 -m pip install --user -U edge-tts; fi \
  && ok "edge-tts 已安装" || warn "edge-tts 安装失败"

step "4/6 vargHQ/skills（UGC 广告、商品图转视频、字幕样式）"
npx -y skills add vargHQ/skills -a claude-code -g -y && ok "varg skills 已安装" || warn "varg skills 安装失败"

step "5/6 ClipForge MCP（商品图 → 带货视频）"
# 注意：README 里写的 npx -y clipforge-mcp 在 npm 上并不存在，这里用作者 GitHub Release 的固定版本包。
CF_PKG="https://github.com/xixihhhh/clipforge/releases/download/v0.12.0/clipforge-mcp-0.2.0.tgz"
claude mcp remove clipforge -s user >/dev/null 2>&1
claude mcp add clipforge -s user \
  -e CLIPFORGE_BASE_URL="${CLIPFORGE_BASE_URL:-http://localhost:3000}" \
  -e CLIPFORGE_LLM_BASE_URL="${CLIPFORGE_LLM_BASE_URL:-https://api.atlascloud.ai/v1}" \
  -e CLIPFORGE_LLM_API_KEY="${CLIPFORGE_LLM_API_KEY:-}" \
  -e CLIPFORGE_LLM_MODEL="${CLIPFORGE_LLM_MODEL:-deepseek-ai/deepseek-v4-pro}" \
  -- npx -y --package "$CF_PKG" clipforge-mcp && ok "ClipForge MCP 已登记" || warn "ClipForge MCP 登记失败"
warn "ClipForge 本体要先跑起来：docker run -d -p 3000:3000 -v clipforge-data:/data ghcr.io/xixihhhh/clipforge"

step "6/6 广告 MCP（远程，首次使用时在浏览器登录）"
claude mcp remove fb-ads-library -s user >/dev/null 2>&1
claude mcp add --transport http fb-ads-library -s user https://mcp.useproxy.dev/mcp \
  && ok "Facebook 广告资料库 MCP 已登记（只读，查竞品广告）" || warn "广告资料库 MCP 登记失败"
claude mcp remove meta-ads -s user >/dev/null 2>&1
claude mcp add --transport http meta-ads -s user https://meta-ads.mcp.pipeboard.co/ \
  && ok "Meta Ads MCP 已登记（能改动真实广告账户）" || warn "Meta Ads MCP 登记失败"

step "完成"
claude mcp list
echo
echo "下一步：在 Claude Code 里输入 /mcp，分别登录 fb-ads-library 和 meta-ads。"
