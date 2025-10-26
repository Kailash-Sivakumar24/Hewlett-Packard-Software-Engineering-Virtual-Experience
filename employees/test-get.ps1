# Test GET /employees/
# Usage: Open PowerShell in project folder and run: .\test-get.ps1

Write-Host "Testing GET /employees/" -ForegroundColor Cyan
try {
    $result = Invoke-RestMethod -Uri 'http://localhost:8080/employees/' -Method GET -ErrorAction Stop
    Write-Host "Status: 200 OK" -ForegroundColor Green
    Write-Host "Response (pretty):" -ForegroundColor White
    $result | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Request failed:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Yellow
    if ($_.Exception.Response -ne $null) {
        try { $_.Exception.Response.GetResponseStream() | ForEach-Object { $_ } } catch { }
    }
}
