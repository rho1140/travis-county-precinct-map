#!/bin/sh
set -eu

: "${MAPTILER_KEY:?MAPTILER_KEY must be set. Add it to your .env file.}"

# Generate browser configuration at container startup. The key is not baked
# into the image or committed to source control, but it is necessarily
# visible to browsers because MapTiler requests originate in the browser.
envsubst '${MAPTILER_KEY}' \
  < /opt/app-templates/config.js.template \
  > /usr/share/nginx/html/config.js

exec nginx -g 'daemon off;'
