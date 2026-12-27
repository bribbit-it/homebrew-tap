# Bribbit for Homebrew

[Bribbit](https://bribbit.com) sends files straight from one computer to another. This tap installs its command line and agent on macOS and Linux.

```
brew install bribbit-it/tap/bribbit
bribbit up
```

- On Linux, Homebrew itself needs a C compiler: on Debian and Ubuntu `sudo apt-get install build-essential`
- On a server, sign in with `bribbit up --server`: it stays signed in
- Run it as a service of your user: `bribbit daemon install`
- After `brew upgrade`: `bribbit daemon restart`
- Before `brew uninstall`: `bribbit daemon uninstall`

On a Mac you can also use the [app](https://bribbit.com/download). [Documentation](https://bribbit.com/docs)

## Check a release

Homebrew checks the SHA-256 of each archive against the formula. `./check-formula.sh` checks the formula against the release's own list of checksums and that list's signature. The keys that may sign a release are in [`allowed_signers`](allowed_signers).
