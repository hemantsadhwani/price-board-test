"""The price board of Kesar Kirana Stores, a made-up grocery chain: ask for an item, get its price.

The app is tiny on purpose. The lesson of this lab is the road a change takes to reach users.
"""

import os

from fastapi import FastAPI, HTTPException

# Rupees for one kilogram.
PRICES = {"rice": 26, "dal": 140, "sugar": 45, "tea": 380}

app = FastAPI(title="Price board")


@app.get("/health")
def health() -> dict:
    """Is the app up, and which commit is it running?"""
    return {"status": "ok", "commit": os.environ.get("GIT_SHA", "not built by GitHub")}


@app.get("/price/{item}")
def price(item: str) -> dict:
    """The price of one item. An unknown item is an error that lists what we do sell."""
    if item not in PRICES:
        raise HTTPException(404, f"We sell: {', '.join(sorted(PRICES))}")
    return {"item": item, "rupees_per_kg": PRICES[item]}
