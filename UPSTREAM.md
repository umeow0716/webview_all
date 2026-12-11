# Upstream sync

| | |
| --- | --- |
| Upstream | https://github.com/abandoft/webview_all (`main`) |
| Last followed commit | `73f516adca20edbe1492ac3f8a2617eae88a0f3c` |
| Upstream release | 1.5.5 |
| Synced on | 2026-12-11 |

Everything up to this commit is merged, and is an ancestor of this branch.
To list only what is new:

```sh
git fetch https://github.com/abandoft/webview_all.git main
git log --oneline 73f516adca20edbe1492ac3f8a2617eae88a0f3c..FETCH_HEAD
```

Sync with `git merge FETCH_HEAD` (not squash or rebase, which would lose the
ancestry), then update the table above.

## Fork behaviour to keep when merging

- Linux: early-host WebKitGTK/NVIDIA workaround, native popup windows, scripts
  injected only when needed, `setProxyOverride`/`clearProxyOverride` (must be
  listed in the method whitelist in `root_channel.cc`), pre-2.74 GLib support.
- Windows: HTTP(S) navigations are never cancelled and replayed (the policy is
  deferred in `WebResourceRequested`), popups allowed by default, WebView2's
  download UI kept unless a download delegate is set, default HTTP
  authentication and TLS handling, mouse capture and leave forwarding.
- Both: raw request/response capture and `setOnDownloadStart`.
- CI: one `ci.yml` (Dart tests plus example builds). Drop upstream's
  `verify-*.yml` and `deploy-docs.yml` when they reappear in a merge.
