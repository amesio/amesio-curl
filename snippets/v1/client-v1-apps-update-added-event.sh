#!/bin/bash
# Change an event the app added
# See: https://amesio.com/business/docs/api/operation/client.v1.apps.updateAddedEvent
#
# Takes an app's OAuth access token: export AMESIO_ACCESS_TOKEN first.
# Replace each {placeholder} in the URL.

curl -X PATCH \
  "https://api.amesio.com/v1/apps/added-events/{externalRef}" \
  -H "Authorization: Bearer ${AMESIO_ACCESS_TOKEN}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Content-Type: application/json" \
  -d '{}'
