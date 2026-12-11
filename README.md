# scalasoft-cloud/homebrew-tap

```bash
brew install scalasoft-cloud/tap/grilling-me-softly
```

| Formula | |
| --- | --- |
| [grilling-me-softly](https://github.com/scalasoft-cloud/grilling-me-softly) | Share a Claude Code grilling session with colleagues, live |

## Releasing a new version

1. Tag the release in the project repo: `git tag -a vX.Y.Z -m vX.Y.Z && git push origin vX.Y.Z`.
2. Hash the tarball:
   `curl -sL https://github.com/scalasoft-cloud/grilling-me-softly/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256`
3. Update `url` and `sha256` in `Formula/grilling-me-softly.rb`, then
   `brew audit --strict scalasoft-cloud/tap/grilling-me-softly` and push.
