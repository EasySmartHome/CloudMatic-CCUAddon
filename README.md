# CloudMatic CCU add-on

Add-on that connects a HomeMatic CCU / OpenCCU to CloudMatic (remote access, push, voice). OpenCCU bundles it from its fork [OpenCCU/CloudMatic-CCUAddon](https://github.com/OpenCCU/CloudMatic-CCUAddon).

## GUI update

CCUs keep the add-on web UI (`www/`) up to date on their own: they send the MD5 of `index.cgi` to the CloudMatic update service and download `guiupdate.tar.gz` when it differs. The package contains only `guiupd/guiupgrade.sh` and `guiupd/www/`.

Build it locally (needs GNU tar):

```sh
scripts/build-guiupdate.sh
```

### Release, test, roll out

A new GUI update goes through these steps. Nothing reaches the CCUs until the last one.

1. **Version:** in a pull request, raise the version in the `<title>` of `www/index.cgi`. The format is `vYYYYDDMMNN`, e.g. `v2026031201` for 3 December 2026, first release that day. CI builds the package for every pull request.
2. **Release:** after the merge, tag `master` with exactly that version and push the tag:

   ```sh
   git tag -a v2026031201 -m "GUI update v2026031201" && git push origin v2026031201
   ```

   The workflow checks that the tag matches the `<title>`, builds the package and attaches `guiupdate.tar.gz`, its SHA-256 and the MD5 of `index.cgi` to the GitHub release. The release is not live yet.
3. **Test on one CCU:** install the release by hand over SSH (as root):

   ```sh
   cd /usr/local/etc/config/addons/mh && wget -q https://github.com/EasySmartHome/CloudMatic-CCUAddon/releases/download/v2026031201/guiupdate.tar.gz && tar -xzf guiupdate.tar.gz && sh guiupd/guiupgrade.sh && rm guiupdate.tar.gz
   ```

   If `wget` on the CCU cannot do HTTPS, download the file on a computer and copy it with `scp` into the same folder first. Reload the add-on page and check the version in the browser tab, then go through Status, Dienste, Funktionsprüfung, Updates and Support. To go back, install the previous release the same way.
4. **Roll out:** the CloudMatic team publishes the tested release to the update service with an internal script. CCUs pick it up on their next update check.

## License

BSD 3-Clause, see `LICENSE`. Bundled third-party binaries keep their own licenses, see `THIRD_PARTY_NOTICES.md`.
