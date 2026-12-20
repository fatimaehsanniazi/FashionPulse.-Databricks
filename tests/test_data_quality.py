"""Silver-layer rules. Run after the pipeline (see README)."""
import pytest

EVENTS = {"BOOKING", "HOMEPAGE", "CLICK", "SCROLL", "ITEM_DETAIL", "SEARCH", "PROMO_PAGE", "ADD_TO_CART"}


@pytest.mark.parametrize("name, key", [
    ("silver_clickstream", "event_id"),
    ("silver_customers", "customer_id"),
    ("silver_products", "product_id"),
])
def test_key_is_unique_and_present(table, name, key):
    df = table(name)
    assert df.count() > 0
    assert df.filter(f"{key} IS NULL").count() == 0
    assert df.select(key).distinct().count() == df.count()


def test_only_known_event_types(table):
    found = {r[0] for r in table("silver_clickstream").select("event_name").distinct().collect()}
    assert found == EVENTS


@pytest.mark.parametrize("event, column", [
    ("ADD_TO_CART", "product_id"),
    ("BOOKING", "payment_status"),
    ("SEARCH", "search_keywords"),
])
def test_metadata_was_parsed(table, event, column):
    df = table("silver_clickstream")
    assert df.filter(f"event_name = '{event}' AND {column} IS NULL").count() == 0


def test_no_direct_identifiers_in_silver_customers(table):
    private = {"first_name", "last_name", "username", "email", "device_id"}
    assert not private & set(table("silver_customers").columns)
