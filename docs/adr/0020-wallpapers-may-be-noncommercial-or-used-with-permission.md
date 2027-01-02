# Wallpapers may be NonCommercial or used with permission

Extends [ADR 0007](0007-wallpapers-are-found-images-chosen-by-taste.md) and [ADR 0017](0017-wallpapers-include-paintings.md).

Two kinds of wallpaper are added to the ones those records allow:

- **Illustrated rooms**, anime style included: a cozy room by day or by lamplight, with the same calm, warm color as the photos.
- **Restricted wallpapers**: images under CC BY-NC or CC BY-NC-SA, and images whose artist gave written permission. Little art of this kind has an open license, and Inglenook is free and credits every image, so it can meet these terms.

Credit and a link are a condition of a license, not a replacement for one. An image with neither a license nor the artist's permission stays out, whatever site it is on. A download site's "free" is not enough when its terms forbid passing the file on (Magnific, Pixabay) or allow personal use only. NoDerivatives licenses stay out too: thumbnails, web copies and crops may not be allowed.

## Consequences

- A restricted wallpaper is never in a screenshot or shown on the preview site, so those stay free for anyone to reuse. `check.ps1` fails a port that names one in `values.json`.
- Its section in `wallpapers/README.md` has a **Reuse** row that says what a reader may not do, because someone who uses Inglenook commercially has to take it out.
- Permission covers what the repo does with the image: anyone may download and share it, unchanged or resized, as part of Inglenook and its copies, for free. "You can use it" from an artist is not enough to go on: ask for that.
- The permission is recorded in `wallpapers/permissions/<name>.md`: who gave it, when, where, the request, and the answer in their words. No email addresses.
- An artist can license only what is theirs. Fan art of someone else's characters or series also needs the owner's permission, so it stays out.

## Amended 2027-01-02

The owner does not ask artists for permission. A written permission still counts when the artist has already published it and it covers what is listed above. An image that would need asking stays out. The record then links to where the permission was published, and has no request. No wallpaper used permission when this was written.
