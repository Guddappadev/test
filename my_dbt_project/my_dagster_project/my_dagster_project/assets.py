

from dagster import asset

@asset
def test_asset():
    return "Hello Dagster"
