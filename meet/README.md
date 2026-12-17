# bind-meet 视频会议

# 使用

```
  git clone https://github.com/bindoffice/bind-docker.git
  cd bind-docker/meet
  cp env.example .env

  # change variables in .env

  make
```

打开首页 [http://127.0.0.1:8888](http://127.0.0.1:8888)

`starling` 镜像未上传时，Compose 会从相邻的 `../../starling` 源码目录构建；
也可以先运行 `make starling-build`，或在镜像发布后执行
`docker compose pull starling`。

# 证书

Web 入口由 Starling 提供。只要 `.env` 中的 `DOMAIN` 已正确解析并开放 80/443，
Starling 会自动申请、续期并热加载 HTTPS 证书，保存在 `starling/auto_https/`。
HTTP-01 申请使用 `.env` 中的 `ACME_EMAIL`；不再需要 `make openssl`、`make cert`
或 `make cron`。

# LDAP 认证

在 `.env` 中配置以下变量（对应 `meetserver/config.yaml`）：

- `MEET_AUTH_TYPE` — 认证类型，如 `ldap`
- `MEET_LDAP_ENABLED` — 是否启用 LDAP
- `MEET_LDAP_ADDR` — LDAP 地址，如 `ldap://127.0.0.1:389`
- `MEET_LDAP_BASE_DN` — Base DN，如 `dc=example,dc=com`
