# Illustrated rooms may be generated for Inglenook

Extends [ADR 0007](0007-wallpapers-are-found-images-chosen-by-taste.md) and [ADR 0020](0020-wallpapers-may-be-noncommercial-or-used-with-permission.md), and changes one rule of ADR 0007: a wallpaper no longer has to be found.

An illustrated room may be a picture the owner had an image generator make for Inglenook. Most illustrated rooms with an open license turned out to be AI-generated already, and a close look at them found melted objects, furniture that could not stand, and lettering that was not writing. Fourteen were removed. Making our own lets us ask for a simple scene, fix what is wrong, and reject the rest.

Photos and paintings are still found, never generated.

Generated rooms come in two looks, each its own group and pack, because they clash in one slideshow: **Illustrated Rooms** are painterly, with visible brushwork, and **Lo-fi Rooms** have clean lines and flat color.

## What a generated room has to pass

- The owner sees it at full size and approves it.
- Someone looks at it zoomed in, in parts, before it is added. Every object is a real thing, whole, and rests on or is fixed to something. Every table, chair and bed has its legs. Window bars run from end to end. There is no lettering.
- Small flaws that only a hunt turns up are fine. One that a person would notice is not.
- A faulty small detail is removed rather than redrawn: it is an illustration, and a hinge that is not there cannot be wrong.
- No people, no characters or places from someone else's work, and no named artist's or studio's style in the prompt.

## Consequences

- Its section in `wallpapers/README.md` has an **AI** row that names the generator, **Author** is Inglenook, and **Source** links this record. The pack's `CREDITS.txt` carries the same.
- It is shared under CC0. Some countries give a generated picture no copyright, so there may be nothing to license, and CC0 says the same thing everywhere: anyone may use it.
- It is never in a screenshot or on the preview site. Those keep the pair ADR 0007 names.
- An edit by the generator redraws the whole picture, and shifts its colors a little each time. To fix one spot, blend only that spot into the version before it.
- The API key stays out of the repo and out of chats. In a sandbox it is a secret set from the host.
