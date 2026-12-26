# Copyright (c) 2026 Anita Grbavac (Rajkidoka Software).
# OPEN-SOURCE LICENSE: Free to share, use, and modify/improve with attribution to Anita Grbavac (Rajkidoka Software). Commercial sale without prior written permission is prohibited.
# Copyright (c) 2026 Anita Grbavac (Rajkidoka Software) - Open Source (Free to share & modify, no commercial sale). Internal / personal use only.
Set-StrictMode -Version Latest; Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing
$Script:SecLeft = 1200
$F = New-Object System.Windows.Forms.Form; $F.Text = "Rajkidoka EyeGuard v1.0 (20-20-20 Rule)"; $F.Size = "760,380"; $F.StartPosition = "CenterScreen"; $F.BackColor = "#F0FDFA"; $F.Font = "Segoe UI,18"
$LblTime = New-Object System.Windows.Forms.Label; $LblTime.Text = "Next eye break in: 20:00 min"; $LblTime.Location = "28,45"; $LblTime.Size = "700,60"; $LblTime.Font = "Segoe UI,24,style=Bold"
$BtnTest = New-Object System.Windows.Forms.Button; $BtnTest.Text = "Test Break Now"; $BtnTest.Location = "28,135"; $BtnTest.Size = "240,54"
$LblFoot = New-Object System.Windows.Forms.Label; $LblFoot.Text = "Copyright (c) 2026 Anita Grbavac (Rajkidoka Software) - Open Source (Free to share & modify, no commercial sale)"; $LblFoot.Location = "28,285"; $LblFoot.AutoSize = $true; $LblFoot.Font = "Segoe UI,12"
$F.Controls.AddRange(@($LblTime, $BtnTest, $LblFoot))
function Show-EyeBreakPopup {
    [System.Media.SystemSounds]::Asterisk.Play()
    $P = New-Object System.Windows.Forms.Form; $P.Text = "EYE BREAK! (20 Seconds)"; $P.Size = "780,360"; $P.StartPosition = "CenterScreen"; $P.TopMost = $true; $P.BackColor = "#CCFBF1"; $P.Font = "Segoe UI,20,style=Bold"
    $Msg = New-Object System.Windows.Forms.Label; $Msg.Text = "Look at something 20 feet (6 m) away and blink gently!`r`n`r`nTime remaining: 20 sec"; $Msg.Location = "30,40"; $Msg.Size = "700,220"; $P.Controls.Add($Msg)
    $Script:BSec = 20; $BT = New-Object System.Windows.Forms.Timer; $BT.Interval = 1000
    $BT.Add_Tick({ $Script:BSec--; if ($Script:BSec -le 0) { $BT.Stop(); [System.Media.SystemSounds]::Exclamation.Play(); $P.Close() } else { $Msg.Text = "Look at something 20 feet (6 m) away and blink gently!`r`n`r`nTime remaining: $($Script:BSec) sec" } })
    $P.Add_Shown({ $P.Activate(); $BT.Start() }); [void]$P.ShowDialog(); $BT.Dispose(); $P.Dispose(); $Script:SecLeft = 1200
}
$MT = New-Object System.Windows.Forms.Timer; $MT.Interval = 1000
$MT.Add_Tick({ $Script:SecLeft--; if ($Script:SecLeft -le 0) { $MT.Stop(); Show-EyeBreakPopup; $MT.Start() }; $LblTime.Text = ("Next eye break in: {0:D2}:{1:D2} min" -f [int][math]::Floor($Script:SecLeft/60), ($Script:SecLeft%60)) })
$BtnTest.Add_Click({ $MT.Stop(); Show-EyeBreakPopup; $MT.Start() })
$F.Add_Shown({ $MT.Start() }); [void]$F.ShowDialog(); $MT.Stop(); $MT.Dispose()

