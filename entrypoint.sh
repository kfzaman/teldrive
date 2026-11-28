#!/bin/sh
set -e

mkdir -p /root/.teldrive

cat <<EOF > /root/.teldrive/config.toml
[server]
port = 8080

[db]
data-source = "${DATABASE_URL}"

[tg]
app-id = ${TG_APP_ID}
app-hash = "${TG_APP_HASH}"

[jwt]
secret = "${JWT_SECRET}"
EOF

exec teldrive run -c /root/.teldrive/config.toml
