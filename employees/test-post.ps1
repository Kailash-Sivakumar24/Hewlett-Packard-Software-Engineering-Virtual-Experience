# Test POST /employees/
# Usage: Open PowerShell in project folder and run: .\test-post.ps1

Write-Host "Testing POST /employees/" -ForegroundColor Cyan

# Change values here if you want a different employee
$body = @{
    employee_id = "test-1"
    first_name  = "test"
    last_name   = "1"
    email       = "test1@example.com"
    title       = "Java developer"
} | ConvertTo-Json

try {
    # Use Invoke-WebRequest when you want headers (Location)
    $response = Invoke-WebRequest -Uri 'http://localhost:8080/employees/' -Method POST -Body $body -ContentType 'application/json' -ErrorAction Stop
    Write-Host "Status: $($response.StatusCode)" -ForegroundColor Green
    if ($response.Headers['Location']) { Write-Host "Location: $($response.Headers['Location'])" -ForegroundColor Green }
    if ($response.Content) {
        Write-Host "Response body:" -ForegroundColor White
        $response.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
    }
} catch {
    Write-Host "POST failed:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Yellow
}
