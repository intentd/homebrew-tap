# intentd's Homebrew tap

Homebrew formulas for [intentd](https://github.com/intentd)'s command-line tools.

| Formula | What it is |
| --- | --- |
| [`inrun`](https://github.com/intentd/inrun) | The runtime that separates reconciliation behaviour from the machinery that runs it |
| [`inrun-console`](https://github.com/intentd/inrun) | Inrun's console (optional) |
| [`jig`](https://github.com/intentd/jig) | Compose's simplicity, on the Kubernetes your app runs on |
| [`once`](https://github.com/intentd/once) | Run it once, however many replicas start |
| [`KOME`](https://github.com/intentd/kome) | Kubernetes Object Migration Engine: Alembic for Kubernetes objects |
| [`waas`](https://github.com/intentd/waas) | Software delivery for GitOps that actually **lives in Git** |

## Install

```bash
brew install intentd/tap/jig
brew install intentd/tap/once
brew install intentd/tap/kome
brew install intentd/tap/inrun
brew install intentd/tap/inrun-console
brew install intentd/tap/waas
```

## Upgrade

```bash
brew update && brew upgrade jig once inrun inrun-console
```

## How this tap is updated

Each tool's release workflow writes its formula in `Formula/`, with the checksums of that release. Don't edit them by hand: changes belong in the tool's own repository.

## License

Apache 2.0, as each tool is.
