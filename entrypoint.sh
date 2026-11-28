#!/bin/sh
set -e

mkdir -p /root/.teldrive

cat <<EOF > /root/.teldrive/config.toml
[http]
address = "0.0.0.0:8080"

[database]
url = "${DATABASE_URL}"

[tg]
app-id = ${TG_APP_ID}
app-hash = "${TG_APP_HASH}"

[security]
signing-key = "${SECURITY_SIGNING_KEY}"
data-key = "${TELDRIVE_SECURITY_DATA_KEY}"
EOF

exec teldrive run -c /root/.teldrive/config.toml
