<#
PowerShell helper script to install Git & GitHub CLI, initialize the repo, and push to GitHub.
Run as: Right-click → Run with PowerShell, or open a PowerShell window and execute:

pwsh ./publish-to-github.ps1 -RepoName studybase

This script may prompt for interactive login (opens browser) during `gh auth login`.
#>
param(
  [string]$RepoName = "studybase",
  [switch]$Force
)

function Ensure-Tool {
  param($exe, $wingetId)
  $path = (Get-Command $exe -ErrorAction SilentlyContinue)
  if (-not $path) {
    Write-Host "$exe not found. Attempting to install via winget..."
    if (Get-Command winget -ErrorAction SilentlyContinue) {
      winget install --accept-package-agreements --accept-source-agreements --id $wingetId -e
    } else {
      Write-Error "winget not available. Please install $exe manually from its website and re-run the script."
      exit 1
    }
  } else {
    Write-Host "$exe found: $($path.Path)"
  }
}

# Ensure running from script folder
Push-Location (Split-Path -Path $MyInvocation.MyCommand.Path -Parent)

# Install Git and GH if missing
Ensure-Tool -exe git -wingetId Git.Git
Ensure-Tool -exe gh -wingetId GitHub.cli

# Initialize git repo if needed
if (-not (Test-Path -Path .git) -or $Force) {
  git init
  git add .
  # Commit only if there are staged changes
  $status = git status --porcelain
  if ($status) {
    git commit -m "Initial commit: Study Base website"
  } else {
    Write-Host "No changes to commit."
  }
  git branch -M main
} else {
  Write-Host ".git already exists. Skipping git init."
}

# Check GH auth
$auth = gh auth status 2>&1
if ($auth -match 'Logged in to') {
  Write-Host "gh is authenticated."
} else {
  Write-Host "gh not authenticated. Opening browser to authenticate..."
  gh auth login --web
}

# Create repo and push
try {
  gh repo create $RepoName --public --source=. --remote=origin --push --confirm
} catch {
  Write-Host "gh repo create failed or repo may already exist. Trying to set remote and push."
  $remotes = git remote
  if (-not ($remotes -match 'origin')) {
    # Attempt to set remote if repo exists
    $user = gh api user --jq .login
    if ($user) {
      $originUrl = "https://github.com/$user/$RepoName.git"
      git remote add origin $originUrl
      git push -u origin main
    } else {
      Write-Error "Unable to determine GitHub user. Ensure you are logged in with 'gh auth login'."
      exit 1
    }
  } else {
    git push -u origin main
  }
}

# Show repo URL
$repoInfo = gh repo view --json url,sshUrl --jq '.url'
if ($repoInfo) {
  Write-Host "Repository URL: $repoInfo"
  Write-Host "If GitHub Pages is not enabled automatically, open: Settings → Pages → Deploy from branch → Branch: main → Folder: / and Save."
} else {
  Write-Host "Unable to retrieve repo URL from gh. Check repository on GitHub manually."
}

Pop-Location
Write-Host "Script finished. If any interactive steps appeared, complete them in your browser."
