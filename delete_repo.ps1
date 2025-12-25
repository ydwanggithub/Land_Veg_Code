# GitHub 仓库删除脚本
# 使用方法: .\delete_repo.ps1 -Token "your_github_token" -Owner "ydwanggithub" -Repo "ECOINFO_CODE"

param(
    [Parameter(Mandatory=$true)]
    [string]$Token,
    
    [Parameter(Mandatory=$false)]
    [string]$Owner = "ydwanggithub",
    
    [Parameter(Mandatory=$false)]
    [string]$Repo = "ECOINFO_CODE"
)

$headers = @{
    "Authorization" = "token $Token"
    "Accept" = "application/vnd.github.v3+json"
}

$url = "https://api.github.com/repos/$Owner/$Repo"

Write-Host "正在删除仓库: $Owner/$Repo" -ForegroundColor Yellow

try {
    $response = Invoke-WebRequest -Uri $url -Method Delete -Headers $headers -UseBasicParsing
    Write-Host "仓库删除成功！" -ForegroundColor Green
} catch {
    if ($_.Exception.Response.StatusCode -eq 204) {
        Write-Host "仓库删除成功！" -ForegroundColor Green
    } elseif ($_.Exception.Response.StatusCode -eq 404) {
        Write-Host "错误: 仓库不存在或您没有访问权限" -ForegroundColor Red
    } elseif ($_.Exception.Response.StatusCode -eq 401) {
        Write-Host "错误: Token 无效或已过期" -ForegroundColor Red
    } else {
        Write-Host "错误: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "状态码: $($_.Exception.Response.StatusCode)" -ForegroundColor Red
    }
    exit 1
}

