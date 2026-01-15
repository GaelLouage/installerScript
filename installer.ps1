# Ensure TLS 1.2 (important for downloads on older systems)
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Download directory
$DownloadPath = "C:\Installers"

# Create directory if it doesn't exist
if (!(Test-Path $DownloadPath)) {
    New-Item -ItemType Directory -Path $DownloadPath | Out-Null
}

# Files to download
$Downloads = @(
    @{
        Name = "Malwarebytes"
        Url  = "https://downloads.malwarebytes.com/file/mb4"
        File = "MalwarebytesSetup.exe"
    },
    @{
        Name = "Google Chrome"
        Url  = "https://dl.google.com/dl/chrome/install/googlechromestandaloneenterprise64.msi"
        File = "ChromeEnterprise64.msi"
    },
    @{
        Name = "AnyDesk"
        Url  = "https://download.anydesk.com/AnyDesk.exe"
        File = "AnyDesk.exe"
    }
)

foreach ($App in $Downloads) {
    $Destination = Join-Path $DownloadPath $App.File
    Write-Host "Downloading $($App.Name)..."
    Invoke-WebRequest -Uri $App.Url -OutFile $Destination -UseBasicParsing
}

Write-Host "All downloads completed."