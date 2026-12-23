#!/bin/bash
# Invite a user to an event
# See: https://amesio.com/business/docs/api/operation/client.v1.events.createEventInvite
#
# Takes an app's OAuth access token: export AMESIO_ACCESS_TOKEN first.
# Replace each {placeholder} in the URL.

curl -X POST \
  "https://api.amesio.com/v1/events/{eventId}/invites" \
  -H "Authorization: Bearer ${AMESIO_ACCESS_TOKEN}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Content-Type: application/json" \
  -d '{}'
