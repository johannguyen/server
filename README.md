# server
Feature:

DB: PostgreSQL

Server:

CRUD post.

Auditable to add created date and last modified date.

Websocket server(For update and create).


CLient:

Show list posts

Add new post

Edit post

Delete post

Filter by message.

Sort by message, created date, last modified date

Websocket enable/disable.

## Require
PostgreSQL installed: https://www.postgresql.org/download/

## To run
Import maven project. Start spring boot app.

## Local Docker and CI

Run `docker compose up --build -d` from the project directory. Verify with `sh scripts/smoke-container.sh`; the API listens on <http://127.0.0.1:8080>. This starts an isolated PostgreSQL volume with development-only credentials; `docker compose down` stops both services while preserving the database. Keep the legacy Spring Boot stack on a trusted local machine.

Pull requests and default-branch pushes run Maven integration tests against PostgreSQL and smoke-test the container. **Package server image (manual)** exports the image after approval, without publishing it or changing any hosting. No remote deployment target is configured.
