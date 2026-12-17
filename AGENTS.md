# AGENTS.md

These instructions apply to automated coding and content agents working in this repository.

## Project Purpose

Maximo API/interface catalog workspace containing REST, OSLC, MAS 9 Postman assets, API discovery outputs, and integration documentation.

## Project Structure

- `postman-mas9-oslc/`, `postman-mas9-rest/`, `postman-oslc/`, `postman-rest/`: Postman collections and environments.
- `api-discovery/`: discovered Maximo API assets.
- `maximo-api-catalog.json`: consolidated API catalog.
- `logs/`: generated runtime/debug logs.

## Build, Test, And Validation Commands

- `tools/bootstrap.sh` (all collections and the catalog are valid JSON; Newman check; offline)
- `git status --short`
- `rg "term" postman-mas9-oslc postman-mas9-rest postman-oslc postman-rest api-discovery`

## Style And Conventions

- Treat environments, tokens, endpoints, and credentials as sensitive.
- Keep Postman collection JSON valid and minimally changed.
- Preserve OSLC vs REST separation unless the task explicitly consolidates them.

## Agent Working Rules

- Read existing local guidance first: `AGENTS.md`, `CLAUDE.md`, `README.md`, `PLANNING.md`, and task files when present.
- Prefer existing project patterns, naming, folder structure, scripts, and deployment conventions over new abstractions.
- Check `git status --short` before edits. Do not revert or overwrite unrelated user changes.
- Keep secrets out of commits and outputs. Treat `.env`, `.env.local`, credentials, customer data, and Postman environments as sensitive.
- Keep generated artifacts out of source unless the project already tracks that artifact type.
- Use `rg`/`rg --files` for searches, and inspect representative files before broad edits.
- For documentation, keep client-specific material inside the matching client/project folder and keep generic reusable material client-agnostic.

## Validation Expectations

- Validate JSON after collection edits.
- Run collection tests only against approved environments.
- Document interface contract changes in README or nearby docs.
