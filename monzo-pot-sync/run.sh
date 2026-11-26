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
exec gunicorn --bind 0.0.0.0:1337 wsgi:app
