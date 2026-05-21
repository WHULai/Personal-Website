# Personal Website

This directory is the GitHub-ready website project. The static main site lives in `site/`, the Astro blog source lives in `blog/`, and local private deployment configuration such as the server target belongs in the untracked `.env.local`.

## Project Structure

- `site/`: Static main-site pages, Gallery, styles, images, and HTML5 UP files.
- `blog/`: Astro blog source. Blog build output is generated in `blog/dist/`.
- `deploy.sh`: Builds the blog, assembles `site/Blogs/`, and syncs the site to the server.
- `.env.example`: Commit-safe deployment configuration template.
- `.env.local`: Local deployment configuration. This file is ignored by `.gitignore` and must not be committed.

## Local Requirements

The deployment script targets a Unix-like shell environment and requires:

- Node.js
- `pnpm`
- Bash
- `rsync`
- OpenSSH client, including `ssh`

macOS usually includes Bash, `rsync`, and `ssh`. After installing Node.js, you can enable `pnpm` with Corepack:

```bash
corepack enable
```

The server must expose a writable static-site directory and allow the deployment account to log in over SSH. If `DEPLOY_CHOWN` is not empty, that account also needs permission to run the corresponding `sudo chown`.

## Initial Setup

After cloning the repository on a new machine, install the blog dependencies first:

```bash
cd blog
pnpm install --frozen-lockfile
cd ..
```

Create the local deployment configuration:

```bash
cp .env.example .env.local
```

Then edit `.env.local`:

```bash
DEPLOY_HOST="user@example.com"
DEPLOY_PATH="/var/www/example-site"
DEPLOY_CHOWN="www-data:www-data"
```

Variables:

| Variable | Purpose |
| --- | --- |
| `DEPLOY_HOST` | SSH target, usually in `user@host` form. Keep the real server address only in `.env.local`. |
| `DEPLOY_PATH` | Remote static-site directory. |
| `DEPLOY_CHOWN` | Optional remote ownership update after deployment, for example `www-data:www-data`. Leave it empty to skip this step. |

Each machine used for deployment needs its own SSH access. The script uses the system SSH configuration, so private-key paths, ports, jump hosts, and related settings can live in `~/.ssh/config`.

## Local Development

The main site is static. Edit files under `site/` directly.

Run the blog development server:

```bash
cd blog
pnpm dev
```

Build the blog for production:

```bash
cd blog
pnpm build
```

`site/Blogs/` is not committed as source. During deployment, `deploy.sh` copies the latest `blog/dist/` output into that directory.

## Deployment

Run this from the project root:

```bash
./deploy.sh
```

The script performs these steps:

1. Build `blog/` with `pnpm`.
2. Refresh `site/Blogs/` from the blog build output.
3. Sync `site/` to `DEPLOY_HOST:DEPLOY_PATH` with `rsync --delete`.
4. Run a remote `chown` over SSH when `DEPLOY_CHOWN` is not empty.

`rsync --delete` removes files from the remote target directory when they no longer exist in local `site/`. Before deploying, confirm that `DEPLOY_PATH` points to the website directory rather than a broader shared directory.

## Files Not To Commit

- `.env.local` and other local environment files.
- `blog/node_modules/`.
- `blog/dist/`, `blog/.astro/`, and cache directories.
- `site/Blogs/`, which is generated from the blog build before deployment.

`site/` and `blog/` keep the license files provided by their upstream templates. Add a repository-level license notice before publishing if needed.
