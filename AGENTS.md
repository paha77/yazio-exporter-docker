# Project instructions

- Keep this project a minimal Docker Compose wrapper around `1zun4/yazio-exporter`.
- Docker with Compose must be the only host dependency.
- Fetch the latest upstream `main` when building the image; do not pin an upstream version. Build with upstream's current lockfile using `--locked`. Container runs must use the installed binary without downloading or compiling source.
- Never commit credentials, `.env`, or exported personal data.
- Keep CLI arguments pass-through and exports persisted under `./export`.
- Verify changes with `docker compose config --quiet`, an image build, and `docker compose run --rm yazio-exporter --help` where Docker is available. Do not authenticate to YAZIO as part of routine verification.
