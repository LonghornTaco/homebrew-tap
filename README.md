# LonghornTaco's Homebrew tap

Apps and tools by LonghornTaco, for macOS.

```
brew tap longhorntaco/tap
brew install --cask neely
```

Or in one step: `brew install --cask longhorntaco/tap/neely`.

## What is here

| Name | Kind | What it is |
| --- | --- | --- |
| [neely](https://github.com/LonghornTaco/neely) | App (Apple Silicon) | Dashboard for running several AI coding agent sessions side by side |

Apps that update themselves (neely does) are not changed by `brew upgrade`; they install their
own updates. `brew uninstall --zap <name>` also removes the app's settings and caches.
