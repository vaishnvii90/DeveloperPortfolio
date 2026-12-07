
# API Summary

## What is a REST API?

A REST API lets one software application request or send information to another over the internet. It uses standard web methods to work with data, such as retrieving or creating information.

## HTTP Status Codes

- **200 OK:** The request was successful, and the server returned a response.
- **404 Not Found:** The server could not find the requested page or resource.

## jq Filter

I used this filter to select specific details from my GitHub profile:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```
