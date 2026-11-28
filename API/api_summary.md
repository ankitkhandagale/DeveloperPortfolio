# API Summary

## What is REST API?

REST API is a way for applications to
communicate with each other over the internet.
It uses HTTP methods to exchange data.

## HTTP Status Codes

- 200: Request successful.
- 404: Requested resource not found.

## jq Filter

Command:

cat API/github_profile.json | jq
'{name:.name, repos:.public_repos,
followers:.followers, joined:.created_at}'

- name: Extracts profile name.
- repos: Extracts public repositories.
- followers: Extracts follower count.
- joined: Extracts account creation date.
