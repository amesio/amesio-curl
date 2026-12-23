#!/bin/bash
# Rotate the signing secret of a webhook subscription
# See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.rotateWebhookSecret
#
# Takes a workspace API key: export AMESIO_API_KEY first. An app sends
# its OAuth access token as a bearer token instead.
# Replace each {placeholder} in the URL.

curl -X POST \
  "https://api.amesio.com/v1/integrations/webhooks/{webhookId}/rotate-secret" \
  -H "X-API-Key: ${AMESIO_API_KEY}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Content-Type: application/json" \
  -d '{}'
