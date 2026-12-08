# DiscPlayer-TV Premium — Samsung Edition

Independent port of [DiscPlayer-TV Premium](https://github.com/Cruyfford/DiscPlayer-TV-Premium). Android repository remains unchanged.

Development preview. Target: Tizen TV from 2.3 onward, subject to actual hardware and signing tests. Legacy Samsung 2010–2014 and some 2015 devices need a different SDK and runtime; not yet implemented.

The initial Tizen implementation uses the official removable-storage filesystem API and AVPlay for mounted media, with ES5 JavaScript for older web engines. USB optical drives require raw USB/SCSI access not exposed by these APIs; DVD menus, disc ripping, protected discs and ISO playback are not supported by this port. A mounted optical data disc can be browsed only if the TV exposes it as storage.

## Build
Install Tizen Studio, TV Extension and Samsung Certificate Extension. Import the `tizen` directory as a TV web project, create a Samsung certificate profile including the TV DUID, enable Developer Mode and connect the TV in Device Manager. Build Signed Package and install the resulting WGT. Older TV SDK availability and signature compatibility vary. No signed WGT or physical TV test yet.

## References
- https://developer.samsung.com/smarttv/develop/guides/data-handling/handling-usb-storages.html
- https://developer.samsung.com/smarttv/develop/guides/multimedia/media-playback/using-avplay.html
- https://developer.samsung.com/smarttv/legacy/samsung-legacy-platform-faq.html
