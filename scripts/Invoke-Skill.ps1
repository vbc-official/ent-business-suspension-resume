<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-business-suspension-resume.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-business-suspension-resume'
)

$ErrorActionPreference = 'Stop'
$SkillId = '014'
$SkillSlug = 'ent-business-suspension-resume'
$RepoUrl = 'https://github.com/vbc-official/ent-business-suspension-resume.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin doanh nghiệp'; Detail = 'Mã số doanh nghiệp, tên công ty, danh sách chi nhánh/VPĐD/địa điểm kinh doanh trực thuộc (nếu có).' },
    @{ Field = 'Thời gian dự kiến'; Detail = 'Ngày bắt đầu tạm ngừng, ngày kết thúc dự kiến (tối đa 01 năm cho mỗi lần thông báo) hoặc ngày hoạt động trở lại trước hạn.' },
    @{ Field = 'Tình trạng thuế & hóa đơn'; Detail = 'Tình trạng hoàn thành tờ khai thuế kỳ hiện tại, nợ thuế (nếu có) và hóa đơn chưa sử dụng.' },
    @{ Field = 'Tình trạng lao động & BHXH'; Detail = 'Số lượng lao động đang đóng BHXH để làm thủ tục báo giảm lao động trước khi tạm ngừng.' }
)
$Checklist = @(
    'Thông báo tạm ngừng kinh doanh hoặc Thông báo hoạt động trở lại trước thời hạn.',
    'Nghị quyết/Quyết định và Biên bản họp của Chủ sở hữu / HĐTV / HĐQT.',
    'Checklist hoàn tất nghĩa vụ thuế, báo giảm BHXH và khóa sử dụng hóa đơn trong thời gian tạm ngừng.',
    'Lịch nhắc thời điểm hết hạn tạm ngừng để gia hạn hoặc khôi phục hoạt động.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thủ tục tạm ngừng kinh doanh và hoạt động trở lại trước hạn'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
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
