#!/bin/bash
# Approve a workspace booking
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.approveBooking
#
# Takes an app's OAuth access token: export AMESIO_ACCESS_TOKEN first.
# Replace each {placeholder} in the URL.

curl -X POST \
  "https://api.amesio.com/v1/workspaces/{workspaceId}/bookings/{bookingId}/approve" \
  -H "Authorization: Bearer ${AMESIO_ACCESS_TOKEN}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Content-Type: application/json" \
  -d '{}'
