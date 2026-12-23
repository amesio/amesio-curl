#!/bin/bash
# Cancel a booking of the workspace
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.cancelWorkspaceBooking
#
# Takes an app's OAuth access token: export AMESIO_ACCESS_TOKEN first.
# Replace each {placeholder} in the URL.

curl -X POST \
  "https://api.amesio.com/v1/workspaces/{workspaceId}/bookings/{bookingId}/cancel" \
  -H "Authorization: Bearer ${AMESIO_ACCESS_TOKEN}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Accept: application/json"
