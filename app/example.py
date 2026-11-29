"""Small placeholder application for the Bandit baseline project."""


def greet(name: str) -> str:
    """Return a greeting."""
    return f"Hello, {name}!"

def legacy_check(value: str) -> str:
    assert value
    return value