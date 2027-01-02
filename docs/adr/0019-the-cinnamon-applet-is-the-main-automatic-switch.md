# The Cinnamon applet is the main way to switch automatically

On Linux, the way Inglenook's guides switch ports between Day and Night automatically is the Cinnamon applet [Automatic dark/light themes](https://cinnamon-spices.linuxmint.com/applets/view/397) (`auto-dark-light@gihaume`). It switches the desktop's own themes, and at each switch it runs a list of commands, one list per mode. So any port that one command can switch can follow the desktop, with nothing of ours running in the background. [ADR 0016](0016-inglenook-stands-alone.md) allows it: the user installs the applet and adds the commands.

A watcher of our own on Cinnamon's light and dark setting was turned down. It would also catch a change made in System Settings, but it would be a background program to install and keep running.

## What a port's command has to do

A port's command is a pair of scripts, `day.sh` and `night.sh`, built from its template `{{variant.key}}.sh`. The user copies them to `~/.local/share/inglenook/<app_name>/`. The applet has one entry per mode, a loop that runs every port's script for that mode, so a new port needs no change to the applet. An entry per port was turned down: twenty ports would be forty entries to add by hand. A script of ours that does the looping was too: it would be one more thing to install.

GNOME Terminal and Xfce Terminal were the first. From the applet's source:

- It runs in `sh`, from the home folder, one command after another. Each is stopped after its **Expiry**, 10 seconds unless changed. The loop gives each script 10 seconds of its own, and the guide sets **Expiry** to 60 for all of them together.
- It has to be safe to run again, and change only colors, so a font or size the user picked stays.
- It should change what is already open, where the app can do that. Where it can't, the guide says what to reopen.
- It takes no options. When it fails, it exits with an error and says why on stderr: the loop adds the script's name and goes on, and the applet shows it all in a notification.
- It runs when the applet switches, on schedule or by a click. A change made in **System Settings** does not run it.
- It must not name the repo folder, which the user may move. The guide has them copy the script to `~/.local/share/inglenook/<app_name>/`.

## Consequences

- A port's guide has a **Switch automatically** section, with a part for each system the app runs on. A port that cannot switch on any of them leaves the section out, and says why under **Known limits**. Each part opens with one label, recorded in the `switching` field of the port's `port.json`:

  | `switching` | Label | When |
  |---|---|---|
  | `system` | Follows the system by itself. | The app follows the light or dark setting, once set up |
  | `terminal` | Follows your terminal. | The app takes its colors or its variant from the terminal |
  | `applet` | Switches with the Cinnamon applet. | The applet sets this theme itself, with no command |
  | `command` | Switches with a command. | One command switches it. The part has the reader copy the scripts and links to the Cinnamon guide, the one place that explains how to set the applet up |
  | `never` | Cannot switch automatically. | It cannot be done safely on this system. The part says why |
  | `soon` | Coming soon... | Nobody has looked into it or tested it yet |

- A port gets a command only when it is safe while the app is open, even if the change shows after a restart. A command never closes or restarts an app.
- The Cinnamon guide lists the ports that have scripts. `guides.ps1` writes the list from every `port.json`.
- A wallpaper slideshow switches the same way, not with the applet's own setting. Cinnamon 6.8 stopped reading the keys the applet writes ([bug 9492](https://github.com/linuxmint/cinnamon-spices-applets/issues/9492)), so each Linux wallpaper pack has a `slideshow.sh`, and the user copies one as `wallpaper/day.sh` and one as `wallpaper/night.sh`. Waiting for the applet was turned down: its fix has no date. A single picture still switches with the applet's own setting.
- The applet is only for Cinnamon. Another desktop's switcher that can run a command can use the same ones, but none has been tested, and the guides say so.
- On Windows, Auto Dark Mode is the likely counterpart: it switches `.theme` files and runs a command per mode. The Windows guide says "Coming soon..." and the steps wait in its `MAPPING.md` until they have been tried.
- The applet is somebody else's. If it goes away, the commands still work from anything else that can run them.
