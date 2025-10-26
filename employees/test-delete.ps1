# Test DELETE /employees/{id}
# Usage: .\test-delete.ps1 <employee_id>
# Example: .\test-delete.ps1 djones3

param(
    [string]$id = 'test-1'
)

Write-Host "Testing DELETE /employees/$id" -ForegroundColor Cyan

try {
    $response = Invoke-WebRequest -Uri ("http://localhost:8080/employees/{0}" -f $id) -Method DELETE -ErrorAction Stop
    Write-Host "Status: $($response.StatusCode)" -ForegroundColor Green
    if ($response.Content) { Write-Host "Body:"; $response.Content }
} catch {
    # Many servers return 404 if DELETE not implemented; show clear message
    Write-Host "DELETE request failed:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Yellow
    if ($_.Exception.Response -ne $null) {
        try {
            $status = $_.Exception.Response.StatusCode.Value__
            Write-Host "HTTP status code: $status" -ForegroundColor Yellow
        } catch { }
    }
    Write-Host "Note: The example application stores data in-memory and may not include a DELETE endpoint. If you want DELETE behavior, ask me to add it to the controller." -ForegroundColor Gray
}
