# Homebrew tap

Install the [projects](https://github.com/gertyhiler/projects) picker on macOS:

```sh
brew tap gertyhiler/tap
brew trust --formula gertyhiler/tap/projects
brew install gertyhiler/tap/projects
p --version
```

The trust command applies to Homebrew versions that require explicit formula trust.

Update with:

```sh
brew update
brew upgrade gertyhiler/tap/projects
```

Each formula update points to a versioned GitHub Release asset and records its
SHA256. To publish an update, create the release in `gertyhiler/projects`,
download its `projects-<version>.tar.gz` asset, and update the URL and SHA256
in `Formula/projects.rb`. Verify with `brew upgrade gertyhiler/tap/projects`
and `brew test gertyhiler/tap/projects`.
