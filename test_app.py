import pytest
from app import calculate

def test_add():
    assert calculate(5, 3, "add") == 8

def test_sub():
    assert calculate(10, 4, "sub") == 6

def test_mul():
    assert calculate(3, 7, "mul") == 21

def test_div():
    assert calculate(20, 5, "div") == 4

def test_div_by_zero():
    with pytest.raises(ValueError):
        calculate(10, 0, "div")
