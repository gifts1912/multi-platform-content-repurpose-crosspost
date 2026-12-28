# Content Repurpose & Cross-Post · CrossPost

Content repurpose & cross-post: turn one draft into Xiaohongshu (RedNote), WeChat, Zhihu, Toutiao and Douyin script versions; numbers, names and quotes are checked, title length and hashtags fit each platform. Local, no auto-posting.

## MCP configuration

```json
{
  "mcpServers": {
    "crosspost": {
      "command": "npx",
      "args": ["-y", "multi-platform-content-repurpose-crosspost-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and never logs into social accounts or auto-posts.
