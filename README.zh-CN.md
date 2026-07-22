# Claude Code + OriginStartAI 网关接入模板

这是一个完全脱敏的公开模板，用来帮助开发者在约 3 分钟内把 Claude Code 指向自定义 API 网关。

发布到 GitHub 前请确认所有真实密钥、真实服务器地址、内部供应商地址都已经替换为占位符。

## 快速开始

```powershell
Copy-Item .env.example .env
```

编辑 `.env`：

```env
ANTHROPIC_BASE_URL=https://your-gateway.com
ANTHROPIC_AUTH_TOKEN=sk-example-xxx
```

验证连接：

```powershell
.\scripts\verify-claude-gateway.ps1
```

## 公开仓库规则

- 不提交 `.env`。
- 不出现真实 API key。
- 不出现真实服务器 IP。
- 不出现 PocketChina、客户数据、采购物流线索或外展内容。

