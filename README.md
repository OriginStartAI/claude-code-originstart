# Claude Code + OriginStartAI Gateway Starter

<!-- originstart-community-credit:start -->
## Join the community · Claim $5 in GPT API credit

[<img src="assets/community-gpt-credit.png" alt="Join the OriginStart community and claim $5 in GPT API credit" width="320">](https://originstartai.com/community?utm_source=github&utm_medium=repo&utm_campaign=community_gpt_credit_20261205&utm_content=claude-code-originstart_readme)

**[Join Discord or Telegram and claim your code](https://originstartai.com/community?utm_source=github&utm_medium=repo&utm_campaign=community_gpt_credit_20261205&utm_content=claude-code-originstart_readme)** · [How claiming works](docs/community-gpt-api-credit.md)

Join one official community, request your personal code, then sign in to OriginStart and redeem it. One claim per OriginStart account across Discord and Telegram. The $5 API usage credit is valid for 30 days after redemption; it is not cash or a ChatGPT subscription.

This companion repository links to the canonical claude-code-originstartai-starter. Keep the existing setup instructions as the technical reference.
<!-- originstart-community-credit:end -->

Use a custom OpenAI-compatible or Anthropic-compatible gateway with Claude Code in about 3 minutes.

This repository is a public, sanitized starter. Replace every placeholder with values from your own dashboard before running it.

## Quickstart

1. Copy the example environment file.

```powershell
Copy-Item .env.example .env
```

2. Edit `.env`.

```env
ANTHROPIC_BASE_URL=https://your-gateway.com
ANTHROPIC_AUTH_TOKEN=sk-example-xxx
```

3. Verify the endpoint before opening Claude Code.

```powershell
.\scripts\verify-claude-gateway.ps1
```

4. Start Claude Code in the same terminal session.

```powershell
claude
```

## What This Solves

- Configure Claude Code with a custom API endpoint.
- Verify your gateway before a real coding session.
- Keep secrets out of GitHub by using `.env.example`.
- Troubleshoot common base URL and token mistakes.

## Common Errors

| Symptom | Likely cause | Fix |
|---|---|---|
| 401 or unauthorized | API token is missing or wrong | Recreate the key in your dashboard and update `.env`. |
| 404 on `/v1/messages` | Base URL includes the wrong path | Use the provider's documented root URL. |
| Timeout | Proxy, DNS, or gateway outage | Test with curl and check provider status. |
| Claude Code ignores env | Terminal was opened before env changed | Restart the terminal and reload `.env`. |

## Security Notes

- Never commit `.env`.
- Never paste a real API key into issues, screenshots, commits, or README files.
- Public examples must use `sk-example-xxx` and `https://your-gateway.com`.

## Links

- Docs: `https://your-gateway.com/docs`
- Pricing: `https://your-gateway.com/pricing`
- Support: `https://your-gateway.com/support`

## License

MIT
