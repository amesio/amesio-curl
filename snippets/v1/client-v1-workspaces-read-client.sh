#!/bin/bash
# Read a workspace client by ID
# See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceClient
#
# Takes a workspace API key: export AMESIO_API_KEY first. An app sends
# its OAuth access token as a bearer token instead.
# Replace each {placeholder} in the URL.

curl -X GET \
  "https://api.amesio.com/v1/workspaces/{workspaceId}/clients/{clientId}" \
  -H "X-API-Key: ${AMESIO_API_KEY}" \
  -H "X-User-Agent: amesio-curl/1.0.8" \
  -H "Accept: application/json"
