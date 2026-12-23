#!/bin/bash
# List the time off the calling app wrote
# See: https://amesio.com/business/docs/api/operation/client.v1.staff.listStaffTimeOff
#
# Takes a workspace API key: export AMESIO_API_KEY first. An app sends
# its OAuth access token as a bearer token instead.
# Replace each {placeholder} in the URL.

curl -X GET \
  "https://api.amesio.com/v1/workspaces/{workspaceId}/staff/time-off" \
  -H "X-API-Key: ${AMESIO_API_KEY}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Accept: application/json"
