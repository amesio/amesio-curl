#!/bin/bash
# Withdraw time off the app wrote
# See: https://amesio.com/business/docs/api/operation/client.v1.staff.removeStaffTimeOff
#
# Takes a workspace API key: export AMESIO_API_KEY first. An app sends
# its OAuth access token as a bearer token instead.
# Replace each {placeholder} in the URL.

curl -X DELETE \
  "https://api.amesio.com/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}" \
  -H "X-API-Key: ${AMESIO_API_KEY}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Accept: application/json"
