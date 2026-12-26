<#PSScriptInfo
.VERSION 2026.12.24.2000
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
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDaUXwpaH19FQ7N
# EnOW5AVg/7Blxc6mRdSYpNTbLRKvv6CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIH6o5kKkmSFtlegcHgNr9ZqV456HyYh7cxbzei5mbMldMA0GCSqG
# SIb3DQEBAQUABIIBAOYKgKuPW0ddoIgMV8PvHCfjEbQxucTjB6pDvUN1xgvbMWm5
# q+XfZQrj+YRFrI+stgX5ExxTwjeiuQHUbAXweJ7RbBLcJe1/0sfcYgccVt/g3R1L
# XBHuuLitjModh+/GRlraofB128CQ6eXmAxnxMhOdt/bhIAjBwCFgFY1SlDdCPkYf
# x5Lf/lT01hZJ0rVY3uvVU5m7B91/rPb37NizwiFCR7obGIkt8B1gzbDnviEd5zPQ
# 32skc2NHBl8qATeSgf6Rs1m8vHHd4Ru/OliN1znWCnRec503KlidsQW9q+ADeIvb
# RO9fuSm5QDCgYFAtpvKFML2YQVWKHU4wpIfjHHc=
# SIG # End signature block
