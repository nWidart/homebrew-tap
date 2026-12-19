# homebrew-tap
Homebrew formulas for nWidart's tools

## phpc

Install the [experimental phpc SDK](https://github.com/nWidart/phpc) on Apple Silicon macOS or Debian 12 amd64 or arm64.

```sh
brew install nwidart/tap/phpc
phpc doctor
```

The formula keeps PHP and its headers private to the SDK. Local builds require the [target C toolchain and system libraries](https://nwidart.github.io/phpc/guides/sdk/#choose-a-target).
