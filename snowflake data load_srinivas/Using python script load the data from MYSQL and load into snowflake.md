# Load MySQL Data into Snowflake Using Python

The following Python script loads data from MySQL into Snowflake in chunks.

```python
import os
import pandas as pd
from sqlalchemy import URL, create_engine
import snowflake.connector
from snowflake.connector.pandas_tools import write_pandas


def required_env(name):
    value = os.getenv(name)
    if not value:
        raise RuntimeError(
            f"Set the {name} environment variable before running this script.")
    return value


# ---- Connections (passwords read from environment variables) ----
mysql_engine = create_engine(
    URL.create(
        "mysql+pymysql",
        username="root",
        password=required_env("MYSQL_PASSWORD"),
        host="localhost",
        port=3306,
        database="education_360",
    )
)

sf_conn = snowflake.connector.connect(
    account="PLJWGSL-HT56360",
    user=required_env("SNOWFLAKE_USER"),
    password=required_env("SNOWFLAKE_PASSWORD"),
    warehouse="retail_dw_wh",
    database="education_360_1",
    schema="s1",
    enable_server_session_keep_alive_auto_detection=True,
)

# Parent table first, then child tables
tables = ["students", "academicperformance", "studentactivities",
          "feedetails", "attendance"]

cur = sf_conn.cursor()

for t in tables:
    cur.execute(f"TRUNCATE TABLE {t.upper()}")   # avoids duplicates on re-runs
    total_rows = 0

    for chunk in pd.read_sql(f"SELECT * FROM {t}", mysql_engine, chunksize=50000):
        # match Snowflake column names
        chunk.columns = [c.upper() for c in chunk.columns]
        success, n_chunks, n_rows, _ = write_pandas(sf_conn, chunk, t.upper())
        total_rows += n_rows

    print(f"{t}: loaded {total_rows} rows")

cur.close()
sf_conn.close()
```

## Environment Variable Setup

Before running the program, set the required environment variables in PowerShell.

```powershell
$secure = Read-Host "MySQL password" -AsSecureString
$env:MYSQL_PASSWORD = [System.Net.NetworkCredential]::new("", $secure).Password

$env:SNOWFLAKE_USER = Read-Host "Snowflake username"
$secure = Read-Host "Snowflake password" -AsSecureString
$env:SNOWFLAKE_PASSWORD = [System.Net.NetworkCredential]::new("", $secure).Password
```

## Dependencies

If you receive module or dependency errors while running the program, install the required Python modules and resolve the errors before retrying.
