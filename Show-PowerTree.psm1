# Define script-level variables
$script:ModuleRoot = $PSScriptRoot
New-Alias -Name 'ptree' -Value 'Show-PowerTree'
New-Alias -Name 'PowerTree' -Value 'Show-PowerTree'
New-Alias -Name 'Start-PowerTree' -Value 'Show-PowerTree'
New-Alias -Name 'Edit-PtreeConfig' -Value 'Edit-PowerTreeConfiguration'
New-Alias -Name 'Edit-Ptree' -Value 'Edit-PowerTreeConfiguration'
New-Alias -Name 'Edit-PowerTree' -Value 'Edit-PowerTreeConfiguration'
New-Alias -Name 'ptreer' -Value 'Show-PowerTreeRegistry'
New-Alias -Name 'PowerRegistry' -Value 'Show-PowerTreeRegistry'

# Explicitly list files to import to avoid wildcard issues
# Order matters: Classes -> Constants/Enums -> Functions -> Public

# 1. Classes
$ClassesFile = Join-Path -Path $PSScriptRoot -ChildPath 'Private\Shared\DataModel\Classes.ps1'
if (Test-Path $ClassesFile) {
    try {
        . $ClassesFile
        Write-Verbose -Message "Imported class definitions from $ClassesFile"
    } catch {
        Write-Error "Failed to import class definitions from $ClassesFile`: $PSItem"
    }
} else {
    Write-Error "Critical: Classes file not found at $ClassesFile"
}

# 2. Private Functions (Explicit Order)
$PrivateFiles = @(
    # Configuration / Constants
    'Private\Show-PowerTree\Configuration\Constants.ps1',
    'Private\Shared\Build-TreeLineStyle.ps1',

    # Helpers needed early
    'Private\Show-PowerTree\Size\Conversion\Convert-ToBytes.ps1',
    'Private\Show-PowerTree\Filtering\Format-FileExtensions.ps1',
    'Private\Show-PowerTree\Size\Get-HumanReadableSize.ps1',
    'Private\Show-PowerTree\Size\Get-SizeColor.ps1',
    'Private\Show-PowerTree\Size\Get-FilesByFilteredSize.ps1',

    # Param Helpers
    'Private\Show-PowerTree\Configuration\ParamHelpers\Build-ChildItemDirectoryParameters.ps1',
    'Private\Show-PowerTree\Configuration\ParamHelpers\Build-ChildItemFileParameters.ps1',
    'Private\Show-PowerTree\Configuration\ParamHelpers\Build-ExcludeDirectoryParameters.ps1',
    'Private\Show-PowerTree\Configuration\ParamHelpers\Build-FileSizeParameters.ps1',

    # Output / Formatting
    'Private\Show-PowerTree\Output\Build-OutputLine.ps1',
    'Private\Show-PowerTree\Output\Get-TreeConfigurationData.ps1',
    'Private\Show-PowerTree\Output\Get-TreeView.ps1',
    'Private\Show-PowerTree\Output\Header\Get-HeaderTable.ps1',
    'Private\Show-PowerTree\Output\Header\Write-HeaderOutput.ps1',

    'Private\Show-PowerTree\Output\Show-TreeStats.ps1',
    'Private\Show-PowerTree\Output\ToFile\Invoke-OutputBuilder.ps1',
    'Private\Show-PowerTree\Output\ToFile\Write-ToFile.ps1',
    'Private\Show-PowerTree\Output\Write-OutputLine.ps1',

    # Sorting
    'Private\Show-PowerTree\Sorting\Get-SortingMethod.ps1',

    # Registry support
    'Private\Show-PowerTreeRegistry\Configuration\ParamHelpers\Get-Path.ps1',
    'Private\Show-PowerTreeRegistry\Filtering\Get-RegistryItems.ps1',
    'Private\Show-PowerTreeRegistry\Filtering\Set-LastItemFlag.ps1',
    'Private\Show-PowerTreeRegistry\Filtering\Test-FilterMatch.ps1',
    'Private\Show-PowerTreeRegistry\Output\Get-RegistryConfigurationData.ps1',
    'Private\Show-PowerTreeRegistry\Output\Get-TreeRegistryView.ps1',
    'Private\Show-PowerTreeRegistry\Output\Show-RegistryStats.ps1',
    'Private\Show-PowerTreeRegistry\Output\ToFile\Invoke-OutputBuilderRegistry.ps1',
    'Private\Show-PowerTreeRegistry\Sorting\Invoke-RegistryItemSorting.ps1',

    # Shared / Common
    'Private\Shared\DataModel\ClassLoader.ps1',
    'Private\Shared\Get-OneDriveStatus.ps1',
    'Private\Shared\JsonConfiguration\Get-ConfigurationPaths.ps1',
    'Private\Shared\JsonConfiguration\Get-DefaultConfiguration.ps1',
    'Private\Shared\JsonConfiguration\Get-SettingsFromJson.ps1',
    'Private\Shared\JsonConfiguration\Initialize-ConfigurationFile.ps1',
    'Private\Shared\Output\Add-DefaultExtension.ps1',
    'Private\Shared\Output\Convert-StatsInOutputFile.ps1',
    'Private\Shared\Output\Format-ExecutionTime.ps1',
    'Private\Shared\Output\Write-ConfigurationToHost.ps1'
)

foreach ($file in $PrivateFiles) {
    # Normalize path separators
    $relativePath = $file -replace '[\\/]', [System.IO.Path]::DirectorySeparatorChar
    $fullPath = Join-Path -Path $PSScriptRoot -ChildPath $relativePath
    if (Test-Path $fullPath) {
        try {
            . $fullPath
        } catch {
            Write-Error "Failed to import private function $file`: $PSItem"
        }
    } else {
        Write-Warning "Private function file not found: $file (Expected at: $fullPath)"
    }
}

# 3. Public Functions
$PublicFiles = @(
    'Public\Edit-PowerTreeConfiguration.ps1',
    'Public\Show-PowerTree.ps1',
    'Public\Show-PowerTreeRegistry.ps1'
)

foreach ($file in $PublicFiles) {
    # Normalize path separators
    $relativePath = $file -replace '[\\/]', [System.IO.Path]::DirectorySeparatorChar
    $fullPath = Join-Path -Path $PSScriptRoot -ChildPath $relativePath
    if (Test-Path $fullPath) {
        try {
            . $fullPath
        } catch {
            Write-Error "Failed to import public function $file`: $PSItem"
        }
    } else {
        Write-Warning "Public function file not found: $file (Expected at: $fullPath)"
    }
}

# Export public functions
Export-ModuleMember -Function 'Show-PowerTree', 'Edit-PowerTreeConfiguration', 'Show-PowerTreeRegistry'
Export-ModuleMember -Function 'Show-PowerTree', 'Edit-PowerTreeConfiguration', 'Show-PowerTreeRegistry' -Alias 'ptree', 'PowerTree', 'Start-PowerTree', 'Edit-PtreeConfig', 'Edit-Ptree', 'Edit-PowerTree', 'ptreer', 'PowerRegistry'

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCCyy5wlqkkv2T26
# 8hHfxssM6PSKC2Kld5AwvdeoYi/Y2qCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
# vk+gom1vcxcRMA0GCSqGSIb3DQEBCwUAMDcxNTAzBgNVBAMMLEF1dGhlbnRpY29k
# ZSBDb2RlU2lnbmluZ0NlcnQgMjAyNi4xMi4wNy4yMDEzMB4XDTI2MTIwODA0MDMw
# MloXDTI3MTIwODA0MjMwMlowNzE1MDMGA1UEAwwsQXV0aGVudGljb2RlIENvZGVT
# aWduaW5nQ2VydCAyMDI2LjEyLjA3LjIwMTMwggEiMA0GCSqGSIb3DQEBAQUAA4IB
# DwAwggEKAoIBAQDsP6povw7nwsiLc8utCgoKD7xxfkqQohNQ9cDzmwvlNSCt/HbA
# QHX0Rs8TOi4NGC32Mv8KuIvympKqz1Isf9VO8I6a9c607DaxGPMrWwqKFNwNPyi8
# uxuPZzkVXxmbiBRZU6nmsSEaDJYPWKFVqBRdlkhbu+a4lkyw+dC/QDtTn+LvPPFX
# dqaip7Oj6bmyt8nrs6wBpjXLGhaMZgvo2guUAg0NBUiXX/Qn2heUEVrcjITNOXY7
# 8pEFRMhh1YCTicblaIaRGucGvR8teKqAi+1+4FctlKbWEBEg9oE1DIaS+Z15ZZuc
# EIzfCyfhOEtSU2GM3NhrJx9kbPhshptwhIv1AgMBAAGjRjBEMA4GA1UdDwEB/wQE
# AwIHgDATBgNVHSUEDDAKBggrBgEFBQcDAzAdBgNVHQ4EFgQUKqAfnNBAWoT6zCKq
# qNDCkhhe6EIwDQYJKoZIhvcNAQELBQADggEBACflBJx9urYyGhLiizBO5dgqSXwv
# SEZoybuOmNJaE15CK58pAiDljN2304NcSWEudPMNvLBmysu95d3gUYHDcmNUVMEk
# OiCUpSYGOTKJ22XOvig1MZo8QA2nHqNdlIY1A3bByb9zYU0B3BlP/VL1jUagy092
# gQ1ZERtmhnbFIxl0ux/JnKzu8H+8pT+zgw0cBtdRLq8mDDzwBL1xIT1Se1eAziCI
# qVnohPXnwPEzFeWiuuCSUnqa2ALMmYuHGwthY6arIKf438KneOU4PrU17VZBmEX8
# aW8hs8b7RGPgeLKyqBlxFRYWO7bAJECUgLZXNugdH/rdIdozx5UAt7tSNiIxggH9
# MIIB+QIBATBLMDcxNTAzBgNVBAMMLEF1dGhlbnRpY29kZSBDb2RlU2lnbmluZ0Nl
# cnQgMjAyNi4xMi4wNy4yMDEzAhB7BpXex9vivk+gom1vcxcRMA0GCWCGSAFlAwQC
# AQUAoIGEMBgGCisGAQQBgjcCAQwxCjAIoAKAAKECgAAwGQYJKoZIhvcNAQkDMQwG
# CisGAQQBgjcCAQQwHAYKKwYBBAGCNwIBCzEOMAwGCisGAQQBgjcCARUwLwYJKoZI
# hvcNAQkEMSIEIHq9B+YmBEN8u9FyBE/CWiak46DucI3UxiDVrgBO+YiZMA0GCSqG
# SIb3DQEBAQUABIIBALBb1sHXUqoabLR+IQKUT2ehfHbPgHKcfVxwcPsPXJPpgmRu
# 0EtfT0rQ+Qq6OrOueiCukiQ0vfH4+P+06E26FDkyxaYW0R9vf8RcN0bm+jafsIlI
# dwp+s3QBC6mYdU71RabtAoLYPJNk5B0Y8e66kbJw465lXxpHAfuXv8hJ+njnADcB
# 2LjT8TGxMu35VYGBRlC4Ej+K7FjIRPmvkwylsc87B4F2VeK4JF0bzxBqGgg39D+M
# vtYzJh18dTsHwv76ENa2V6BgTpwIZQgkMdfsr0RmU0tT+s6A1NYzH6xvVxS3gkBQ
# GnZ7VNNxVek1No2jjx6GYEpzGTx9+gQcYAwohUg=
# SIG # End signature block
