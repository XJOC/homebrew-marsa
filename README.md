# Homebrew tap for Marsa

[Marsa](https://github.com/XJOC/marsa) is a local development app for PHP and Node: runtimes, `.test` sites with HTTPS, and databases.

```sh
brew install xjoc/marsa/marsa
```

Homebrew downloads the release with `curl`, so macOS puts no quarantine mark on the programs, and Marsa runs without an Apple signature. `brew upgrade` installs new versions. After the install, Homebrew prints the next steps (`brew info marsa` shows them again).

Before `brew uninstall marsa`, run `marsa uninstall --all`. It removes what `marsa setup` changed on your Mac.

macOS only (Apple chip and Intel). On Linux and Windows, use the install scripts of the [release page](https://github.com/XJOC/marsa/releases/latest).

**0.4.0:** this version does not make the `php`, `node`, and `composer` shims when Homebrew installs it. The next release does.

## How the formula is made

`Formula/marsa.rb` is written by [`tools/release/formula.sh`](https://github.com/XJOC/marsa/blob/main/tools/release/formula.sh) in the Marsa repository, from the release's `SHA256SUMS` after its minisign signature is checked. Do not edit it by hand.
