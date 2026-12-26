function Get-TreeRegistryView {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [TreeRegistryConfig]$TreeRegistryConfiguration,
        [Parameter(Mandatory = $false)]
        [string]$CurrentPath = $TreeRegistryConfiguration.Path,
        [Parameter(Mandatory = $false)]
        [bool]$EscapeWildcards = $false,
        [Parameter(Mandatory = $false)]
        [string]$TreeIndent = '',
        [Parameter(Mandatory = $false)]
        [bool]$IsRoot = $true,
        [Parameter(Mandatory = $false)]
        [int]$CurrentDepth = 0,
        [Parameter(Mandatory = $false)]
        [Collections.Generic.List[string]]$OutputCollection = $null,
        [Parameter(Mandatory = $false)]
        [RegistryStats]$Stats = $null
    )

    if ($IsRoot -and $null -eq $Stats) {
        $Stats = [RegistryStats]::new()
    }

    if ($null -ne $Stats) {
        $Stats.UpdateDepth($CurrentDepth)
    }

    # Only escape if we're in a recursive call
    $pathToUse = if ($EscapeWildcards) {
        $CurrentPath -replace '\*', '[*]' -replace '\?', '[?]'
    } else {
        $CurrentPath
    }

    $collectingOutput = $null -ne $OutputCollection

    if ($IsRoot) {
        if ($collectingOutput) {
            $OutputCollection.Add('Type         Hierarchy')
            $OutputCollection.Add($TreeRegistryConfiguration.lineStyle.RegistryHeaderSeparator)
            $keyName = Split-Path $CurrentPath -Leaf
            $OutputCollection.Add("Key          $TreeIndent$keyName")
        } else {
            if ($null -ne $global:PSStyle -and $null -ne $global:PSStyle.Formatting -and $null -ne $global:PSStyle.Formatting.TableHeader) {
                $headerColor = $global:PSStyle.Formatting.TableHeader
                $resetColor = $global:PSStyle.Reset
                Write-Host "$headerColor`Type         Hierarchy$resetColor"
                Write-Host "$TreeRegistryConfiguration.lineStyle.RegistryHeaderSeparator"
                $keyName = Split-Path $CurrentPath -Leaf
                Write-Host "Key          $TreeIndent$keyName"
            } else {
                Write-Host 'Type         Hierarchy' -ForegroundColor Magenta
                Write-Host $TreeRegistryConfiguration.lineStyle.RegistryHeaderSeparator
                $keyName = Split-Path $CurrentPath -Leaf
                Write-Host "Key          $TreeIndent$keyName"
            }
        }
    }

    if ($TreeRegistryConfiguration.MaximumDepth -ne -1 -and $CurrentDepth -ge $TreeRegistryConfiguration.MaximumDepth) {
        if ($IsRoot) {
            return $Stats
        }
        return
    }

    $registryItemsParameters = @{
        RegistryPath         = $pathToUse
        DisplayItemCounts    = $TreeRegistryConfiguration.DisplayItemCounts
        SortValuesByType     = $TreeRegistryConfiguration.SortValuesByType
        SortDescending       = $TreeRegistryConfiguration.SortDescending
        UseRegistryDataTypes = $TreeRegistryConfiguration.UseRegistryDataTypes
        Exclude              = $TreeRegistryConfiguration.Exclude
        Include              = $TreeRegistryConfiguration.Include
    }
    $allItems = Get-RegistryItems @registryItemsParameters

    if ($null -ne $Stats) {
        $keyCount = ($allItems | Where-Object { $PSItem.TypeName -eq 'Key' }).Count
        $valueCount = ($allItems | Where-Object { $PSItem.TypeName -ne 'Key' }).Count

        $Stats.KeysProcessed += $keyCount
        $Stats.ValuesProcessed += $valueCount
    }

    foreach ($item in $allItems) {
        if ($item.isLast) {
            $itemPrefix = "$TreeIndent$($TreeRegistryConfiguration.lineStyle.LastBranch)"
            $newTreeIndent = "$TreeIndent$($TreeRegistryConfiguration.lineStyle.Space)"
        } else {
            $itemPrefix = "$TreeIndent$($TreeRegistryConfiguration.lineStyle.Branch)"
            $newTreeIndent = "$TreeIndent$($TreeRegistryConfiguration.lineStyle.VerticalLine)"
        }

        if ($item.TypeName -eq 'Key') {
            # Count information is for when DisplayItemCounts is true
            $countInformation = ''
            if ($TreeRegistryConfiguration.DisplayItemCounts) {
                $countInformation = " ($($item.SubKeyCount) keys, $($item.ValueCount) values)"
            }

            if ($collectingOutput) {
                $OutputCollection.Add("$($item.TypeName.PadRight(12)) $itemPrefix$($item.Name)$countInformation")
            } else {
                Write-Host "$($item.TypeName.PadRight(12)) $itemPrefix$($item.Name)" -NoNewline

                if ($null -ne $global:PSStyle -and $null -ne $global:PSStyle.Formatting) {
                    # Use FormatAccent or Verbose for metadata like counts
                    $countColor = if ($null -ne $global:PSStyle.Formatting.FormatAccent) { $global:PSStyle.Formatting.FormatAccent } else { $global:PSStyle.Formatting.Verbose }
                    $resetColor = $global:PSStyle.Reset
                    Write-Host "$countColor$countInformation$resetColor"
                } else {
                    Write-Host $countInformation -ForegroundColor DarkCyan
                }
            }

            Get-TreeRegistryView -TreeRegistryConfiguration $TreeRegistryConfiguration -CurrentPath $item.Path -EscapeWildcards $true -TreeIndent $newTreeIndent -IsRoot $false -CurrentDepth ($CurrentDepth + 1) -OutputCollection $OutputCollection -Stats $Stats

        } else {
            # Writing the subkey
            if ($collectingOutput) {
                if (-not $TreeRegistryConfiguration.NoValues) {
                    $OutputCollection.Add("$($item.TypeName.PadRight(12)) $itemPrefix$($item.Name) = $($item.Value)")
                } else {
                    $OutputCollection.Add("$($item.TypeName.PadRight(12)) $itemPrefix$($item.Name)")
                }
            } else {
                Write-Host "$($item.TypeName.PadRight(12)) $itemPrefix" -NoNewline

                if ($null -ne $global:PSStyle -and $null -ne $global:PSStyle.Foreground) {
                    $nameColor = $global:PSStyle.Foreground.BrightBlack
                    $valueColor = $global:PSStyle.Foreground.Yellow
                    $resetColor = $global:PSStyle.Reset

                    Write-Host "$nameColor$($item.Name)$resetColor" -NoNewline
                    if (-not $TreeRegistryConfiguration.NoValues) {
                        Write-Host ' = ' -NoNewline
                        Write-Host "$valueColor$($item.Value)$resetColor"
                    } else {
                        Write-Host ''
                    }
                } else {
                    Write-Host $item.Name -ForegroundColor DarkGray -NoNewline
                    if (-not $TreeRegistryConfiguration.NoValues) {
                        Write-Host ' = ' -NoNewline
                        Write-Host $item.Value -ForegroundColor Yellow
                    } else {
                        Write-Host ''
                    }
                }
            }
        }
    }

    if ($IsRoot) {
        return $Stats
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAk0ka20GC5sQ9s
# gGzBDiMHv6X50rjXi23gFXMSmgoHZqCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIAVbl40t4U0OOENYfWV4Bx4eu+7nJ28bzN53KcObFbWDMA0GCSqG
# SIb3DQEBAQUABIIBABjLlYQa20AlXqO+oqcs6mKspjfxH1NY/A52e0i9vXGoBqyz
# uc9QQeAGJK6v5yLtQ1SJwOzwXk2UVLgMsifPKnkkG+C762hNmTBDwIHL66ItvBxY
# G3I/QuB1TI+1mZFE0PMrWlwCxbMd7lXO7KxGqzHTO0ZeSAIeqs5NV6RyNW9vaqOW
# wKU4eAjj5vt2GVvCvbScxAYzAQ+rxq556MJBK0xjIoYciuvuIGV6Z3wmCqBO4Rqo
# 58Y+F3QjYsYu6TUxAmxBHJmmt0gjtvu1f3HKwTrjHL54CBClU3EjGk5FGNi+yUiY
# 3O7zp2U3riSROTMxZK1eK2nUIxRtWOQpy/F5dXM=
# SIG # End signature block
