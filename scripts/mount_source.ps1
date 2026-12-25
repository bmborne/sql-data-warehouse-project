docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=Bm@908932027" `
  -p 1433:1433 --name baraa-sqlserver-mounted `
  -v "D:\DATA WAREHOUSE\sql-data-warehouse-project\sql-data-warehouse-project\datasets:/datasets:ro" `
  -d mcr.microsoft.com/mssql/server:2022-latest
