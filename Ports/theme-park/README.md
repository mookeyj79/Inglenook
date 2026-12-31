# Inglenook for theme.park

**Tier:** 2 Partial\
**Variants:** Inglenook Day, Inglenook Night\
**Tested with:** theme.park at commit edfecad with File Browser 2.63.23 on Linux Mint 22.3, in Chromium 158\
**Contributed by:** [mookeyj79](https://github.com/mookeyj79)

| Day | Night |
|---|---|
| ![Inglenook Day](screenshots/day.png) | ![Inglenook Night](screenshots/night.png) |

[theme.park](https://theme-park.dev) restyles self-hosted web apps such as Sonarr, Radarr, Plex, Jellyfin, Pi-hole and File Browser. Each app gets a base stylesheet from theme.park, and a small theme file sets its colors. This port is that theme file, one for each variant. It works with every app theme.park supports.

## Contents

- [Before you start](#before-you-start)
- [Install](#install)
- [Set the font](#set-the-font)
- [Check that it worked](#check-that-it-worked)
- [Switch between Day and Night](#switch-between-day-and-night)
- [Uninstall](#uninstall)
- [Troubleshooting](#troubleshooting)
- [Known limits](#known-limits)
- [Sources](#sources)

## Before you start

- An app that theme.park supports. The list is on the [theme.park themes page](https://docs.theme-park.dev/themes/).
- For the browser method: the Stylus extension for [Chrome](https://chromewebstore.google.com/detail/stylus/clngdbkpkpeebahjckkjfobafhncgmne) or [Firefox](https://addons.mozilla.org/firefox/addon/styl-us/).
- For the server method: Docker, to run your own copy of theme.park.

## Install

There are two ways in. The browser method is quickest and themes the app in one browser. The server method themes the app for everyone who opens it.

### In your browser (Stylus)

The commands work in PowerShell and in a macOS or Linux terminal.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Open the app in your browser.
3. Click the Stylus icon, then **Write style for:** and the app's address.
4. On the first line, import the app's base stylesheet. Put the app's name where `<app>` is, as it appears in theme.park's addresses, such as `sonarr` or `filebrowser`:

   ```css
   @import "https://theme-park.dev/css/base/<app>/<app>-base.css";
   ```

5. Show the theme file, copy all of it, and paste it below that line. For Day:

   ```sh
   cat Ports/theme-park/dist/day/inglenook-day.css
   ```

   For Night:

   ```sh
   cat Ports/theme-park/dist/night/inglenook-night.css
   ```

6. Name the style, such as `Inglenook for Sonarr`, and click **Save**.

### On your server (self-hosted theme.park)

Run these on the server, in a Linux terminal. If your user may not run Docker, put `sudo` before each `docker` command.

1. Get the theme files:

   ```sh
   git clone https://github.com/mookeyj79/Inglenook.git
   cd Inglenook
   ```

2. Run theme.park's own image, as in its [Docker setup](https://docs.theme-park.dev/setup/#docker). It keeps its files in `~/theme-park`, owned by you:

   ```sh
   mkdir -p ~/theme-park
   docker run -d --name theme-park -e PUID=$(id -u) -e PGID=$(id -g) -p 8085:80 -v ~/theme-park:/config ghcr.io/themepark-dev/theme.park
   ```

   If you already run theme.park, skip this step and use your own folder and container name below.

3. Copy the Day and Night themes into theme.park's theme folder. The container makes that folder when it first starts, so wait a moment if it is not there yet:

   ```sh
   cp Ports/theme-park/dist/day/inglenook-day.css ~/theme-park/www/css/theme-options/
   cp Ports/theme-park/dist/night/inglenook-night.css ~/theme-park/www/css/theme-options/
   ```

4. Restart the container. It makes an `inglenook-day.css` and `inglenook-night.css` for every app:

   ```sh
   docker restart theme-park
   ```

5. Check that it serves the theme. You should see a short stylesheet, not an error page:

   ```sh
   curl http://localhost:8085/css/base/sonarr/inglenook-night.css
   ```

6. Point your app at it, in one of theme.park's usual ways. These show Night; for Day, write `inglenook-day` in place of `inglenook-night`.
   - **Docker mod** (linuxserver.io images): add these to the app's container, then recreate it:

     ```sh
     DOCKER_MODS=ghcr.io/themepark-dev/theme.park:<app>
     TP_DOMAIN=<your-server>:8085
     TP_SCHEME=http
     TP_THEME=inglenook-night
     ```

     With Docker Compose, this recreates it, run from the folder of the app's compose file:

     ```sh
     docker compose up -d
     ```

     `DOCKER_MODS` does not work on hotio images. Use one of the other two ways, or [mount theme.park's script](https://docs.theme-park.dev/setup/#hotio-containers-s6-overlay-v3-images) into the container.

   - **Nginx or SWAG**: inside the app's `location` block, before any rewrites:

     ```nginx
     proxy_set_header Accept-Encoding "";
     sub_filter '</head>' '<link rel="stylesheet" type="text/css" href="http://<your-server>:8085/css/base/<app>/inglenook-night.css"></head>';
     sub_filter_once on;
     ```

     Then reload Nginx. For SWAG, restart its container instead:

     ```sh
     sudo nginx -s reload
     ```

   - **Stylus**: a style for the app's address with this one line:

     ```css
     @import "http://<your-server>:8085/css/base/<app>/inglenook-night.css";
     ```

Files to use:

- Inglenook Day: `dist/day/inglenook-day.css`
- Inglenook Night: `dist/night/inglenook-night.css`

## Set the font

theme.park does not change fonts, and neither does this port. Each app keeps its own. To use FiraCode Nerd Font Mono where an app shows code or logs, add a line to your Stylus style, after the pasted theme:

```css
code, pre, kbd { font-family: "FiraCode Nerd Font Mono", monospace; }
```

FiraCode Nerd Font Mono needs to be installed on the computer you browse from. If it is not installed yet, follow [Font](../../README.md#font) in the main README.

## Check that it worked

Reload the app. Its background turns warm walnut (Night) or soft green-gray (Day), and links, toggles and progress bars turn amber.

## Switch between Day and Night

1. Stylus: replace the pasted theme with the other file's contents, or keep two styles and turn one off.
2. Self-hosted: change `inglenook-night` to `inglenook-day` in `TP_THEME`, the `sub_filter` line, or the `@import`, then reload the app (recreate the container for the Docker mod).

## Uninstall

1. Stylus: delete the style.
2. Docker mod: remove the `DOCKER_MODS` and `TP_` variables and recreate the container.
3. Nginx or SWAG: remove the three lines you added and reload Nginx.
4. Delete the two theme files from theme.park and restart its container:

   ```sh
   rm -f ~/theme-park/www/css/theme-options/inglenook-day.css ~/theme-park/www/css/theme-options/inglenook-night.css
   docker restart theme-park
   ```

## Troubleshooting

- **Nothing changes**: the `@import` is not on the first line of the Stylus style, or the app name in the address is wrong. Open the address on its own to check it loads.
- **The Nginx method does nothing**: the app compresses its pages. Keep the `proxy_set_header Accept-Encoding "";` line, and put the lines outside any `/api` block.
- **The Docker mod still shows another theme**: recreate the container, do not just restart it.
- **Some parts are dark, or tinted, in Day**: see Known limits.

## Known limits

- theme.park sets a few colors per app: backgrounds, popups, buttons, text, links and the accent. Status colors, charts and posters keep each app's own colors.
- theme.park is made for dark themes. Inglenook Day works, but some apps keep white labels that suit a dark page better.
- Parts theme.park does not reach keep the app's own look. If the app has its own light and dark mode, pick dark with Inglenook Night and light with Inglenook Day. In File Browser it is under **Settings**, **Global Settings**.
- The Petio loading spinner keeps its own color.
- Where an app shades a poster or backdrop picture, the shade is solid, so it covers the picture.
- The theme does not follow your system's light or dark setting: theme.park loads the one theme you gave it.

## Sources

- [theme.park: setup (Docker mod, Nginx, SWAG, Stylus, self-hosting)](https://docs.theme-park.dev/setup/)
- [theme.park: custom themes](https://docs.theme-park.dev/custom/)
- [theme.park source: theme options](https://github.com/themepark-dev/theme.park/tree/master/css/theme-options)
- Based on [Catppuccin for theme.park](https://github.com/catppuccin/theme.park) ([MIT License](https://github.com/catppuccin/theme.park/blob/main/LICENSE), Copyright (c) 2021 Catppuccin): its list of theme variables, with every color replaced. Its license notice is at the top of each CSS file.
