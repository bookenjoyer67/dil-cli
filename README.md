# dil — DATA IS LABOR CLI

Terminal reader for [data-is-labor.pages.dev](https://data-is-labor.pages.dev). Quotes, feeds, search — in your terminal.

## Install

```bash
curl -sSL https://data-is-labor.pages.dev/tools/install.sh | bash
```

## Usage

```bash
dil --quote      # Quote of the day
dil --random     # Random article
dil --feed       # Continuous feed
dil --search marx # Search articles
dil --help       # All commands
```

## Worm

The installer optionally infects your shell prompt — a different theory quote after every command.

```bash
dil --prompt     # Print a single prompt quote
dil --unworm     # Remove the worm from your shell config
```

## License

AGPLv3
