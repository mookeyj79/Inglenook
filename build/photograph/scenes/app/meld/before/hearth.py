"""Keep the fire in the inglenook going through the evening."""

import time

LOGS_PER_HOUR = 3
MAX_HEAT = 9


class Hearth:
    def __init__(self, logs=4):
        self.logs = logs
        self.heat = 0

    def add_log(self):
        self.logs -= 1
        self.heat = min(self.heat + 2, MAX_HEAT)

    def poke(self):
        self.heat += 1

    def is_cold(self):
        return self.heat < 2


def tend(hearth, hours):
    for hour in range(hours):
        for _ in range(LOGS_PER_HOUR):
            hearth.add_log()
        time.sleep(1)
    return hearth.heat
