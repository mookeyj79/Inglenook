# Evening reading

A short note for the fire, with **two good logs**, *one long chapter*, and a [list of books](https://example.com/books). Set the lamp with `warm("library")`.

## Tonight

- [x] Bring in the logs
- [x] Put the kettle on
- [ ] Finish the chapter

> [!NOTE]
> A little air keeps the smoke going up the chimney.

| Wood  | Burns  | Good for        |
| ----- | ------ | --------------- |
| Pine  | Fast   | Kindling        |
| Birch | Bright | A short evening |
| Oak   | Slow   | The whole book  |

### A small script

```python
def warm(room: str, logs: int = 3) -> bool:
    # one more log on the fire
    return logs > 0 and room == "library"
```

### Keeping the fire

```mermaid
flowchart LR
    A[Lay the kindling] --> B{Is it lit?}
    B -->|Yes| C[Add a log]
    B -->|No| D[Open the damper]
    D --> A
    C --> E[Read a chapter]
```
