import os
from pathlib import Path
from dagster import Definitions, AssetExecutionContext
from dagster_dbt import DbtCliResource, DbtProject, dbt_assets

# --- PATH CONFIGURATION ---
# This points to: C:\Users\GuddappaHallalli\OneDrive - KPI PARTNERS INC\Desktop\Learn\my_dbt_project
DBT_PROJECT_DIR = Path(r"C:\Users\GuddappaHallalli\OneDrive - KPI PARTNERS INC\Desktop\Learn\my_dbt_project")

# Initialize the dbt project
# This will look for dbt_project.yml directly in the airbnb folder
dbt_project = DbtProject(
    project_dir=os.fspath(DBT_PROJECT_DIR),
)

# This command creates the manifest.json file Dagster needs to see your models
dbt_project.prepare_if_dev()

# --- ASSET DEFINITION ---
@dbt_assets(manifest=dbt_project.manifest_path)
def airbnb_dbt_assets(context: AssetExecutionContext, dbt: DbtCliResource):
    # This executes the dbt commands
    yield from dbt.cli(["build"], context=context).stream()

# --- DAGSTER DEFINITIONS ---
defs = Definitions(
    assets=[airbnb_dbt_assets],
    resources={
        "dbt": DbtCliResource(project_dir=os.fspath(DBT_PROJECT_DIR)),
    },
)