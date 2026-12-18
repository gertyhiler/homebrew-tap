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

## Workspace Harness

Install [Workspace Harness](https://github.com/gertyhiler/workspace-harness) on macOS or Linux (ARM64 or x86-64).

```sh
brew tap gertyhiler/tap
brew trust --formula gertyhiler/tap/wh
brew install gertyhiler/tap/wh
wh --version
```

The formula installs the CLI and an example workspace. It leaves hooks, schedules and existing workspace maps unchanged. If you already have a manual installation, check `type -a wh` and any absolute paths in your hooks.

Update with `brew update` followed by `brew upgrade gertyhiler/tap/wh`.

## Project Harness

Install [Project Harness](https://github.com/gertyhiler/project-harness) on macOS or Linux (ARM64 or x86-64).

```sh
brew tap gertyhiler/tap
brew trust --formula gertyhiler/tap/ph
brew install gertyhiler/tap/ph
ph --version
ph start
```

Run `ph inspect .` from a project directory for a read-only audit. The CLI includes
the offline handbook. Installation leaves project files and agent settings unchanged.

Update with `brew update` followed by `brew upgrade gertyhiler/tap/ph`.

## Link Router

Install the [Link Router](https://github.com/gertyhiler/link-router) menu bar app:

```sh
brew tap gertyhiler/tap
brew trust --cask gertyhiler/tap/link-router
brew install --cask gertyhiler/tap/link-router
```

The cask selects the Apple Silicon or Intel ZIP and verifies its SHA-256 checksum.
The release uses ad hoc signing. macOS Gatekeeper may require approval for the
first launch in System Settings → Privacy & Security.

Update with `brew update` followed by
`brew upgrade --cask gertyhiler/tap/link-router`.

## Release updates

For Workspace Harness, update the version and all four SHA-256 values in
`Formula/wh.rb` from the release checksums. Run `brew test gertyhiler/tap/wh`.

Each projects formula update points to a versioned GitHub Release asset and records its
SHA256. To publish an update, create the release in `gertyhiler/projects`,
download its `projects-<version>.tar.gz` asset, and update the URL and SHA256
in `Formula/projects.rb`. Verify with `brew upgrade gertyhiler/tap/projects`
and `brew test gertyhiler/tap/projects`.
