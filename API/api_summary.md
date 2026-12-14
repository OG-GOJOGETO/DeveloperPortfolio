# API Summary

## What is a REST API?
A REST API lets one program request or change data on a server over HTTP. Each resource has its own URL, and methods like GET and POST say what to do with it. The reply usually comes as JSON.

## HTTP Status Codes
- 200 OK: the request succeeded.
- 404 Not Found: the requested resource does not exist.

## jq Filter
`{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`
- `{ }` builds a new JSON object.
- `name:.name` takes the name field.
- `repos:.public_repos` renames public_repos to repos.
- `followers:.followers` takes the follower count.
- `joined:.created_at` renames the account creation date to joined.
