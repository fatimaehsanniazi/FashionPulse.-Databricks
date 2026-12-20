import pytest
from pyspark.sql import SparkSession

DB = "workspace.fashionpulse"


@pytest.fixture(scope="session")
def table():
    """Return a function that reads a FashionPulse table by its short name."""
    spark = SparkSession.builder.getOrCreate()
    return lambda name: spark.table(f"{DB}.{name}")
