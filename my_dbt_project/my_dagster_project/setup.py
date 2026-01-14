from setuptools import setup, find_packages

setup(
    name="my_dagster_project",
    version="0.1.0",
    packages=find_packages(exclude=["tests*", "my_dagster_project_tests*"]),
    install_requires=[
        "dagster",
        "dagster-dbt",
        "dbt-core",  # plus your dbt adapter
    ],
)
