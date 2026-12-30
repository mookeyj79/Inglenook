# The Cinnamon applet is the main way to switch automatically

On Linux, the way Inglenook's guides switch ports between Day and Night automatically is the Cinnamon applet [Automatic dark/light themes](https://cinnamon-spices.linuxmint.com/applets/view/397) (`auto-dark-light@gihaume`). It switches the desktop's own themes, and at each switch it runs a list of commands, one list per mode. So any port that one command can switch can follow the desktop, with nothing of ours running in the background. [ADR 0016](0016-inglenook-stands-alone.md) allows it: the user installs the applet and adds the commands.

A watcher of our own on Cinnamon's light and dark setting was turned down. It would also catch a change made in System Settings, but it would be a background program to install and keep running.

## What a port's command has to do

The first port to do this is GNOME Terminal (`install.sh --shared`). From the applet's source:

- It runs in `sh`, from the home folder, one command after another. Each is stopped after its **Expiry**, 10 seconds unless changed.
- It has to be safe to run again, and change only colors, so a font or size the user picked stays.
- It should change what is already open, where the app can do that. Where it can't, the guide says what to reopen.
- When it fails, it exits with an error and says why on stderr: the applet shows that in a notification.
- It runs when the applet switches, on schedule or by a click. A change made in **System Settings** does not run it.
- It must not name the repo folder, which the user may move. The guide has them copy the script to `~/.local/share/inglenook/<app_name>/`.

## Consequences

- Every port's guide has a **Switch automatically** section, with a part for each system the app runs on. Each part opens with one label, recorded in the `switching` field of the port's `port.json`:

  | `switching` | Label | When |
  |---|---|---|
  | `system` | Follows the system by itself. | The app follows the light or dark setting, once set up |
  | `terminal` | Follows your terminal. | The app takes its colors or its variant from the terminal |
  | `applet` | Switches with the Cinnamon applet. | The applet sets this theme itself, with no command |
  | `command` | Switches with a command. | One command switches it. The part gives the Light and Dark commands and links to the Cinnamon guide, the one place that explains how to set the applet up |
  | `never` | Cannot switch automatically. | It cannot be done safely. The part says why |
  | `soon` | Coming soon... | Nobody has looked into it or tested it yet |

- A port gets a command only when it is safe while the app is open, even if the change shows after a restart. A command never closes or restarts an app.
- The Cinnamon guide lists the ports that have commands.
- The applet is only for Cinnamon. Another desktop's switcher that can run a command can use the same ones, but none has been tested, and the guides say so.
- On Windows, Auto Dark Mode is the likely counterpart: it switches `.theme` files and runs a command per mode. The Windows guide says "Coming soon..." and the steps wait in its `MAPPING.md` until they have been tried.
- The applet is somebody else's. If it goes away, the commands still work from anything else that can run them.
