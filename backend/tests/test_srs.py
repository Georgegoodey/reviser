from datetime import UTC, datetime, timedelta

from app.services.srs import CardState, Grade, describe_delay, review

NOW = datetime(2026, 12, 6, 12, 0, tzinfo=UTC)


def test_first_good_review_is_one_day():
    r = review(CardState(), Grade.GOOD, NOW)
    assert r.state.interval_days == 1
    assert r.state.repetitions == 1
    assert r.due_at == NOW + timedelta(days=1)


def test_intervals_grow_with_good_answers():
    state = CardState()
    seen = []
    for _ in range(4):
        state = review(state, Grade.GOOD, NOW).state
        seen.append(state.interval_days)
    assert seen[:2] == [1, 6]
    assert seen == sorted(seen) and len(set(seen)) == 4


def test_again_resets_and_returns_soon():
    state = CardState(ease=2.5, interval_days=30, repetitions=5)
    r = review(state, Grade.AGAIN, NOW)
    assert r.state.repetitions == 0
    assert r.state.interval_days == 0
    assert r.state.lapses == 1
    assert r.due_at == NOW + timedelta(minutes=10)
    assert r.state.ease < 2.5


def test_ease_never_drops_below_minimum():
    state = CardState(ease=1.3, interval_days=10, repetitions=3)
    for _ in range(5):
        state = review(state, Grade.AGAIN, NOW).state
    assert state.ease == 1.3


def test_easy_beats_good_beats_hard():
    state = CardState(ease=2.5, interval_days=10, repetitions=3)
    hard, good, easy = (review(state, g, NOW).state.interval_days for g in (Grade.HARD, Grade.GOOD, Grade.EASY))
    assert hard < good < easy


def test_interval_is_capped():
    state = CardState(ease=2.5, interval_days=360, repetitions=9)
    assert review(state, Grade.EASY, NOW).state.interval_days == 365


def test_describe_delay():
    assert describe_delay(timedelta(minutes=10)) == "10 minutes"
    assert describe_delay(timedelta(days=1)) == "1 day"
    assert describe_delay(timedelta(days=21)) == "3 weeks"
    assert describe_delay(timedelta(days=120)) == "4 months"
