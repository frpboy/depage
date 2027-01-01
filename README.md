# depage

How old and stale are your dependencies, really?

depage reads `package-lock.json`, `Cargo.lock` and `requirements.txt`, counts pinned, ranged and unpinned entries, finds the same package locked at multiple versions, and can check npm, crates.io and PyPI in parallel for newer major versions.

Built in [Blood](https://blood-lang.org), the agent-first language from Kit Langton at Anomaly, the team behind OpenCode. Sister tools: [racecheck](https://github.com/frpboy/racecheck), [certwatch](https://github.com/frpboy/certwatch), [linkrot](https://github.com/frpboy/linkrot), [envdoctor](https://github.com/frpboy/envdoctor), [dupcheck](https://github.com/frpboy/dupcheck), [loglens](https://github.com/frpboy/loglens).

![depage card](docs/depage-card.png)

## Honest age note

Lockfiles carry no publish dates. depage does not guess an age offline: it reports age as unknown, and with `--registry` it reports stale as major-version lag against the registry latest. Registry replies are capped and only the latest version is read.

## Usage

```sh
depage package-lock.json
depage Cargo.lock requirements.txt
depage --registry --timeout 8000 package-lock.json
depage --strict --json requirements.txt
depage --csv Cargo.lock
```

Options: `--registry`, `--timeout MS` (100 to 30000, default 5000), `--max-checks N` (1 to 200, default 50), `--strict`, `--json`, `--csv`, `--help`, `--version`.

Exit codes: 0 clean, 1 duplicates or stale found (ranged or unpinned too with `--strict`), 2 usage or read error.

Example:

```text
depage: 6 entries, 5 unique, 4 pinned, 1 ranged, 1 unpinned, 1 duplicated, 0 stale
age: lockfiles carry no publish dates; age unknown offline, stale is major-version lag with --registry

ok      npm/lodash  4.17.21  pinned
ok      npm/lodash  3.10.1  pinned
```

## Why Blood

File reading declares `needs { std.sys.Fs }`, registry checks declare `needs { http.Client }` and run through structured parallel mapping with per-check timeouts. Tests replace both: MemFs for lockfiles, a stub HTTP client for registries, plus a seeded property test proving pinned plus ranged plus unpinned always equals the total. 10 tests, no network or disk where it matters.

## Install

Linux x86_64 release tarball with SHA256 from GitHub Releases, or build from source with Blood 0.0.28:

```sh
blood build depage.main -o ./depage
```

## Limits

Blood is early pre-alpha with no backward compatibility before 1.0. depage is a developer utility, not a production dependency. Parsers cover the common lockfile shapes (npm packages tree including nested and scoped names, Cargo `[[package]]` blocks, pip requirements with extras and markers); exotic entries may be skipped. Registry checks compare major versions only.

## Licence

Apache 2.0.
