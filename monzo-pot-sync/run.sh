#!/bin/sh
set -e

# /data is the app's persistent storage in Home Assistant.

# Generate a per-install Flask secret key on first start, instead of the
# hard-coded fallback in the upstream app.
if [ ! -s /data/secret_key ]; then
    umask 077
    python3 -c "import secrets; print(secrets.token_hex(32))" > /data/secret_key
fi
SECRET_KEY="$(cat /data/secret_key)"
export SECRET_KEY

export DATABASE_URI="sqlite:////data/app.db"

# The address the app is reached at; used to build the Monzo and TrueLayer
# OAuth redirect URLs. Set it in the app's Configuration tab.
POT_SYNC_LOCAL_URL="$(python3 -c "import json; print(json.load(open('/data/options.json')).get('local_url') or 'http://localhost:1337')")"
export POT_SYNC_LOCAL_URL

echo "Starting Monzo Credit Card Pot Sync; redirect base URL: ${POT_SYNC_LOCAL_URL}"
# Listen on IPv6 as well as IPv4 where the container has IPv6, so the app is
# reachable by hostname (homeassistant.local resolves to an IPv6 address).
# "[::]" accepts IPv4 connections too.
if python3 -c "import socket; s = socket.socket(socket.AF_INET6); s.bind(('::', 0))" 2>/dev/null; then
    BIND="[::]:1337"
else
    BIND="0.0.0.0:1337"
fi

exec gunicorn --bind "${BIND}" wsgi:app
