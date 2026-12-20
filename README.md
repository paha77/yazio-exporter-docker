# YAZIO exporter in Docker

Run [1zun4/yazio-exporter](https://github.com/1zun4/yazio-exporter) using only Docker with Docker Compose. Rust and all build dependencies run inside Docker. This is a command-line tool; there is no web server.

## Setup

1. Copy `.env.example` to `.env` and enter your YAZIO email and password. Keep the file private; it is ignored by Git and excluded from the build context.
2. Build the image:

   ```sh
   docker compose build --pull --no-cache
   ```

3. Export your full account history as CSV:

   ```sh
   docker compose run --rm yazio-exporter
   ```

Exports persist in `./export` on the host. The container exits after each run. Image builds download and compile the latest upstream `main` and can take several minutes. Container runs use the installed binary without downloading or compiling source.

## Options

Show all upstream CLI options (credentials are unnecessary for help):

```sh
docker compose run --rm yazio-exporter --help
```

Export a date range in CSV and JSON:

```sh
docker compose run --rm yazio-exporter --from 2026-01-01 --to 2026-12-31 --format csv,json
```

Export only weight:

```sh
docker compose run --rm yazio-exporter --include weight --format json
```

The working directory is `/export`, so exports still go to the mounted folder when arguments replace the default Compose command. To separate runs, use `--out /export/my-run`. Reusing an output directory can overwrite existing export files.

On Linux, optionally add `--user "$(id -u):$(id -g)"` immediately after `run --rm` to write files as your host user. Create `export` first and ensure it is writable by that user.

## Updating upstream

No upstream version is pinned. Rebuild to install the latest upstream `main` using its current Cargo lockfile:

```sh
docker compose build --pull --no-cache
```

`--pull` refreshes the base images; `--no-cache` ensures a fresh upstream build. Subsequent runs use the rebuilt image. No host Git installation or GitHub credentials are needed to build. Network access is required for the build and for YAZIO exports. The upstream tool uses an undocumented YAZIO API.
