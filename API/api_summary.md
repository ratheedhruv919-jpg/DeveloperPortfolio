# API Interaction Summary

## What Is a REST API?

A REST API allows client applications to communicate with a server over HTTP using standard methods like `GET`, `POST`, `PUT`, and `DELETE`. Endpoints identify resources via URLs and typically return structured data in JSON format.

## HTTP Status Codes Observed

- **200 (OK):** The request succeeded and the server returned the requested data.
- **404 (Not Found):** The requested resource or URL could not be found on the server.

## `jq` Filter Breakdown

```jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
- `{ ... }` constructs a new JSON object from each input object.
- `name:.name` maps the output key `name` to `.name`.
- `repos:.public_repos` maps `repos` to `.public_repos`.
- `followers:.followers` maps `followers` to `.followers`.
- `joined:.created_at` maps `joined` to `.created_at`.
