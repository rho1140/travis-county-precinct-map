# Travis County Precinct Map

A containerized version of the existing Leaflet / MapTiler precinct map.
The map logic, precinct styling, tooltips, popups, CSV lookup, and source
geographic data are retained from the supplied project.

## Requirements

- Docker Desktop (Mac)
- A MapTiler browser API key

## Configure

1. Copy `.env.example` to `.env`.
2. Set `MAPTILER_KEY` in `.env` to your MapTiler key.

   ```sh
   cp .env.example .env
   ```

3. Do not commit `.env`. It is excluded by `.gitignore` and `.dockerignore`.

**API key note:** The key is injected when the container starts and is not
baked into the Docker image or source files. Because Leaflet requests tiles
directly from MapTiler in the browser, the key remains visible in browser
network requests. Restrict the key to your development hostname and use a
dedicated key for this project.

## Run locally

```sh
docker compose up -d --build
```

Open <http://localhost:8080>.

Check the Nginx health endpoint:

```sh
curl http://localhost:8080/healthz
```

## Stop

```sh
docker compose down
```

## Rebuild after changing application files

```sh
docker compose up -d --build
```

## Caching

This is configured for development. Nginx sends `no-store` cache headers for
the application so updated HTML, JavaScript, and CSV files are fetched
without manually incrementing `?v=` query parameters. MapTiler tile requests
go directly to MapTiler and are not routed through this Nginx configuration.

For a future production deployment, we can introduce a separate Nginx
profile with long-lived caching for fingerprinted static assets.

## Files

- `index.html` — existing Leaflet map page, with runtime MapTiler config
- `travis_county.js` — precinct GeoJSON assigned to `traviscountydata`
- `travis_data.csv` — precinct chair and super-precinct data
- `docker/` — runtime config template and container entrypoint
- `nginx/` — web server configuration

The original `.git` directory is intentionally not included in this package.
If you already have a local Git repository, extract/copy these project files
into that working tree to preserve its history.
