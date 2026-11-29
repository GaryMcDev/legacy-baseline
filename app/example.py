"""Small placeholder application for the Bandit baseline project."""


def greet(name: str) -> str:
    """Return a greeting."""
    return f"Hello, {name}!"

def legacy_check(value: str) -> str:
    assert value
    return value

import hashlib
def legacy_checksum(data: bytes) -> str:
    return hashlib.md5(data).hexdigest()