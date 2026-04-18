param(
    [string]$MySqlExe = "mysql",
    [string]$Host = "localhost",
    [int]$Port = 3306,
    [string]$User = "root",
    [string]$Password = "",
    [string]$SqlFile = (Join-Path $PSScriptRoot "..\database.sql")
)

$ErrorActionPreference = "Stop"

$resolvedSqlFile = (Resolve-Path $SqlFile).Path

if ($Password) {
    & $MySqlExe --host=$Host --port=$Port --user=$User --password=$Password --default-character-set=utf8mb4 < $resolvedSqlFile
} else {
    & $MySqlExe --host=$Host --port=$Port --user=$User --default-character-set=utf8mb4 < $resolvedSqlFile
}

Write-Host "Base de datos importada desde $resolvedSqlFile"
