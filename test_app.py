"""Tests: they call the app inside Python. No server and no container is started."""

from fastapi.testclient import TestClient

from app import app

client = TestClient(app)


def test_health_says_ok_and_names_the_commit(monkeypatch):
    monkeypatch.setenv("GIT_SHA", "abc1234")
    assert client.get("/health").json() == {"status": "ok", "commit": "abc1234"}


def test_rice_costs_65_rupees():
    assert client.get("/price/rice").json() == {"item": "rice", "rupees_per_kg": 65}


def test_an_unknown_item_is_a_404_that_lists_the_items():
    reply = client.get("/price/chocolate")
    assert reply.status_code == 404
    assert reply.json()["detail"] == "We sell: dal, rice, sugar, tea"
