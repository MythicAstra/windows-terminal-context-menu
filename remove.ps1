$DataDir = "$env:LocalAppData\WindowsTerminalContextMenu"

if (Test-Path $DataDir) {
    $Layout = Get-Content "$DataDir\layout"

    if ($Layout -eq 'Flat') {
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Directory\shell\WindowsTerminalContextMenu-*'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Directory\Background\shell\WindowsTerminalContextMenu-*'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Drive\shell\WindowsTerminalContextMenu-*'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\LibraryFolder\Background\shell\WindowsTerminalContextMenu-*'
    } else {
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\WindowsTerminalContextMenu'

        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Directory\shell\WindowsTerminalContextMenu'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Directory\Background\shell\WindowsTerminalContextMenu'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Drive\shell\WindowsTerminalContextMenu'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\LibraryFolder\Background\shell\WindowsTerminalContextMenu'

        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\WindowsTerminalContextMenu-Elevated'

        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Directory\shell\WindowsTerminalContextMenu-Elevated'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Directory\Background\shell\WindowsTerminalContextMenu-Elevated'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\Drive\shell\WindowsTerminalContextMenu-Elevated'
        Remove-Item -Force -Recurse -ErrorAction Ignore 'Registry::HKEY_CURRENT_USER\SOFTWARE\Classes\LibraryFolder\Background\shell\WindowsTerminalContextMenu-Elevated'
    }

    Remove-Item -Force -Recurse $DataDir
} else {
    Write-Error 'Nothing to remove'
    exit 1
}
