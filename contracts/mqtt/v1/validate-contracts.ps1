$ErrorActionPreference = "Stop"
$contractDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $contractDirectory
try {
    $validations = @(
        @{ Schema = "telemetry.schema.json"; Data = "examples/telemetry.json" },
        @{ Schema = "command.schema.json"; Data = "examples/command.json" },
        @{ Schema = "command-ack.schema.json"; Data = "examples/command-ack.json" },
        @{ Schema = "device-state.schema.json"; Data = "examples/device-state.json" }
    )
    foreach ($validation in $validations) {
        Write-Host "Validating $($validation.Data)..." -ForegroundColor Cyan
        npx --yes ajv-cli@5 validate --spec=draft2020 -s $validation.Schema -d $validation.Data
        if ($LASTEXITCODE -ne 0) { throw "Validation failed for $($validation.Data)." }
    }
    Write-Host "All AgriSentry MQTT v1 examples are valid." -ForegroundColor Green
}
finally { Pop-Location }
