---
name: wallpaper
description: Find, check, and add a wallpaper (an optional found image) from Wikimedia Commons, marked with the variant it suits. Use when asked to "find a wallpaper", "find a night wallpaper", "find the other half of a pair", or "check this image".
argument-hint: [search words]
---

# Wallpaper

Wallpapers are optional found images that go with the theme (ADR 0007). The theme looks complete without them, and every surface is solid, so a wallpaper never affects readability and is chosen by taste. `build/wallpaper.ps1` applies the hard rules and grades the rest; this skill is the order to run it in.

## The rules

Gates (the script refuses an image that fails one):

- **License** allows redistribution: CC0, public domain, CC BY, or CC BY-SA. Also CC BY-NC, CC BY-NC-SA, and a written permission the artist has already published, which make a wallpaper restricted (ADR 0020): never in a screenshot or on the preview site. A credit alone is not permission.
- **Format**: a landscape JPEG at least 1920 px wide.

Search limits (the owner's):

- **Free downloads only.** Skip anything with a price, paid packs included.
- **Already licensed.** Use an image only when its license already allows redistribution. Drop one that would need asking: never contact an artist, draft a message to one, or list it as a lead.
- **Meet the count.** When the user asks for a number, find that many for each variant, day and night, before showing a picker. If it can't be met, say so plainly with the number found, and keep the target.
- **Best of each scene.** Group near-duplicates (the same room or scene) and show only the best of each. A group counts as one.

Grades (they rank results and never refuse):

- **Lightness** suggests a variant: `day` at L* 60 or above, `night` at 40 or below, `both` in between.
- **Saturation** over 25 is `colorful`, **detail** over 1.5 is `busy`. Otherwise `calm`.

Taste: calm and cozy, not busy; warm, earthy color that sits well with the palette; suits the variant it is marked for. No faces, text, or logos.

What to look for:

- **Day**: sunlit cabin interiors, window light on plants, a forest seen through a window.
- **Night**: firelit or lamplit libraries and reading rooms, fireplaces.
- **Paintings** (ADR 0017): public domain landscape paintings, a cabin, chalet, cottage or mill in its landscape, and open country. Search for the museum's upload on Commons, such as `"<artist> <title>" Art Institute of Chicago`. Skip a strong yellow cast, a washed-out or hazy look, very dark and very light at once, mostly dark, and abstract work.
- **Illustrated rooms** (ADR 0020), anime style included: a cozy, lived-in room by day or by lamplight. Commons has few; look on the artist's own page. Skip fan art of someone else's series. Most are AI-generated: have a subagent look at each one zoomed in, in parts, and skip any with melted objects, impossible furniture or false lettering. To generate one instead, follow ADR 0021, with the owner's approval of the cost and of each picture.

Make day and night pairs where possible: the same kind of room, once in daylight and once by the fire.

## 1. Search

```
pwsh build/wallpaper.ps1 -Search "$ARGUMENTS"
pwsh build/wallpaper.ps1 -Search "$ARGUMENTS" -Variant night
```

Grades up to 50 Commons results from previews (about a minute), calmest first. `-Variant day|night|both` keeps images suggested for that variant, exact suggestions first, then those suggested for `both`. `-All` shows why candidates failed a gate. Try several words if nothing suits.

To find the other half of a pair, search for the same kind of subject with the other variant, for example `-Search "library fireplace" -Variant night` for a sunlit reading room.

## 2. Check the originals, two downloads at a time

```
pwsh build/wallpaper.ps1 -Check "File:<one>.jpg|File:<two>.jpg|File:<three>.jpg"
```

List the candidates in one `-Check`, separated by `|`. It downloads two originals, then prints the exact command for the rest: run that next, one run at a time, until none are left. Cached originals don't count toward the two. Previews can be off by a little. `-Check` grades each original, and those grades count. It prints each file's credit (author, date, source, license, with links), so do not query the Commons API or download the files yourself: the script has it all. It exits 1 if any file fails a gate.

Each original and its Commons details are cached outside the repo, so a later `-Add` of the same file downloads nothing.

The script paces its requests to Commons, even across parallel runs. If Commons says it is busy, the script prints when to retry and exits 3. Wait until then, and run the same command once. Any run before then exits 3 without asking Commons, and being refused again doubles the wait.

## 3. Read the Commons page yourself

Open the candidate's Commons page (the Source link `-Check` printed). The script reads the license field, but confirm:

- The license on the page matches, and there is no extra restriction (personality rights, trademarks, a "do not use" note).
- The author is the real author. For "Public domain", the reason it is public domain applies worldwide, not just in one country. For a painting, the painter died more than 70 years ago and the work is public domain in the United States; the museum's own record is the best proof.

If anything is unclear, stop and ask the user. Do not add it.

## 4. Show the user before adding

Check the count for each variant and drop near-duplicates first (the search limits above). List the candidates with their Commons links, grades, and suggested variant, and let the user pick the image and its mark. Taste is theirs, not the script's.

## 5. Add

```
pwsh build/wallpaper.ps1 -Add "File:<title>.jpg" -Name <short-name> -Variant <day|night|both>
pwsh build/wallpaper.ps1 -Add "File:<one>.jpg|File:<two>.jpg" -Name <one-name>,<two-name> -Variant day,night
```

The script replaces each image's hidden data with its credit. After correcting an author, source or license in `wallpapers/README.md`, run `pwsh build/wallpaper.ps1 -Scrub` so the files match.

Add every picked image in one run: titles separated by `|`, one name each, and one mark for all or one each, separated by commas. `-Variant` is required; the script shows the suggestion beside it. For each image it saves the original, its picture untouched, to `wallpapers/<short-name>.jpg` (from the cache `-Check` filled), writes the 640 px thumbnail, and prints a credit section with the mark.

A painting that is not on Commons comes from the museum's own download instead (ADR 0017). Give the image URL (or a downloaded copy) and the museum's page for it, which must say public domain:

```
pwsh build/wallpaper.ps1 -Add "<image url>|<image url>" -Source "<museum page>|<museum page>" -Name <one-name>,<two-name> -Variant both,night
```

For the Art Institute of Chicago, the image URL is `https://www.artic.edu/iiif/2/<image_id>/full/3000,/0/default.jpg`, the same 3000 px copy the museum's own download button gives; `image_id` is in `https://api.artic.edu/api/v1/artworks/<id>`. Fill in the section's Author, Date and Subject from the museum's page, and name the museum in Source: `[Art Institute of Chicago](<page>)`.

An image from its artist's page works the same way, with the license as that page states it: `-Source "<artist's page>" -License "CC BY-NC 4.0"`. For a permission the artist has already published, write `wallpapers/permissions/<short-name>.md` first and use `-License "Used with permission"`. "Add a wallpaper" in CONTRIBUTING.md says what goes in the record.

Paste it into `wallpapers/README.md`:

- Add each image as a single. Make a pair only when the user asks for one.
- A single image gets its own `###` section, at the end of its group: `## Photos`, `## Paintings`, `## Illustrated Rooms` or `## Lo-fi Rooms`.
- A pair is one `###` section, listed before its group's single images, with both thumbnails and a `####` subsection per image: one `day`, one `night`.

Rewrite **Subject** as one plain line. Keep the README to what a reader needs: image, mark, credit, license. No measurements or notes.

Then run `pwsh build/wallpaper-packs.ps1 -Overview`, which redraws the thumbnails at the top, and `pwsh build/check.ps1`. It confirms every wallpaper has a group, a thumbnail, a credit, and a mark, and every pair has one day and one night image.

## Report back

One or two lines: which image, its license and author, its mark, and the suggested variant if it differs.
