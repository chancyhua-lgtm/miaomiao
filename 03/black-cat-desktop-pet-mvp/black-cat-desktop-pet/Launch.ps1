$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$log = Join-Path $root "启动错误.log"

try {
    & (Join-Path $root "BlackCatPet.ps1")
} catch {
    $details = @(
        "小黑猫启动失败"
        "时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
        "PowerShell：$($PSVersionTable.PSVersion)"
        "系统：$([Environment]::OSVersion.VersionString)"
        "错误：$($_.Exception.Message)"
        "位置：$($_.InvocationInfo.PositionMessage)"
        "详情：$($_ | Out-String)"
    ) -join [Environment]::NewLine

    $details | Set-Content -LiteralPath $log -Encoding UTF8
    Add-Type -AssemblyName PresentationFramework
    [System.Windows.MessageBox]::Show(
        "小黑猫没有成功启动。错误详情已写入：`n$log",
        "小黑猫桌面宠物",
        [System.Windows.MessageBoxButton]::OK,
        [System.Windows.MessageBoxImage]::Error
    ) | Out-Null
}
