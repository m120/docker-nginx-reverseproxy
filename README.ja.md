# 🔀 Nginx Reverse Proxy

[![CI](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ci.yml/badge.svg)](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ci.yml)
[![ASH](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ash.yml/badge.svg)](https://github.com/m120/docker-nginx-reverseproxy/actions/workflows/ash.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[English](README.md) | **日本語**

すべてのリクエストを1つのURLへ転送する、小さなNginxリバースプロキシです。Prometheusによるメトリクス収集も含まれています。

## 🚀 クイックスタート

```bash
git clone https://github.com/m120/docker-nginx-reverseproxy.git
cd docker-nginx-reverseproxy
export PROXY_URL="http://checkip.amazonaws.com"
docker compose up -d --build
curl http://127.0.0.1:8080/
```

停止するとき:

```bash
docker compose down
```

> [!IMPORTANT]
> Docker Hubの`m120/docker-nginx-reverseproxy`は、2019年12月から更新されていません。このリポジトリからイメージをビルドしてください。

## ⚙️ 設定

`.env`に書くか、シェルで`export`します。両方ある場合はシェルの値が優先されます。

| 変数 | `.env`の値 | 説明 |
| --- | --- | --- |
| `PROXY_URL` | `https://en.wikipedia.org/` | 転送先のURL |
| `TIMEZONE` | `Asia/Tokyo` | ログのタイムゾーン |
| `ALLOW_IPADDR` | `127.0.0.1` | ポートを公開するホスト側のIPアドレス |

> [!WARNING]
> `ALLOW_IPADDR=0.0.0.0`にすると、NginxのステータスページとPrometheusを含む3つのポートがすべて公開されます。いずれも認証はありません。

> [!NOTE]
> リクエストボディの上限は10MBです。変更するには、[`nginx/nginx.conf`](nginx/nginx.conf)の`client_max_body_size`を編集してください。

## 🔌 ポート

| ポート | 用途 |
| --- | --- |
| `8080` | リバースプロキシ |
| `8123` | Nginxのステータス |
| `9090` | Prometheus |

## 🐳 Composeを使わずに動かす

```bash
docker build -t nginx_reverseproxy ./nginx
docker run --rm -p 127.0.0.1:8080:8080 -e TIMEZONE=Asia/Tokyo -e PROXY_URL=http://example.com nginx_reverseproxy
```

## 🔒 CIとセキュリティ

- **CI**: イメージのビルド、プロキシとメトリクスの動作確認、Trivyによるイメージのスキャン
- **[ASH](https://github.com/awslabs/automated-security-helper)**: 秘密情報の混入や設定ミスの検出
- **Dependabot**: GitHub Actionsとコンテナイメージの更新を毎週確認
- **[`actions.lock`](.github/workflows/actions.lock)**: ワークフローで使うアクションを特定のコミットに固定

> [!TIP]
> ワークフローの`uses:`を変更したら、ロックファイルを再生成してください。
>
> ```bash
> gh extension install github/gh-actions-lock
> gh actions-lock
> ```

## 📝 TODO

- [ ] SSL対応

## 📄 ライセンス

[MIT](LICENSE)
