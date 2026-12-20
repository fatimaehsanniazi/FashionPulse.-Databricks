"""Gold-layer business rules. Run after the pipeline (see README)."""


def test_failed_bookings_only_on_bookings(table):
    df = table("gold_customer_engagement")
    assert df.filter("failed_bookings > events").count() == 0
    assert df.filter("event_name <> 'BOOKING' AND failed_bookings > 0").count() == 0


def test_category_ranking_starts_at_one_and_follows_cart_adds(table):
    df = table("gold_product_performance")
    best = df.groupBy("master_category").agg({"cart_adds": "max"})
    top = df.filter("rank_in_category = 1").join(best, "master_category")
    assert top.count() == best.count()
    assert top.filter("cart_adds <> `max(cart_adds)`").count() == 0


def test_keywords_are_merged_across_case(table):
    df = table("gold_search_demand")
    assert df.filter("search_keyword <> lower(search_keyword)").count() == 0


def test_segments_match_tenure(table):
    wrong = table("gold_customer_segments").filter("""
        customer_segment <> CASE WHEN tenure_months < 6 THEN 'New'
                                 WHEN tenure_months < 24 THEN 'Growing'
                                 WHEN tenure_months < 48 THEN 'Established'
                                 ELSE 'Long-standing' END""")
    assert wrong.count() == 0


def test_risk_level_matches_change(table):
    df = table("gold_disengagement_risk")
    assert df.filter("risk_level = 'High' AND change_pct > -20").count() == 0
    assert df.filter("risk_level = 'Medium' AND (change_pct < -20 OR change_pct > -10)").count() == 0
    assert df.filter("(risk_level = 'Not enough data') <> (change_pct IS NULL)").count() == 0


def test_partial_months_are_excluded(table):
    months = [str(r[0]) for r in table("gold_disengagement_risk").select("event_month").distinct().collect()]
    assert min(months) == "2016-07-01"
    assert max(months) == "2022-07-01"
    assert len(months) == 73
