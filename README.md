# Dotfiles

Desktop setup managed with [mise](https://mise.jdx.dev/).

## Quick start

Prerequisites: `curl`, `sudo`, internet access.

Install for CachyOS (`main`):

```bash
sh -c "$(curl -fsSL https://github.com/junevm/dotfiles/raw/refs/heads/main/bootstrap.sh)"
```

## Daily use

```bash
cd ~/.dotfiles && mise run backup
```

## Notes

- Restore is idempotent and resumable.
- Reboot after restore for full effect.

## Troubleshooting

### `mise dot add` fails with `refusing to overwrite existing files`

Apps that save settings atomically (e.g., `surge`) can replace a symlink with a regular file, causing `mise dot add` / `mise dot apply` on `[dotfile_groups.home]` to refuse overwriting it.

- **Keep live changes and re-link:**

  ```bash
  cp ~/.config/app/file ~/.dotfiles/home/.config/app/file
  mise dot apply --force
  ```

- **Discard live changes and restore the repo copy:**

  ```bash
  mise dot apply --force
  ```

- **Add a new path without applying other files first:**

  ```bash
  mise dot add --no-apply ~/.config/some-app
  ```

### Reverting `mise dot add <path>`

Because `[dotfile_groups.home]` (`symlink-each`) is managed as a single `~` group, `mise dot unapply <subpath>` cannot target individual items inside `home/`. To unmanage a path while keeping the live file(s):

- **Single file:**

  ```bash
  mv ~/.dotfiles/home/<rel-path> ~/<rel-path>
  mise dot apply
  ```

- **Directory:**

  ```bash
  cp -a --remove-destination ~/.dotfiles/home/<rel-path>/. ~/<rel-path>/
  rm -rf ~/.dotfiles/home/<rel-path>
  mise dot apply
  ```
