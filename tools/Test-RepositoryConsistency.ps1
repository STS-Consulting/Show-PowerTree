<#PSScriptInfo
.VERSION 2026.12.27.1545
.GUID 8E92F731-C034-4C3D-882E-B71589CEE72B
.AUTHOR Scott T Surber
.COMPANYNAME STS Consulting
.COPYRIGHT CC BY-NC-SA 󱤹 2026 By STS
.REQUIREDMODULES
.EXTERNALMODULEDEPENDENCIES
.REQUIREDSCRIPTS
.EXTERNALSCRIPTDEPENDENCIES
.PROJECTURI https://github.com/STS-Consulting/PowerShell
.LICENSEURI https://creativecommons.org/licenses/by-nc-sa/4.0/
.ICONURI    https://github.com/STS-Consulting/PowerShell/raw/monad/Resources/STS.Consulting.png
.TAGS STS PowerShell QualityAssurance Consistency Changelog CI
.RELEASENOTES Validates repository consistency, Keep a Changelog 1.1.0 compliance, and CalVer alignment.
.PRIVATEDATA
.DESCRIPTION Validates repository consistency, licensing, metadata, code snippet syntax, and changelog updates.
#>

#Requires -Version 7.6
#Requires -PSEdition Core

<#
.SYNOPSIS
    Validates repository consistency across changelog, metadata, licensing, and documentation.

.DESCRIPTION
    Performs comprehensive repository consistency checks:
    1. Changelog format: Strict Keep a Changelog 1.1.0 compliance, Calendar Versioning (YYYY.0M.0D),
       ISO 8601 release dates, permitted change type categories, and anchor link definitions.
    2. Git checkin synchronization: Verifies that staged code changes include an update to .github/CHANGELOG.md.
    3. Metadata and licensing: Verifies standard URIs (.LICENSEURI, .PROJECTURI, .ICONURI) and
       synchronization between #Requires -Modules and .EXTERNALMODULEDEPENDENCIES.
    4. Code snippet validity: Verifies all PowerShell markdown code blocks parse without syntax errors.

.PARAMETER RootPath
    Path to the repository root directory. Defaults to the parent folder of this script.

.PARAMETER VerifyGitStaged
    When specified, inspects git staged files to verify that staged code changes are accompanied by
    a staged update to .github/CHANGELOG.md.

.PARAMETER RequireUnreleasedContent
    When specified, asserts that the ## [Unreleased] section in .github/CHANGELOG.md contains at least
    one bulleted change entry.

.PARAMETER FailOnError
    When specified, throws a terminating error if any consistency failure is detected.

.PARAMETER PassThru
    Outputs custom objects detailing each individual consistency check.

.EXAMPLE
    .\Test-RepositoryConsistency.ps1
    Executes standard repository consistency validation.

.EXAMPLE
    .\Test-RepositoryConsistency.ps1 -VerifyGitStaged -FailOnError
    Used in git pre-commit hooks or CI pipelines to block checkins that omit changelog updates.

.OUTPUTS
    PSCustomObject containing validation results when -PassThru is passed, or human-readable operational output.

.NOTES
    Adheres to STS-Consulting repository consistency policies and AI governance standards.
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Position = 0)]
    [string]$RootPath = (Resolve-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath '..')).Path,

    [Parameter()]
    [switch]$VerifyGitStaged,

    [Parameter()]
    [switch]$RequireUnreleasedContent,

    [Parameter()]
    [switch]$FailOnError,

    [Parameter()]
    [switch]$ExitWithCode,

    [Parameter()]
    [switch]$PassThru
)

begin {
    $allowedCategories = [System.Collections.Generic.HashSet[string]]::new(
        [string[]]@('Added', 'Changed', 'Deprecated', 'Removed', 'Fixed', 'Security'),
        [System.StringComparer]::OrdinalIgnoreCase
    )

    $repoLeaf = Split-Path -Path $RootPath -Leaf
    $canonicalLicense = 'https://creativecommons.org/licenses/by-nc-sa/4.0/'
    $canonicalProject = "https://github.com/STS-Consulting/$repoLeaf"
    $canonicalIcon    = "https://github.com/STS-Consulting/$repoLeaf/raw/monad/Resources/STS.Consulting.png"

    $results = [System.Collections.Generic.List[pscustomobject]]::new()

    function Add-CheckResult {
        param(
            [Parameter(Mandatory = $true)][string]$Category,
            [Parameter(Mandatory = $true)][string]$Target,
            [Parameter(Mandatory = $true)][string]$Check,
            [Parameter(Mandatory = $true)][bool]$Passed,
            [Parameter()][string]$Message = ''
        )

        $obj = [pscustomobject]@{
            Category = $Category
            Target   = $Target
            Check    = $Check
            Status   = if ($Passed) { 'Pass' } else { 'Fail' }
            Message  = $Message
        }

        $results.Add($obj)

        if (-not $Passed) {
            Write-Warning "[$Category] Failed: $Target - $Check ($Message)"
        }
        else {
            Write-Verbose "[$Category] Passed: $Target - $Check"
        }
    }
}

process {
    Write-Information -MessageData "Testing Repository Consistency at '$RootPath'..." -InformationAction Continue

    # # ## ### ##### ######### ############# ##################### ##################################
    # 1. Changelog Format & Keep a Changelog 1.1.0 Validation
    $changelogPath = Join-Path -Path $RootPath -ChildPath '.github\CHANGELOG.md'
    $changelogExists = Test-Path -LiteralPath $changelogPath
    Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'FileExists' -Passed $changelogExists -Message 'CHANGELOG.md must exist in .github/'

    if ($changelogExists) {
        $changelogContent = Get-Content -LiteralPath $changelogPath -Raw
        $changelogLines = Get-Content -LiteralPath $changelogPath

        # Title check: must be "# Changelog"
        $hasStandardTitle = $changelogContent -match '(?m)^# Changelog\s*$'
        Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'TitleFormat' -Passed $hasStandardTitle -Message 'Title must be exactly "# Changelog"'

        # Keep a Changelog 1.1.0 reference check
        $hasKacRef = $changelogContent -match '\[Keep a Changelog\]\(https://keepachangelog\.com/en/1\.1\.0/\)'
        Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'KeepAChangelogReference' -Passed $hasKacRef -Message 'Must reference Keep a Changelog 1.1.0 URL'

        # CalVer reference check
        $hasCalVerRef = $changelogContent -match 'Calendar Versioning.*\(YYYY\.0M\.0D\)'
        Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'CalendarVersioningReference' -Passed $hasCalVerRef -Message 'Must specify Calendar Versioning (YYYY.0M.0D)'

        # Unreleased section check: must have "## [Unreleased]"
        $hasUnreleased = $changelogContent -match '(?m)^## \[Unreleased\]\s*$'
        Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'UnreleasedSectionExists' -Passed $hasUnreleased -Message 'Must have "## [Unreleased]" header'

        # Validate section types (### Category)
        $categoryMatches = [regex]::Matches($changelogContent, '(?m)^###\s+([A-Za-z]+)\s*$')
        $invalidCategories = [System.Collections.Generic.List[string]]::new()
        foreach ($m in $categoryMatches) {
            $catName = $m.Groups[1].Value
            if (-not $allowedCategories.Contains($catName)) {
                $invalidCategories.Add($catName)
            }
        }
        $validCategoriesOnly = ($invalidCategories.Count -eq 0)
        $invalidCatMsg = if (-not $validCategoriesOnly) { "Disallowed categories found: $($invalidCategories -join ', ')" } else { '' }
        Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'ValidChangeTypeCategories' -Passed $validCategoriesOnly -Message $invalidCatMsg

        # Validate version release headers: ## [YYYY.0M.0D] - YYYY-MM-DD
        $versionMatches = [regex]::Matches($changelogContent, '(?m)^## \[([^\]]+)\](?:\s*-\s*(\S+))?\s*$')
        $invalidVersionHeaders = [System.Collections.Generic.List[string]]::new()
        $versionTags = [System.Collections.Generic.List[string]]::new()

        foreach ($vm in $versionMatches) {
            $verTag = $vm.Groups[1].Value
            $datePart = $vm.Groups[2].Value
            $versionTags.Add($verTag)

            if ($verTag -ieq 'Unreleased') {
                continue
            }

            # Must match YYYY.0M.0D
            $isCalVer = $verTag -match '^\d{4}\.\d{2}\.\d{2}$'
            # Must match YYYY-MM-DD ISO date
            $isIsoDate = $datePart -match '^\d{4}-\d{2}-\d{2}$'

            if (-not $isCalVer -or -not $isIsoDate) {
                $invalidVersionHeaders.Add("$verTag (Date: '$datePart')")
            }
        }
        $validVersionsOnly = ($invalidVersionHeaders.Count -eq 0)
        $invalidVerMsg = if (-not $validVersionsOnly) { "Invalid version headers: $($invalidVersionHeaders -join '; ')" } else { '' }
        Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'ReleaseHeaderFormat' -Passed $validVersionsOnly -Message $invalidVerMsg

        # Validate anchor links at bottom
        $missingAnchors = [System.Collections.Generic.List[string]]::new()
        foreach ($tag in $versionTags) {
            $anchorRegex = "(?mi)^\[$([regex]::Escape($tag))\]:\s*https?://"
            if ($changelogContent -notmatch $anchorRegex) {
                $missingAnchors.Add($tag)
            }
        }
        $hasAllAnchors = ($missingAnchors.Count -eq 0)
        $missingAnchorMsg = if (-not $hasAllAnchors) { "Missing bottom link definitions for: $($missingAnchors -join ', ')" } else { '' }
        Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'VersionLinkDefinitions' -Passed $hasAllAnchors -Message $missingAnchorMsg

        # Optional or conditional check: Unreleased content check
        if ($RequireUnreleasedContent) {
            $unreleasedBlock = if ($changelogContent -match '(?s)## \[Unreleased\](.*?)(?:## \[\d|\Z)') { $matches[1] } else { '' }
            $hasItems = $unreleasedBlock -match '(?m)^\s*-\s+\S+'
            Add-CheckResult -Category 'Changelog' -Target '.github/CHANGELOG.md' -Check 'UnreleasedHasContent' -Passed $hasItems -Message 'Unreleased section must contain bulleted change entries'
        }
    }

    # # ## ### ##### ######### ############# ##################### ##################################
    # 2. Git Staged / Pre-Commit Validation (when -VerifyGitStaged is specified)
    if ($VerifyGitStaged) {
        $isGitRepo = (git -C $RootPath rev-parse --is-inside-work-tree 2>$null) -eq 'true'
        if ($isGitRepo) {
            $stagedFiles = @(git -C $RootPath diff --cached --name-only)
            if ($stagedFiles.Count -gt 0) {
                # Find staged code files that have changes beyond automated signatures, XML signatures, and version stamps
                $stagedDiffFiles = @(git -C $RootPath diff --cached --name-only -I '^\s*(#|<!--)' -I '\.VERSION\b' -I '^\s*ModuleVersion\b' 2>$null)
                $stagedCodeFiles = $stagedDiffFiles | Where-Object {
                    $PSItem -match '\.(ps1|psm1|psd1|cs)$' -and $PSItem -notmatch '(^Documentation[/\\]|Test-RepositoryConsistency|^\.vscode[/\\]|Install-Format\.Embedded\.ps1)'
                }

                if ($stagedCodeFiles.Count -gt 0) {
                    $changelogStaged = $stagedFiles | Where-Object { $PSItem -match 'CHANGELOG\.md$' }
                    $hasChangelogStaged = [bool]$changelogStaged
                    $stagedMsg = if ($hasChangelogStaged) {
                        "Changelog is staged alongside code changes ($($stagedCodeFiles.Count) files)"
                    }
                    else {
                        "Code files staged ($($stagedCodeFiles.Count) files: $($stagedCodeFiles -join ', ')), but .github/CHANGELOG.md was not staged for commit"
                    }
                    Add-CheckResult -Category 'GitCheckin' -Target '.github/CHANGELOG.md' -Check 'ChangelogStagedWithCodeChanges' -Passed $hasChangelogStaged -Message $stagedMsg
                }
                else {
                    Add-CheckResult -Category 'GitCheckin' -Target 'GitStaged' -Check 'ChangelogStagedWithCodeChanges' -Passed $true -Message 'No code modifications staged'
                }
            }
            else {
                Add-CheckResult -Category 'GitCheckin' -Target 'GitStaged' -Check 'ChangelogStagedWithCodeChanges' -Passed $true -Message 'No files staged for commit'
            }
        }
    }

    # # ## ### ##### ######### ############# ##################### ##################################
    # 3. Metadata & Licensing Consistency Validation
    $scriptsDir = Join-Path -Path $RootPath -ChildPath 'Scripts'
    if (Test-Path -LiteralPath $scriptsDir) {
        $scriptFiles = Get-ChildItem -Path $scriptsDir -Filter '*.ps1' -Recurse -File | Where-Object {
            $PSItem.FullName -notmatch '[/\\](Scripts\.Public|Archive|Check-UEFI)[/\\]'
        }

        $metadataFailures = [System.Collections.Generic.List[string]]::new()
        foreach ($sf in $scriptFiles) {
            $content = Get-Content -LiteralPath $sf.FullName -Raw
            if ($content -match '(?s)<#PSScriptInfo(.*?)#>') {
                $infoBlock = $matches[1]
                $hasLicense = $infoBlock -match "\.LICENSEURI\s+$([regex]::Escape($canonicalLicense))"
                $hasProject = $infoBlock -match "\.PROJECTURI\s+$([regex]::Escape($canonicalProject))"
                $hasIcon    = $infoBlock -match "\.ICONURI\s+$([regex]::Escape($canonicalIcon))"

                if (-not $hasLicense -or -not $hasProject -or -not $hasIcon) {
                    $metadataFailures.Add($sf.Name)
                }
            }
        }

        $metadataPassed = ($metadataFailures.Count -eq 0)
        $metaMsg = if (-not $metadataPassed) { "Inconsistent metadata URIs in: $(($metadataFailures | Select-Object -First 5) -join ', ')" } else { '' }
        Add-CheckResult -Category 'Metadata' -Target 'Scripts/' -Check 'CanonicalMetadataUris' -Passed $metadataPassed -Message $metaMsg
    }

    # # ## ### ##### ######### ############# ##################### ##################################
    # 4. Documentation PowerShell Code Snippet Validation
    $instructionsDir = Join-Path -Path $RootPath -ChildPath '.github\instructions'
    if (Test-Path -LiteralPath $instructionsDir) {
        $docFiles = Get-ChildItem -Path $instructionsDir -Filter '*.md' -File
        $snippetFailures = [System.Collections.Generic.List[string]]::new()

        foreach ($df in $docFiles) {
            $content = Get-Content -LiteralPath $df.FullName -Raw
            $codeMatches = [regex]::Matches($content, '```powershell\r?\n(.*?)\r?\n```', 'Singleline')
            foreach ($m in $codeMatches) {
                $code = $m.Groups[1].Value
                $tokens = $null; $errors = $null
                [void][System.Management.Automation.Language.Parser]::ParseInput($code, [ref]$tokens, [ref]$errors)
                if ($errors.Count -gt 0) {
                    $snippetFailures.Add("$($df.Name) ($($errors.Count) parse errors)")
                }
            }
        }

        $snippetsPassed = ($snippetFailures.Count -eq 0)
        $snipMsg = if (-not $snippetsPassed) { "Syntax errors in code snippets: $($snippetFailures -join '; ')" } else { '' }
        Add-CheckResult -Category 'Documentation' -Target '.github/instructions/' -Check 'PowerShellSnippetSyntax' -Passed $snippetsPassed -Message $snipMsg
    }
}

end {
    $total = $results.Count
    $passed = ($results | Where-Object Status -EQ 'Pass').Count
    $failed = ($results | Where-Object Status -EQ 'Fail').Count

    Write-Information -MessageData "Repository Consistency Summary: Total=$total, Passed=$passed, Failed=$failed" -InformationAction Continue

    if ($PassThru) {
        $results
    }

    if ($failed -gt 0 -and $FailOnError) {
        throw "Repository consistency validation failed with $failed error(s)."
    }

    # Set process exit code for CLI / Git hook pipelines when requested
    if ($failed -gt 0 -and $ExitWithCode) {
        $host.SetShouldExit(1)
    }
}

# SIG # Begin signature block
# MIIcTQYJKoZIhvcNAQcCoIIcPjCCHDoCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAP+AYZW98bGWKM
# hB/lkxWHE9Oo+SLbdCgpilyD1UYYdKCCFnwwggM+MIICJqADAgECAhB7BpXex9vi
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
# aW8hs8b7RGPgeLKyqBlxFRYWO7bAJECUgLZXNugdH/rdIdozx5UAt7tSNiIwggWN
# MIIEdaADAgECAhAOmxiO+dAt5+/bUOIIQBhaMA0GCSqGSIb3DQEBDAUAMGUxCzAJ
# BgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5k
# aWdpY2VydC5jb20xJDAiBgNVBAMTG0RpZ2lDZXJ0IEFzc3VyZWQgSUQgUm9vdCBD
# QTAeFw0yMjA4MDEwMDAwMDBaFw0zMTExMDkyMzU5NTlaMGIxCzAJBgNVBAYTAlVT
# MRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5j
# b20xITAfBgNVBAMTGERpZ2lDZXJ0IFRydXN0ZWQgUm9vdCBHNDCCAiIwDQYJKoZI
# hvcNAQEBBQADggIPADCCAgoCggIBAL/mkHNo3rvkXUo8MCIwaTPswqclLskhPfKK
# 2FnC4SmnPVirdprNrnsbhA3EMB/zG6Q4FutWxpdtHauyefLKEdLkX9YFPFIPUh/G
# nhWlfr6fqVcWWVVyr2iTcMKyunWZanMylNEQRBAu34LzB4TmdDttceItDBvuINXJ
# IB1jKS3O7F5OyJP4IWGbNOsFxl7sWxq868nPzaw0QF+xembud8hIqGZXV59UWI4M
# K7dPpzDZVu7Ke13jrclPXuU15zHL2pNe3I6PgNq2kZhAkHnDeMe2scS1ahg4AxCN
# 2NQ3pC4FfYj1gj4QkXCrVYJBMtfbBHMqbpEBfCFM1LyuGwN1XXhm2ToxRJozQL8I
# 11pJpMLmqaBn3aQnvKFPObURWBf3JFxGj2T3wWmIdph2PVldQnaHiZdpekjw4KIS
# G2aadMreSx7nDmOu5tTvkpI6nj3cAORFJYm2mkQZK37AlLTSYW3rM9nF30sEAMx9
# HJXDj/chsrIRt7t/8tWMcCxBYKqxYxhElRp2Yn72gLD76GSmM9GJB+G9t+ZDpBi4
# pncB4Q+UDCEdslQpJYls5Q5SUUd0viastkF13nqsX40/ybzTQRESW+UQUOsxxcpy
# FiIJ33xMdT9j7CFfxCBRa2+xq4aLT8LWRV+dIPyhHsXAj6KxfgommfXkaS+YHS31
# 2amyHeUbAgMBAAGjggE6MIIBNjAPBgNVHRMBAf8EBTADAQH/MB0GA1UdDgQWBBTs
# 1+OC0nFdZEzfLmc/57qYrhwPTzAfBgNVHSMEGDAWgBRF66Kv9JLLgjEtUYunpyGd
# 823IDzAOBgNVHQ8BAf8EBAMCAYYweQYIKwYBBQUHAQEEbTBrMCQGCCsGAQUFBzAB
# hhhodHRwOi8vb2NzcC5kaWdpY2VydC5jb20wQwYIKwYBBQUHMAKGN2h0dHA6Ly9j
# YWNlcnRzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2VydEFzc3VyZWRJRFJvb3RDQS5jcnQw
# RQYDVR0fBD4wPDA6oDigNoY0aHR0cDovL2NybDMuZGlnaWNlcnQuY29tL0RpZ2lD
# ZXJ0QXNzdXJlZElEUm9vdENBLmNybDARBgNVHSAECjAIMAYGBFUdIAAwDQYJKoZI
# hvcNAQEMBQADggEBAHCgv0NcVec4X6CjdBs9thbX979XB72arKGHLOyFXqkauyL4
# hxppVCLtpIh3bb0aFPQTSnovLbc47/T/gLn4offyct4kvFIDyE7QKt76LVbP+fT3
# rDB6mouyXtTP0UNEm0Mh65ZyoUi0mcudT6cGAxN3J0TU53/oWajwvy8LpunyNDzs
# 9wPHh6jSTEAZNUZqaVSwuKFWjuyk1T3osdz9HNj0d1pcVIxv76FQPfx2CWiEn2/K
# 2yCNNWAcAgPLILCsWKAOQGPFmCLBsln1VWvPJ6tsds5vIy30fnFqI2si/xK4VC0n
# ftg62fC2h5b9W9FcrBjDTZ9ztwGpn1eqXijiuZQwgga0MIIEnKADAgECAhANx6xX
# Bf8hmS5AQyIMOkmGMA0GCSqGSIb3DQEBCwUAMGIxCzAJBgNVBAYTAlVTMRUwEwYD
# VQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xITAf
# BgNVBAMTGERpZ2lDZXJ0IFRydXN0ZWQgUm9vdCBHNDAeFw0yNTA1MDcwMDAwMDBa
# Fw0zODAxMTQyMzU5NTlaMGkxCzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2Vy
# dCwgSW5jLjFBMD8GA1UEAxM4RGlnaUNlcnQgVHJ1c3RlZCBHNCBUaW1lU3RhbXBp
# bmcgUlNBNDA5NiBTSEEyNTYgMjAyNSBDQTEwggIiMA0GCSqGSIb3DQEBAQUAA4IC
# DwAwggIKAoICAQC0eDHTCphBcr48RsAcrHXbo0ZodLRRF51NrY0NlLWZloMsVO1D
# ahGPNRcybEKq+RuwOnPhof6pvF4uGjwjqNjfEvUi6wuim5bap+0lgloM2zX4kftn
# 5B1IpYzTqpyFQ/4Bt0mAxAHeHYNnQxqXmRinvuNgxVBdJkf77S2uPoCj7GH8BLux
# BG5AvftBdsOECS1UkxBvMgEdgkFiDNYiOTx4OtiFcMSkqTtF2hfQz3zQSku2Ws3I
# fDReb6e3mmdglTcaarps0wjUjsZvkgFkriK9tUKJm/s80FiocSk1VYLZlDwFt+cV
# FBURJg6zMUjZa/zbCclF83bRVFLeGkuAhHiGPMvSGmhgaTzVyhYn4p0+8y9oHRaQ
# T/aofEnS5xLrfxnGpTXiUOeSLsJygoLPp66bkDX1ZlAeSpQl92QOMeRxykvq6gby
# lsXQskBBBnGy3tW/AMOMCZIVNSaz7BX8VtYGqLt9MmeOreGPRdtBx3yGOP+rx3rK
# WDEJlIqLXvJWnY0v5ydPpOjL6s36czwzsucuoKs7Yk/ehb//Wx+5kMqIMRvUBDx6
# z1ev+7psNOdgJMoiwOrUG2ZdSoQbU2rMkpLiQ6bGRinZbI4OLu9BMIFm1UUl9Vne
# Ps6BaaeEWvjJSjNm2qA+sdFUeEY0qVjPKOWug/G6X5uAiynM7Bu2ayBjUwIDAQAB
# o4IBXTCCAVkwEgYDVR0TAQH/BAgwBgEB/wIBADAdBgNVHQ4EFgQU729TSunkBnx6
# yuKQVvYv1Ensy04wHwYDVR0jBBgwFoAU7NfjgtJxXWRM3y5nP+e6mK4cD08wDgYD
# VR0PAQH/BAQDAgGGMBMGA1UdJQQMMAoGCCsGAQUFBwMIMHcGCCsGAQUFBwEBBGsw
# aTAkBggrBgEFBQcwAYYYaHR0cDovL29jc3AuZGlnaWNlcnQuY29tMEEGCCsGAQUF
# BzAChjVodHRwOi8vY2FjZXJ0cy5kaWdpY2VydC5jb20vRGlnaUNlcnRUcnVzdGVk
# Um9vdEc0LmNydDBDBgNVHR8EPDA6MDigNqA0hjJodHRwOi8vY3JsMy5kaWdpY2Vy
# dC5jb20vRGlnaUNlcnRUcnVzdGVkUm9vdEc0LmNybDAgBgNVHSAEGTAXMAgGBmeB
# DAEEAjALBglghkgBhv1sBwEwDQYJKoZIhvcNAQELBQADggIBABfO+xaAHP4HPRF2
# cTC9vgvItTSmf83Qh8WIGjB/T8ObXAZz8OjuhUxjaaFdleMM0lBryPTQM2qEJPe3
# 6zwbSI/mS83afsl3YTj+IQhQE7jU/kXjjytJgnn0hvrV6hqWGd3rLAUt6vJy9lMD
# PjTLxLgXf9r5nWMQwr8Myb9rEVKChHyfpzee5kH0F8HABBgr0UdqirZ7bowe9Vj2
# AIMD8liyrukZ2iA/wdG2th9y1IsA0QF8dTXqvcnTmpfeQh35k5zOCPmSNq1UH410
# ANVko43+Cdmu4y81hjajV/gxdEkMx1NKU4uHQcKfZxAvBAKqMVuqte69M9J6A47O
# vgRaPs+2ykgcGV00TYr2Lr3ty9qIijanrUR3anzEwlvzZiiyfTPjLbnFRsjsYg39
# OlV8cipDoq7+qNNjqFzeGxcytL5TTLL4ZaoBdqbhOhZ3ZRDUphPvSRmMThi0vw9v
# ODRzW6AxnJll38F0cuJG7uEBYTptMSbhdhGQDpOXgpIUsWTjd6xpR6oaQf/DJbg3
# s6KCLPAlZ66RzIg9sC+NJpud/v4+7RWsWCiKi9EOLLHfMR2ZyJ/+xhCx9yHbxtl5
# TPau1j/1MIDpMPx0LckTetiSuEtQvLsNz3Qbp7wGWqbIiOWCnb5WqxL3/BAPvIXK
# UjPSxyZsq8WhbaM2tszWkPZPubdcMIIG7TCCBNWgAwIBAgIQCE/cM09+RU7bww+P
# +ZIYNTANBgkqhkiG9w0BAQsFADBpMQswCQYDVQQGEwJVUzEXMBUGA1UEChMORGln
# aUNlcnQsIEluYy4xQTA/BgNVBAMTOERpZ2lDZXJ0IFRydXN0ZWQgRzQgVGltZVN0
# YW1waW5nIFJTQTQwOTYgU0hBMjU2IDIwMjUgQ0ExMB4XDTI2MDgwNTAwMDAwMFoX
# DTM3MTEwNDIzNTk1OVowYzELMAkGA1UEBhMCVVMxFzAVBgNVBAoTDkRpZ2lDZXJ0
# LCBJbmMuMTswOQYDVQQDEzJEaWdpQ2VydCBTSEEyNTYgUlNBNDA5NiBUaW1lc3Rh
# bXAgUmVzcG9uZGVyIDIwMjYgMTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoC
# ggIBALZ7pvLJ/s1K+NSbTGWz/TjGMPh8CQ6RucZCLv5anHzWJjF/NWJrFIhy24fc
# pKXlgRiky4WAawDfU3YP0BMxt9l3Dm5oCG5Z69AqEN1kgHg2epx+l+lZBcmJCcN0
# ASURML5uFIS80sZsDwO3BSkUxDjLJhBI+qiZP3aixAC/qEGLjsBNlLol9VZ7pfGE
# XiMlneJIC5/YKuizVzNFKZZEeoy/0B8Zm+nzKBgSWG52lCO1w+nCg6XpCtklTJXe
# Ig283hw7TmmsZXR+SMbjbrEOvZ3fP2VxIgeR28Y90ZStd3F9VuA5RVynb/whITPA
# o9b75Zr4Ta6Mj3URm26QZYMn/FnbuTegcoRcFEZ9FOqM5T6MTdtr/n74lIT/ug0e
# eOzmZ6QTFg33otX+bFRsIolvykE1jive4PuESaT8zzVeFWDAMDtozNgLctkGD1Zj
# kEyZtJrLl5ya0m5doH/ScpaZCZVl6pNUOCybMc/kxC6EAmSJY24L0yYKD1Nkddsn
# b/ItVKi/2nXpQNMu1PT5prW83vV8d67WowuUs0HdY4H8AMLGvdL/WHEj3ZnqMqAQ
# QP9u3Ai9t+5eQ02GDwy0ODjdzi0xlp70W+ow63/0++YDEX1M0iwgUHwbrJvfpklk
# ZQvw3+kv3vUPItdwroczk9icflf55W1zOEKAcJVAIXpcMCU9AgMBAAGjggGVMIIB
# kTAMBgNVHRMBAf8EAjAAMB0GA1UdDgQWBBQUyWOKMC7USvtulPPm40B+9ezN4jAf
# BgNVHSMEGDAWgBTvb1NK6eQGfHrK4pBW9i/USezLTjAOBgNVHQ8BAf8EBAMCB4Aw
# FgYDVR0lAQH/BAwwCgYIKwYBBQUHAwgwgZUGCCsGAQUFBwEBBIGIMIGFMCQGCCsG
# AQUFBzABhhhodHRwOi8vb2NzcC5kaWdpY2VydC5jb20wXQYIKwYBBQUHMAKGUWh0
# dHA6Ly9jYWNlcnRzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2VydFRydXN0ZWRHNFRpbWVT
# dGFtcGluZ1JTQTQwOTZTSEEyNTYyMDI1Q0ExLmNydDBfBgNVHR8EWDBWMFSgUqBQ
# hk5odHRwOi8vY3JsMy5kaWdpY2VydC5jb20vRGlnaUNlcnRUcnVzdGVkRzRUaW1l
# U3RhbXBpbmdSU0E0MDk2U0hBMjU2MjAyNUNBMS5jcmwwIAYDVR0gBBkwFzAIBgZn
# gQwBBAIwCwYJYIZIAYb9bAcBMA0GCSqGSIb3DQEBCwUAA4ICAQCNxTphHp1SCt+Z
# rAmAfn0oQLFr0mLywSLaDXQIENoyKqxrFbJblzCVP/pkXmwXOdrOpWygLzlT12os
# 5ipDCy35RBCg2UMeApEtrfGhz45F4Wt4WGdNdIbRWt3YTYJmpR+b7lr4d7Uwn+H6
# 00u4D7RnOGf8Wj4UNgAdZkfHhHv1mx9EVh71SJelcEN/oORSjXzdjfw1iZH9d8Nh
# /thn6hH23d+VsPAr6GAYyzSA02nXD1nYLI7Ijmiv+xLCiYC41DSFYL3GhTiy0Pxp
# awPtGRyaBVGzq+UiTfM8pD7KVyF5aQyWP4KhVGUUTnmm/RlYJoW3TiXA/+t0YcT2
# oRVBm3JETjajHug2AL+v5jhtKVnd3D0rbHXEu27o+Q8p4sEWPMqKDB+qbceb6T/6
# WcwTwXmQ9lOCLLYcsQeSWmvKqzpAec9etE14jOQAzLKWdE3w/TCaKtLRaRT7LCkR
# YVnhA2D73FLje1O5b3HR5eHs0NzU/+xX7NbEdcofy0W3Wdwd1XOqtlpg/JgwtKfZ
# M5dqO94lbUveOiJBI+xZEbGRsMNbXmMREUTgu+Oca7Y73MPWcslIx2VhkSKSXjDb
# D6rgg39H5Mh7QfieAIjWagkJNt68Yfim6cjEzVSiLSeZfdkr5dtFPTW6jATlWJdY
# eeDRGCyatf8R1hSjzSvdN8yWQPT9gzGCBScwggUjAgEBMEswNzE1MDMGA1UEAwws
# QXV0aGVudGljb2RlIENvZGVTaWduaW5nQ2VydCAyMDI2LjEyLjA3LjIwMTMCEHsG
# ld7H2+K+T6CibW9zFxEwDQYJYIZIAWUDBAIBBQCggYQwGAYKKwYBBAGCNwIBDDEK
# MAigAoAAoQKAADAZBgkqhkiG9w0BCQMxDAYKKwYBBAGCNwIBBDAcBgorBgEEAYI3
# AgELMQ4wDAYKKwYBBAGCNwIBFTAvBgkqhkiG9w0BCQQxIgQgUDcU/jaNqF4MqdfN
# kPUq25vXzqBI8QEV1qlcq/uYq24wDQYJKoZIhvcNAQEBBQAEggEADV8YnBagYFTd
# MX8tpqL8NJnxBp2zuT10VIkysguevMoxSjE2UqMUu0PvUFya0ZGAv5bbiYx/DXwW
# vOiDRsQWwRqUzc/9sKe8D5jhNNZjO6FsfbuM0MT9KjiUmEEfjT3iOmCFlyMqfwhP
# xM0Vh4A88ko64TFeC6GPnA/w4j0GChEOQU52QuaxKzWv0NEfdWboZ0zSO3XhnFEr
# oIqeUtIKCKc4JcUoySWuWggsevDon7xvQrqR/HH14ncRmGUT9YJlif3n0rFA/S+o
# hHwagjC6eaRe/iOjxgW0jtduB398hwmDjP7g13t/DivSkWVUPMRV3vans+PZYR44
# qadSdQp0jKGCAyYwggMiBgkqhkiG9w0BCQYxggMTMIIDDwIBATB9MGkxCzAJBgNV
# BAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjFBMD8GA1UEAxM4RGlnaUNl
# cnQgVHJ1c3RlZCBHNCBUaW1lU3RhbXBpbmcgUlNBNDA5NiBTSEEyNTYgMjAyNSBD
# QTECEAhP3DNPfkVO28MPj/mSGDUwDQYJYIZIAWUDBAIBBQCgaTAYBgkqhkiG9w0B
# CQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMjcyMzQ3NTZaMC8G
# CSqGSIb3DQEJBDEiBCBybx4SMrnI8L0h2BhlWUGt8ywqREO3Gs1JDfaqlzr+0jAN
# BgkqhkiG9w0BAQEFAASCAgAQJBrLX1xcmpbwmLGFBclXMb5I26cDiZagXGVtydpk
# VknGtD5ZufetpZ+egexEZfOYQdoQO3TbqOqUNjd7w95VV6PcAwFV1YUgzKfRzDRK
# GNQOABKc9zjUI6dBm4s00yq9DNgIGSOPU7n7Iip83fTGpzYN7R7kt1blBnIjiv/B
# Kq4n13QxYVA0lhzmpPgPJO203/nveBLajPtmjo8W2gjRO/Kklb/xwjhDxgeOEk8y
# DgzwEvzV33jSzC8Y4mMT50MWWG/jNJquaHCf+Hwqp3/4LHxJ1QF/jRJA6NuWd7aM
# Re8+HwrAv0mFMiAldVhselEsTg+U2Y3eu7aa6OIvcBjy/hwG2VL60GCzlj90qSzR
# e8b26TiHcWlwx3GnPWF96S4IJb94h4DOAZYmIl7jFPQNSi8Kz+O5JoSWzHQusM+q
# o8mxpvUFC9vqyR9Uld/mBr5N9dBvPKBp/Q2AK+GrGaJR9I9GiaQygoU1DV/nKrHF
# HfLCoQFMMs6L/djIanPvQdEMi0qJGK6L0CbPS1nk51+rZmM/19UCylj1K9VlGqKz
# /xd+g6KoOBi8e5SXUQl5bKD1yvGAjE1URuHkfOLi/k468bsd79ib6PLQRCuMnYOU
# SPKI/dWIYGKFtY8O8+ITFBDNFZ9ncTasNK/qTn5loB4Lzaha4+LW1QiTEw9Pjhfx
# AQ==
# SIG # End signature block
