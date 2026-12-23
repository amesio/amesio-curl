#!/bin/bash
# Write a staff member's time off under the app's own reference
# See: https://amesio.com/business/docs/api/operation/client.v1.staff.upsertStaffTimeOff
#
# Takes a workspace API key: export AMESIO_API_KEY first. An app sends
# its OAuth access token as a bearer token instead.
# Replace each {placeholder} in the URL.

curl -X PUT \
  "https://api.amesio.com/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}" \
  -H "X-API-Key: ${AMESIO_API_KEY}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Content-Type: application/json" \
  -d '{}'
