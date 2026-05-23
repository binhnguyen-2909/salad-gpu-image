param(
    [Parameter(Mandatory=$true)][string]$DockerUser,
    [string]$ImageName = "salad-gpu-dev",
    [string]$Tag = "latest"
)

$full = "$DockerUser/${ImageName}:${Tag}"
Write-Host "Building $full ..." -ForegroundColor Cyan
docker build -t $full .
if ($LASTEXITCODE -ne 0) { throw "docker build failed" }

Write-Host "Pushing $full ..." -ForegroundColor Cyan
docker push $full
if ($LASTEXITCODE -ne 0) { throw "docker push failed" }

Write-Host "Done. Use this image in Salad: $full" -ForegroundColor Green
