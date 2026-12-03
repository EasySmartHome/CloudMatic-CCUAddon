# CloudMatic CCU add-on

Add-on that connects a HomeMatic CCU / OpenCCU to CloudMatic (remote access, push, voice). OpenCCU bundles it from its fork [OpenCCU/CloudMatic-CCUAddon](https://github.com/OpenCCU/CloudMatic-CCUAddon).

## GUI update

CCUs keep the add-on web UI (`www/`) up to date on their own: they send the MD5 of `index.cgi` to the CloudMatic update service and download `guiupdate.tar.gz` when it differs. The package contains only `guiupd/guiupgrade.sh` and `guiupd/www/`.

Build it locally (needs GNU tar):

```sh
scripts/build-guiupdate.sh
```

Release:

1. Raise the version in the `<title>` of `www/index.cgi` (e.g. `v2025120601`) in a pull request.
2. After the merge, tag `master` with that version and push the tag.
3. The workflow builds the package and attaches `guiupdate.tar.gz`, its SHA-256 and the MD5 of `index.cgi` to the GitHub release.

## License

BSD 3-Clause, see `LICENSE`. Bundled third-party binaries keep their own licenses, see `THIRD_PARTY_NOTICES.md`.
