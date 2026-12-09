# DiscPlayer-TV Premium — Samsung Edition v0.3.0
Independent Tizen port of [DiscPlayer-TV Premium](https://github.com/Cruyfford/DiscPlayer-TV-Premium). Original Android repository unchanged.

## Development preview
- Removable storage browser, AVPlay, HTTP(S) playback, remote navigation, history/resume.
- Premium movie preview with TMDB posters, overview and rating; enter your v3 API key in Settings.
- OpenSubtitles.com search/download for Arabic and English (requires API key, network/API quota and CORS/TLS support). Downloaded SRT text is rendered by the app; local same-name SRT uses AVPlay. Subtitle size setting.
- No keys committed or injected into public builds. Settings are stored locally on the TV; app storage is not a secure secret vault.

## Build signed WGT on Windows
Install Tizen Studio, TV Extension and Samsung Certificate Extension. Create a Samsung TV certificate profile with the target TV DUID. From PowerShell:
```powershell
.\scripts\build-wgt.ps1 -Profile "YourSamsungProfile"
```
Output: dist/DiscPlayer-TV-Premium.wgt. Enable Developer Mode and use Device Manager to install. The GitHub Actions workflow checks JS/XML and uploads a SOURCE ZIP, not a signed WGT.

## Compatibility
Target Tizen 2.3+ (2015 onward), no physical TV validation yet. Older Samsung Legacy/Orsay needs separate SDK and media APIs; not implemented. USB means mounted filesystem, not raw SCSI optical drives. DVD navigation, protected discs, ripping, ISO playback and Blu-ray are not implemented. Supported codecs depend on TV. Old TLS/browser limitations may affect online services.

## References
- https://developer.samsung.com/smarttv/develop/guides/data-handling/handling-usb-storages.html
- https://developer.samsung.com/smarttv/develop/guides/multimedia/media-playback/using-avplay.html
- https://developer.samsung.com/smarttv/develop/getting-started/using-sdk/command-line-interface.html
- https://developer.themoviedb.org/docs/getting-started
- https://www.opensubtitles.com/

## Android visual port
The 1536×864 layout is adapted from Android MainActivity and PlayerActivity: original app launcher artwork, header chips, centered no-drive state, poster at left, title/metadata/action buttons, backdrop gradients and recently watched row, with separate USB browser and center playback controls. USB media replaces the unsupported raw DVD workflow. Visual parity is approximate (TV fonts, native dialogs and decoder differ). No physical TV test yet.
