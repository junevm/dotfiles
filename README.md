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
