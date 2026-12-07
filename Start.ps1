function Pre-Check {
    if ($IsWindows) {
        Write-Output "Requesting elevated priveledges..."

        $isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

        # If not admin, relaunch the script with RunAs
        if (-not $isAdmin) {
            Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
            exit
        }
    }

    if ($IsMacOS -or $IsLinux) {
        Write-Output "LabBuilder requires Windows (Hyper-V). Please run this in a Windows environment"
        exit 2
    }
}

Pre-Check

Write-Output "Launching UI..."