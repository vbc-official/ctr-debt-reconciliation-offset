<#
.SYNOPSIS
PowerShell runner for standalone skill repository ctr-debt-reconciliation-offset.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ctr-debt-reconciliation-offset'
)

$ErrorActionPreference = 'Stop'
$SkillId = '119'
$SkillSlug = 'ctr-debt-reconciliation-offset'
$RepoUrl = 'https://github.com/vbc-official/ctr-debt-reconciliation-offset.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin các Bên liên quan'; Detail = 'Tên pháp nhân, MST, người đại diện ký xác nhận (2 bên hoặc 3 bên A-B-C).' },
    @{ Field = 'Kỳ đối chiếu & Chi tiết hóa đơn'; Detail = 'Số dư đầu kỳ, phát sinh tăng (số hóa đơn, ngày, số tiền), phát sinh giảm (chứng từ thanh toán), số dư cuối kỳ.' },
    @{ Field = 'Phân loại nợ quá hạn'; Detail = 'Số tiền trong hạn, số tiền quá hạn thanh toán và số ngày quá hạn (nếu có).' },
    @{ Field = 'Cơ chế bù trừ (nếu bù trừ 2/3 bên)'; Detail = 'Các hóa đơn/hợp đồng đem ra bù trừ, số tiền bù trừ và phần chênh lệch còn lại phải thanh toán bằng chuyển khoản.' },
    @{ Field = 'Cam kết lộ trình trả nợ'; Detail = 'Ngày cam kết thanh toán phần nợ còn lại (nếu là đối chiếu nợ quá hạn).' }
)
$Checklist = @(
    'Biên bản đối chiếu công nợ chi tiết theo hóa đơn, có điều khoản thừa nhận nợ chuẩn BLDS 2015.',
    'Thỏa thuận bù trừ công nợ 2 bên hoặc 3 bên đầy đủ căn cứ hóa đơn và số tiền bù trừ.',
    'Quy định thanh toán chuyển khoản phần chênh lệch đảm bảo điều kiện khấu trừ thuế GTGT.',
    'Checklist thẩm quyền người ký và lưu trữ chứng từ kế toán.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập Biên bản đối chiếu công nợ và thỏa thuận bù trừ công nợ 3 bên'
            Category = 'Hợp đồng B2B & Hành chính Nghị định 30/2020'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
