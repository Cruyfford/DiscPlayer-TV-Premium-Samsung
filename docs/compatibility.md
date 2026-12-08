# Hardware validation matrix

| Platform | Target | Status |
|---|---|---|
| Tizen 2.3 (2015) through current Tizen TVs | WGT source | Not tested |
| Samsung Legacy / Orsay (2010–2014 and selected 2015) | Separate SDK/widget | Not implemented |

Tests per model: install signed WGT, remote navigation, USB insertion/removal, nested folders, supported codecs, seeking, resume, external SRT, HDMI/USB optical drive recognition. USB optical drive is NOT equivalent to a mounted flash drive. No raw SCSI transport is provided in this port. No DVD navigation, ISO, disc copy, or online metadata/subtitle search yet. Verify TV format support against its model specifications.

Legacy SDK documentation: https://developer.samsung.com/smarttv/legacy/overview.html
