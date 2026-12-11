"""Writes the DBeaver scene's SQLite database: a small reading list, with one NULL."""
import sqlite3
import sys

rows = [
    (1, "Walden", "Henry David Thoreau", 1854, 352, 1, 4.5, "by the stove"),
    (2, "The Hobbit", "J. R. R. Tolkien", 1937, 310, 1, 5.0, "reread in winter"),
    (3, "A Sand County Almanac", "Aldo Leopold", 1949, 240, 0, 4.0, None),
    (4, "The Wind in the Willows", "Kenneth Grahame", 1908, 302, 1, 4.5, "read aloud"),
    (5, "Pilgrim at Tinker Creek", "Annie Dillard", 1974, 288, 0, 4.0, None),
    (6, "The Overstory", "Richard Powers", 2018, 502, 1, 4.5, "slow and long"),
]

con = sqlite3.connect(sys.argv[1])
con.execute(
    "CREATE TABLE books (id INTEGER PRIMARY KEY, title TEXT NOT NULL, author TEXT,"
    " year INTEGER, pages INTEGER, finished BOOLEAN, rating REAL, note TEXT)"
)
con.executemany("INSERT INTO books VALUES (?, ?, ?, ?, ?, ?, ?, ?)", rows)
con.commit()
con.close()
