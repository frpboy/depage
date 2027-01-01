# Security

depage reads lockfiles locally and never modifies them. Registry checks only run with `--registry`, go to registry.npmjs.org, crates.io and pypi.org over certificate-validating TLS, cap response size, and never print response bodies. Blood is early pre-alpha; do not use depage as a production dependency or a vulnerability scanner. It reports staleness, not CVEs.
