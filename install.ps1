# FB 商品视频广告工具包：一键安装（Windows PowerShell）
# 用法：powershell -ExecutionPolicy Bypass -File install.ps1
function Ok($m){ Write-Host "OK  $m" -ForegroundColor Green }
function Warn($m){ Write-Host "!   $m" -ForegroundColor Yellow }

Write-Host "`n== 1/6 检查环境 =="
$miss = $false
foreach($c in "node","npx","claude"){ if(Get-Command $c -ErrorAction SilentlyContinue){ Ok "$c 已安装" } else { Warn "缺少 $c"; $miss = $true } }
$py = if(Get-Command python -ErrorAction SilentlyContinue){"python"} elseif(Get-Command py -ErrorAction SilentlyContinue){"py"} else {$null}
if($py){ Ok "Python 已安装 ($py)" } else { Warn "缺少 Python"; $miss = $true }
if(-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)){ Warn "缺少 ffmpeg（下一步会尝试安装）" }
if($miss){ Warn "请先装好 Node.js 18+、Python 3 和 Claude Code，再重新运行。"; exit 1 }

Write-Host "`n== 2/6 ffmpeg-skill =="
npx -y ffmpeg-skill@latest setup

Write-Host "`n== 3/6 edge-tts =="
& $py -m pip install --user -U edge-tts

Write-Host "`n== 4/6 vargHQ/skills =="
npx -y skills add vargHQ/skills -a claude-code -g -y

Write-Host "`n== 5/6 ClipForge MCP =="
$cf = "https://github.com/xixihhhh/clipforge/releases/download/v0.12.0/clipforge-mcp-0.2.0.tgz"
$base = if($env:CLIPFORGE_BASE_URL){$env:CLIPFORGE_BASE_URL}else{"http://localhost:3000"}
$llmBase = if($env:CLIPFORGE_LLM_BASE_URL){$env:CLIPFORGE_LLM_BASE_URL}else{"https://api.atlascloud.ai/v1"}
$llmModel = if($env:CLIPFORGE_LLM_MODEL){$env:CLIPFORGE_LLM_MODEL}else{"deepseek-ai/deepseek-v4-pro"}
claude mcp remove clipforge -s user 2>$null
claude mcp add clipforge -s user -e "CLIPFORGE_BASE_URL=$base" -e "CLIPFORGE_LLM_BASE_URL=$llmBase" -e "CLIPFORGE_LLM_API_KEY=$env:CLIPFORGE_LLM_API_KEY" -e "CLIPFORGE_LLM_MODEL=$llmModel" -- npx -y --package $cf clipforge-mcp
Warn "ClipForge 本体要先跑起来：docker run -d -p 3000:3000 -v clipforge-data:/data ghcr.io/xixihhhh/clipforge"

Write-Host "`n== 6/6 广告 MCP =="
claude mcp remove fb-ads-library -s user 2>$null
claude mcp add --transport http fb-ads-library -s user https://mcp.useproxy.dev/mcp
claude mcp remove meta-ads -s user 2>$null
claude mcp add --transport http meta-ads -s user https://meta-ads.mcp.pipeboard.co/

Write-Host "`n== 完成 =="
claude mcp list
Write-Host "下一步：在 Claude Code 里输入 /mcp，分别登录 fb-ads-library 和 meta-ads。"
