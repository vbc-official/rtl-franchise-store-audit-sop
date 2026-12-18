<#
.SYNOPSIS
PowerShell runner for standalone skill repository rtl-franchise-store-audit-sop.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/rtl-franchise-store-audit-sop'
)

$ErrorActionPreference = 'Stop'
$SkillId = '224'
$SkillSlug = 'rtl-franchise-store-audit-sop'
$RepoUrl = 'https://github.com/vbc-official/rtl-franchise-store-audit-sop.git'

$RequiredInputs = @(
    @{ Field = 'Sổ tay tiêu chuẩn vận hành'; Detail = 'Các quy chuẩn về nhận diện thương hiệu, trưng bày, đồng phục, quy trình bán hàng, vệ sinh và bảo quản hàng hóa.' },
    @{ Field = 'Danh mục hàng hóa bắt buộc'; Detail = 'Danh sách sản phẩm/nguyên liệu bắt buộc nhập từ kho tổng (Core Items) và bảng giá bán niêm yết toàn hệ thống.' },
    @{ Field = 'Dữ liệu bán hàng & Nhập hàng'; Detail = 'Lịch sử nhập hàng từ kho tổng so sánh với doanh thu khai báo trên hệ thống POS của cửa hàng nhượng quyền.' },
    @{ Field = 'Hồ sơ pháp lý cửa hàng'; Detail = 'Giấy phép kinh doanh, giấy chứng nhận VSATTP, hồ sơ PCCC và nhật ký đào tạo nhân viên.' }
)
$Checklist = @(
    'Bảng chấm điểm Franchise Store Audit (QSC & Compliance) kèm danh sách Lỗi Điểm liệt.',
    'Quy trình SOP thực hiện Audit (Pre-audit -> On-site -> Chốt biên bản -> Theo dõi CAP).',
    'Mẫu Biên bản kiểm tra cửa hàng và Kế hoạch hành động khắc phục (CAP).',
    'Bảng phân tích đối chiếu doanh thu POS với sản lượng nhập hàng từ kho tổng phát hiện hàng ngoài luồng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kiểm tra tuân thủ tiêu chuẩn vận hành tại các cửa hàng nhượng quyền'
            Category = 'Bán lẻ, POS, Kho vận & Chuỗi cung ứng'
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
