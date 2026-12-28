import pytest

from app import get_data


def test_get_data():
    with pytest.raises(SystemExit) as e:
        get_data("abc")
    assert e.type == SystemExit
    assert e.value.code == 1
