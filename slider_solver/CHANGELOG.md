# Changelog

Notable changes in each release of the XPENG slider solver app. The version
numbers match the app version in `config.yaml` and the image tags published to
GHCR.

## 0.1.4 (2026-12-30)

- Home Assistant now shows this changelog on the app page and with app updates.
  The file was missing before, which is why no changelog appeared. No functional
  change.

## 0.1.3 (2026-12-30)

- Install from the published multi-arch GHCR image instead of building the
  Dockerfile on the Home Assistant host; a Home Assistant backup no longer
  carries the ~870 MiB Playwright/Chromium image (issue #63 in xpengtoolkit).

## 0.1.2 (2026-10-10)

- First release: solves the XPENG login slider captcha (NetEase Yidun) headlessly
  with Chromium; `POST /solve` and `GET /healthz` on port 8080, an ingress panel,
  and debug artifacts under `/data/debug`.
- Published as a multi-arch GHCR image (amd64/arm64) on 2026-10-26, also for
  the standalone Docker route.
