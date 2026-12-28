import pytest
import app

def test_get_data():
    with pytest.raises(SystemExit) as e:
        app.main(["--target", "abc"])
    assert e.type == SystemExit
    assert e.value.code == 1
