"""Shared objects with reservations. Offline CLI."""
import argparse
import json
import os
import sys
sys.path.insert(0, os.path.dirname(__file__))
from store import Store

DB = os.path.join(os.path.dirname(__file__), "..", "vicini.json")
SEED = os.path.join(os.path.dirname(__file__), "..", "app", "data.json")


def load_data():
    store = Store(DB)
    raw = store.load(None)
    if raw:
        return raw, store
    with open(SEED, encoding="utf-8") as f:
        seed = json.load(f)
    return {"objects": seed["objects"], "bookings": []}, store


def save_data(data, store):
    store.data = data
    store.save()


def overlaps(a_from, a_to, b_from, b_to):
    return not (a_to < b_from or b_to < a_from)


def free_on(data, obj_id, day):
    for b in data["bookings"]:
        if b["obj"] == obj_id and b["from"] <= day <= b["to"] and not b.get("done"):
            return False
    return True


def main(argv=None):
    ap = argparse.ArgumentParser(prog="vicini")
    sub = ap.add_subparsers(dest="cmd", required=True)
    p_b = sub.add_parser("book")
    p_b.add_argument("obj")
    p_b.add_argument("who")
    p_b.add_argument("from_day")
    p_b.add_argument("to_day")
    p_f = sub.add_parser("free")
    p_f.add_argument("day")
    p_d = sub.add_parser("done")
    p_d.add_argument("obj")
    p_d.add_argument("who")
    args = ap.parse_args(argv)
    data, store = load_data()
    if args.cmd == "book":
        clash = any(b["obj"] == args.obj and not b.get("done")
                    and overlaps(args.from_day, args.to_day, b["from"], b["to"])
                    for b in data["bookings"])
        if clash:
            print("occupato in quelle date")
        else:
            data["bookings"].append({"obj": args.obj, "who": args.who,
                                    "from": args.from_day, "to": args.to_day})
            save_data(data, store)
            print("prenotato")
    elif args.cmd == "free":
        for o in data["objects"]:
            if free_on(data, o["id"], args.day):
                print(f"{o['id']}\t{o['name']}")
    elif args.cmd == "done":
        for b in data["bookings"]:
            if b["obj"] == args.obj and b["who"] == args.who and not b.get("done"):
                b["done"] = True
        save_data(data, store)
        print("restituito")


if __name__ == "__main__":
    main()
