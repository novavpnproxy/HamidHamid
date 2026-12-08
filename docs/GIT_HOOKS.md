# NovaVPN Git safety hooks

These hooks are optional local safeguards. They do not run on GitHub Actions unless explicitly installed in a runner, and they do not replace CI.

## Install

From the repository root:

```sh
sh scripts/install-git-hooks.sh
```

The installer copies the tracked hooks into this checkout's local Git hooks directory and marks them executable. It refuses to overwrite an existing hook that does not identify itself as a NovaVPN hook.

## Checks

- `pre-commit`: runs `git diff --cached --check`, blocks common signing/secret file types, and scans added staged lines for several recognizable private-key and token formats.
- `pre-push`: checks outgoing commits for whitespace errors and blocks commits that add common signing/secret file types.

## Important limits

- These checks are a safety net, not a complete secret scanner. Never commit keystores, passwords, API keys, tokens, or production configuration.
- Keep Android signing material in local files excluded from Git and store CI credentials in GitHub Actions Secrets.
- If a hook blocks a legitimate file, inspect it manually rather than disabling the checks blindly.
- Git hooks are local to each clone. Every device or checkout must install them separately.
- The hooks do not alter app source, build settings, signing configuration, workflows, or server configuration.
