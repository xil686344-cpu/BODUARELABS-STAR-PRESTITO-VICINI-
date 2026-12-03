import os
import sys
sys.path.insert(0, os.path.dirname(__file__))
from vicini import overlaps, free_on

DATA = {"objects": [{"id": "trapano", "name": "Trapano"}],
        "bookings": [{"obj": "trapano", "who": "Marco",
                      "from": "2026-12-05", "to": "2026-12-06"}]}


def test_overlap():
    assert overlaps("2026-12-05", "2026-12-06", "2026-12-06", "2026-12-07") is True
    assert overlaps("2026-12-05", "2026-12-06", "2026-12-07", "2026-12-08") is False


def test_free_on():
    assert free_on(DATA, "trapano", "2026-12-05") is False
    assert free_on(DATA, "trapano", "2026-12-07") is True
