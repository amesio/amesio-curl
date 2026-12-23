# Amesio cURL snippets

Ready-to-use cURL commands for the Amesio API, one per operation under
`snippets/v1/`.

📖 **[Documentation](https://amesio.com/business/docs/sdks/curl)**

## Usage

Every request goes to `https://api.amesio.com`. Export your credential, replace
each `{placeholder}` in the URL, and run the snippet:

```bash
export AMESIO_API_KEY="<your-api-key>"

curl "https://api.amesio.com/v1/workspaces/<workspace-id>/bookings?limit=25" \
  -H "X-API-Key: $AMESIO_API_KEY"
```

## Authentication

| Credential | Header | For |
| --- | --- | --- |
| Workspace API key | `X-API-Key: <key>` | Your own workspace, from a server or a script |
| App access token (OAuth) | `Authorization: Bearer <token>` | Workspaces and people who installed your app |

An API key cannot book, move or cancel a booking, charge, or add a client,
and does not reach a person's own calendar: the snippets for those operations
send an app's access token, read from `AMESIO_ACCESS_TOKEN`.

## Errors and pagination

A non-2xx answer carries `{ "kind": "error", "code": … }`; add `--fail-with-body`
to make curl exit non-zero on one. List operations answer `{ items, nextCursor }`:
pass `nextCursor` back as `cursor` until it is `null`.

For every operation, its parameters and its answers, see the
[documentation](https://amesio.com/business/docs/sdks/curl).

## Telemetry

Every snippet sends an `X-User-Agent` header naming these snippets and their version, for example `amesio-curl/1.0.0`. Nothing else about the machine it runs on is collected: never host names, internal IP addresses, directory paths, environment variables, installed package lists, the language or runtime version, the operating system or the user.

Amesio uses this header only for maintaining API compatibility, debugging, and planning SDK deprecations. It keeps only aggregate counts per software name and version, never stored with your account, API key or IP address. See the [Privacy Policy](https://amesio.com/legal/privacy).

To turn it off, delete the `-H "X-User-Agent: …"` line from the snippet.

## License

[Apache 2.0](https://github.com/amesio/amesio-curl/blob/main/LICENSE)
