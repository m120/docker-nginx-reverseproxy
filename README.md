# 🔀 Nginx Reverse Proxy

[![CI](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ci.yml/badge.svg)](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ci.yml)
[![ASH](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ash.yml/badge.svg)](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ash.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

**English** | [日本語](README.ja.md)

A small Nginx reverse proxy that forwards every request to a single URL, with Prometheus metrics included.

## 🚀 Quick start

```bash
git clone https://github.com/m120/docker-nginx-reverseproxy.git
cd docker-nginx-reverseproxy
export PROXY_URL="http://checkip.amazonaws.com"
docker compose up -d --build
curl http://127.0.0.1:8080/
```

To stop it:

```bash
docker compose down
```

> [!IMPORTANT]
> The `m120/docker-nginx-reverseproxy` image on Docker Hub was last updated in December 2019. Build the image from this repository instead.

## ⚙️ Configuration

Set these in `.env`, or export them in your shell. Shell variables take precedence.

| Variable | Value in `.env` | Description |
| --- | --- | --- |
| `PROXY_URL` | `https://en.wikipedia.org/` | URL to forward requests to |
| `TIMEZONE` | `Asia/Tokyo` | Time zone used in the logs |
| `ALLOW_IPADDR` | `127.0.0.1` | Host IP address the ports bind to |

> [!WARNING]
> `ALLOW_IPADDR=0.0.0.0` exposes all three ports, including the Nginx status page and Prometheus. None of them require authentication.

> [!NOTE]
> Request bodies are limited to 10 MB. To change this, edit `client_max_body_size` in [`nginx/nginx.conf`](nginx/nginx.conf).

## 🔌 Ports

| Port | Purpose |
| --- | --- |
| `8080` | Reverse proxy |
| `8123` | Nginx status |
| `9090` | Prometheus |

## 🐳 Run without Compose

```bash
docker build -t nginx_reverseproxy ./nginx
docker run --rm -p 127.0.0.1:8080:8080 -e TIMEZONE=Asia/Tokyo -e PROXY_URL=http://example.com nginx_reverseproxy
```

## 🔒 CI and security

- **CI** builds the image, tests the proxy and metrics, and scans the image with Trivy.
- **[ASH](https://github.com/awslabs/automated-security-helper)** scans the repository for secrets and misconfigurations.
- **Dependabot** checks GitHub Actions and container images every week.
- **[`actions.lock`](.github/workflows/actions.lock)** pins the actions used in the workflows to exact commits.

> [!TIP]
> After changing a `uses:` line in a workflow, regenerate the lockfile:
>
> ```bash
> gh extension install github/gh-actions-lock
> gh actions-lock
> ```

## 📝 To do

- [ ] SSL

## 📄 License

[MIT](LICENSE)
