# Generate an ed25519 key pair dedicated to the Salad container.
# Private key stays on this machine; public key goes into Salad env var SSH_PUBLIC_KEY.

$keyDir  = "$HOME\.ssh"
$keyPath = "$keyDir\salad_key"

if (-not (Test-Path $keyDir)) {
    New-Item -ItemType Directory -Path $keyDir | Out-Null
}

if (Test-Path $keyPath) {
    Write-Host "Key already exists at $keyPath" -ForegroundColor Yellow
} else {
    ssh-keygen -t ed25519 -f $keyPath -N '""' -C "salad-gpu-dev"
}

Write-Host ""
Write-Host "===== PASTE THIS into Salad env var SSH_PUBLIC_KEY =====" -ForegroundColor Cyan
Get-Content "$keyPath.pub"
Write-Host ""
Write-Host "Private key path (keep secret): $keyPath" -ForegroundColor Green
