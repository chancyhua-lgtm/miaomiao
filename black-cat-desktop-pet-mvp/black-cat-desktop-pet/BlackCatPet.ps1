Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$assetDir = Join-Path $root "assets"
$frameSize = [System.Windows.Size]::new(240, 200)

function Load-Frames([string]$prefix) {
    $frames = @()
    0..7 | ForEach-Object {
        $path = Join-Path $assetDir "$prefix-$_.png"
        $bitmap = [System.Windows.Media.Imaging.BitmapImage]::new()
        $bitmap.BeginInit()
        $bitmap.CacheOption = [System.Windows.Media.Imaging.BitmapCacheOption]::OnLoad
        $bitmap.UriSource = [Uri]::new($path)
        $bitmap.EndInit()
        $bitmap.Freeze()
        $frames += $bitmap
    }
    return $frames
}

$walkFrames = Load-Frames "walk"
$rollFrames = Load-Frames "roll"
$workArea = [System.Windows.SystemParameters]::WorkArea
$random = [Random]::new()

$window = [System.Windows.Window]::new()
$window.Width = $frameSize.Width
$window.Height = $frameSize.Height
$window.Left = [Math]::Max($workArea.Left, $workArea.Right - 360)
$window.Top = $workArea.Bottom - $window.Height
$window.WindowStyle = [System.Windows.WindowStyle]::None
$window.ResizeMode = [System.Windows.ResizeMode]::NoResize
$window.AllowsTransparency = $true
$window.Background = [System.Windows.Media.Brushes]::Transparent
$window.Topmost = $true
$window.ShowInTaskbar = $false

$image = [System.Windows.Controls.Image]::new()
$image.Width = $window.Width
$image.Height = $window.Height
$image.Stretch = [System.Windows.Media.Stretch]::None
$window.Content = $image

$state = "walk"
$frame = 0
$direction = -1
$paused = $false
$rollLoops = 0
$nextRoll = [DateTime]::Now.AddSeconds($random.Next(7, 14))

function Set-Direction {
    $scale = [System.Windows.Media.ScaleTransform]::new($direction, 1)
    $scale.CenterX = $window.Width / 2
    $image.RenderTransform = $scale
}

function Start-Roll {
    $script:state = "roll"
    $script:frame = 0
    $script:rollLoops = 0
}

Set-Direction
$image.Source = $walkFrames[0]

$menu = [System.Windows.Controls.ContextMenu]::new()
$pauseItem = [System.Windows.Controls.MenuItem]::new()
$pauseItem.Header = "暂停"
$rollItem = [System.Windows.Controls.MenuItem]::new()
$rollItem.Header = "打个滚"
$exitItem = [System.Windows.Controls.MenuItem]::new()
$exitItem.Header = "退出"
$menu.Items.Add($pauseItem) | Out-Null
$menu.Items.Add($rollItem) | Out-Null
$menu.Items.Add([System.Windows.Controls.Separator]::new()) | Out-Null
$menu.Items.Add($exitItem) | Out-Null
$image.ContextMenu = $menu

$pauseItem.Add_Click({
    $script:paused = -not $script:paused
    $pauseItem.Header = if ($script:paused) { "继续" } else { "暂停" }
})
$rollItem.Add_Click({ if (-not $script:paused) { Start-Roll } })
$exitItem.Add_Click({ $window.Close() })
$image.Add_MouseLeftButtonDown({ $window.DragMove() })

$animationTimer = [System.Windows.Threading.DispatcherTimer]::new()
$animationTimer.Interval = [TimeSpan]::FromMilliseconds(105)
$animationTimer.Add_Tick({
    if ($script:paused) { return }

    if ($script:state -eq "walk") {
        $script:frame = ($script:frame + 1) % $walkFrames.Count
        $image.Source = $walkFrames[$script:frame]
        if ([DateTime]::Now -ge $script:nextRoll) { Start-Roll }
    } else {
        $image.Source = $rollFrames[$script:frame]
        $script:frame++
        if ($script:frame -ge $rollFrames.Count) {
            $script:frame = 0
            $script:rollLoops++
            if ($script:rollLoops -ge 1) {
                $script:state = "walk"
                $script:nextRoll = [DateTime]::Now.AddSeconds($random.Next(8, 17))
            }
        }
    }
})

$movementTimer = [System.Windows.Threading.DispatcherTimer]::new()
$movementTimer.Interval = [TimeSpan]::FromMilliseconds(28)
$movementTimer.Add_Tick({
    if ($script:paused -or $script:state -ne "walk") { return }

    $window.Left += 2.2 * $script:direction
    if ($window.Left -le $workArea.Left) {
        $window.Left = $workArea.Left
        $script:direction = 1
        Set-Direction
    } elseif ($window.Left + $window.Width -ge $workArea.Right) {
        $window.Left = $workArea.Right - $window.Width
        $script:direction = -1
        Set-Direction
    }
})

$window.Add_Closed({
    $animationTimer.Stop()
    $movementTimer.Stop()
})
$animationTimer.Start()
$movementTimer.Start()
$window.ShowDialog() | Out-Null
