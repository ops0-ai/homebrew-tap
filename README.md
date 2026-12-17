# Homebrew tap for Oxid

[Oxid](https://oxid.sh) is an open-source infrastructure-as-code engine built for AI agents. It runs your Terraform and OpenTofu configurations from one binary, with state kept as versioned rows in SQLite or PostgreSQL.

```bash
brew install ops0-ai/tap/oxid
```

Or tap once, then install by name:

```bash
brew tap ops0-ai/tap
brew install oxid
```

The formula installs the release binaries from [ops0-ai/oxid releases](https://github.com/ops0-ai/oxid/releases) checks each against its SHA-256, and is updated on every release.
