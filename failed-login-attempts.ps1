## Generate many failed log in attemps

$TargetUser = "TARGET_USER"
$TenantId = "DOMAIN@ONMICROSOFT.COM"
$ClientId = "14d82eec-204b-46c2-b2b6-b081901c2bac" ## public client ID for testing purposes.
$AttemptCount = 50 ## number of failed login attempts to simulate

Write-Host "Initiating simulated attack on $TargetUser..." -ForegroundColor Yellow

for ($i = 1; $i -le $AttemptCount; $i++) {
    $FakePassword = "BadPassword" + $i + "!"
    
    $Body = @{
        client_id     = $ClientId
        grant_type    = "password"
        username      = $TargetUser
        password      = $FakePassword
        scope         = "user.read"
    }

    try {
        $null = Invoke-RestMethod -Method Post -Uri "https://login.microsoftonline.com/$TenantId/oauth2/v2.0/token" -Body $Body -ErrorAction Stop
    }
    catch {
        Write-Host "Attempt $i failed as expected. Log generated." -ForegroundColor Red
    }
    
    Start-Sleep -Milliseconds 500
}

Write-Host "Simulation complete. Logs are routing to Sentinel." -ForegroundColor Green
