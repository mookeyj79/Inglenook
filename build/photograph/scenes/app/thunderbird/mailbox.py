"""Writes the Thunderbird scene's Local Folders: an Inbox of sample messages and a few
empty folders. Every date is fixed, so the shot never depends on the clock."""
import hashlib
import sys
from email.utils import format_datetime
from datetime import datetime, timezone
from pathlib import Path

root = Path(sys.argv[1])

# (from name, from address, subject, date, read, flagged, body)
MESSAGES = [
    ("Wren Calloway", "wren@cabin.example", "Firewood delivery on Saturday",
     datetime(2026, 5, 28, 8, 15), True, False,
     "Hi,\n\nThe firewood comes Saturday morning, two cords of seasoned oak.\n"
     "Could you leave the side gate open? I'll stack it by the shed.\n\nWren"),
    ("Hollis Abernathy", "hollis@library.example", "Reading group: next book",
     datetime(2026, 5, 29, 19, 40), True, True,
     "Evening all,\n\nWe settled on The Long Winter for June.\n"
     "Same time, same room, by the fireplace. Bring a mug.\n\nHollis"),
    ("Pine Hollow Co-op", "news@pinehollow.example", "Spring seed swap results",
     datetime(2026, 5, 30, 7, 5), True, False,
     "Thanks to everyone who came to the swap.\n\n"
     "Forty-two packets changed hands. Leftover beans are on the shelf by the door."),
    ("Marisol Vega", "marisol@vega.example", "Photos from the lake",
     datetime(2026, 5, 31, 16, 22), True, False,
     "Here are the photos from Sunday. The light on the water was lovely.\n\nMarisol"),
    ("Hollis Abernathy", "hollis@library.example", "Re: Reading group: next book",
     datetime(2026, 6, 1, 7, 48), False, False,
     "Two more chairs are coming from the attic, so there is room for everyone.\n\n"
     "I'll put the kettle on at seven.\n\nHollis"),
    ("Theo Lindqvist", "theo@workshop.example", "Chair repair is done",
     datetime(2026, 6, 1, 8, 30), False, True,
     "Hello,\n\nThe rocking chair is glued, clamped, and oiled. "
     "It can go home whenever you like.\n\nTheo"),
    ("Wren Calloway", "wren@cabin.example", "Re: Firewood delivery on Saturday",
     datetime(2026, 6, 1, 8, 52), False, False,
     "All stacked. There is a little kindling left over for the stove.\n\nWren"),
]


def message(name, addr, subject, date, read, flagged, body):
    when = date.replace(tzinfo=timezone.utc)
    status = 0x0001 if read else 0
    if flagged:
        status |= 0x0004
    lines = [
        f"From - {when.strftime('%a %b %d %H:%M:%S %Y')}",
        f"X-Mozilla-Status: {status:04x}",
        "X-Mozilla-Status2: 00000000",
        f"From: {name} <{addr}>",
        "To: You <you@home.example>",
        f"Subject: {subject}",
        f"Date: {format_datetime(when)}",
        f"Message-ID: <{hashlib.sha1((subject + addr).encode()).hexdigest()[:16]}@scene.example>",
        "MIME-Version: 1.0",
        "Content-Type: text/plain; charset=UTF-8",
        "Content-Transfer-Encoding: 8bit",
        "",
    ]
    for line in body.split("\n"):
        lines.append(">" + line if line.startswith("From ") else line)
    lines.append("")
    return "\n".join(lines) + "\n"


root.mkdir(parents=True, exist_ok=True)
(root / "Inbox").write_text("".join(message(*m) for m in MESSAGES), encoding="utf-8")
for folder in ("Drafts", "Sent", "Archives", "Trash", "Reading Group"):
    (root / folder).write_text("", encoding="utf-8")
