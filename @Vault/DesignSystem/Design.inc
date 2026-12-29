; ============================================================================
;  MONOCHROME NOCTURNE - Shared Rainmeter Design System
;  Used by the standalone Nocturne suite: Visualizer, Disks, Recycle Bin, Clock.
; ============================================================================
;  Edit colors, fonts and behavior here; every widget updates on skin refresh.
;  Variables are RGB triples (no alpha). Add an alpha after the variable when
;  a meter/shape needs transparency, e.g. Fill Color #ColorBg2#,#PanelAlpha#.
; ============================================================================

[Variables]

; ---- Color palette ---------------------------------------------------------
; Main background (black)
ColorBg=16,33,43
; Secondary surface (transparent)
ColorBg2=22,46,59
; Primary accent (light chrome)
ColorAccent=101,233,255
; Secondary accent (mid grey)
ColorAccentDeep=130,183,255
; Highlight (near white)
ColorHighlight=204,247,255
; Secondary highlight (soft silver)
ColorPink=156,212,242
; Primary text (off-white)
ColorText=235,248,255
; Secondary text
ColorTextDim=147,177,192
; Progress-bar track / subtle lines
ColorTrack=42,67,80
; Interactive hover state
ColorHover=180,242,255
; Low-space warning / error accents
ColorWarning=255,196,107
ColorError=255,111,130
; Active shared theme name and optional glow strength
ThemeName=Arctic Signal
GlowIntensity=62
ProfileName=Balanced
ModeName=Classic

; ---- Quantized classic bar gradient (bottom -> top) ------------------------
; Matches the original deep -> accent (.45) -> highlight (.82) -> white (1.0)
; gradient as six cheap solid bands.
GradColor1=122,197,255
GradColor2=106,225,255
GradColor3=150,240,255
GradColor4=218,248,253
GradColor5=247,247,247
GradColor6=250,250,250

; ---- Typography ------------------------------------------------------------
; Quicksand is bundled under Nocturne\@Resources\Fonts (SIL OFL 1.1).
WidgetFont=Quicksand
ClockBodyFont=Quicksand
BinInfoFont=Quicksand

; ---- Shared surface language ----------------------------------------------
; Fully transparent surfaces (no widget backgrounds)
PanelAlpha=0
PanelRadius=12

; ---- Player -----------------------------------------------------------------
; Rainmeter 5.0+ native NowPlaying measure. "Windows" follows the current
; Windows media session (Spotify, modern WMP, browser media sessions, etc.).
; Change to WMP, AIMP, Winamp, CAD, iTunes, WLM only if you use a legacy player.
PlayerName=Windows
PlayerUpdateMs=500

; ---- System panel -----------------------------------------------------------
SystemUpdateMs=1000

; ---- Weather (Open-Meteo) ---------------------------------------------------
; Display name is user-supplied; only latitude/longitude drive the request.
WeatherLocationName=Karachi
WeatherLatitude=24.8607
WeatherLongitude=67.0011
; Open-Meteo temperature_unit: celsius or fahrenheit
WeatherTemperatureUnit=celsius
WeatherTempUnitLabel=°C
; Open-Meteo wind_speed_unit: kmh, mph, ms, kn
WeatherWindSpeedUnit=kmh
WeatherWindUnitLabel=km/h
WeatherForecastDays=3
; 20 minutes = 1200 seconds. Keep WeatherUpdateRate = WeatherRefreshMinutes * 60
; because the skin Update is 1000 ms and the WebParser parent uses UpdateDivider=1.
WeatherRefreshMinutes=20
WeatherUpdateRate=1200

; ---- Visualizer geometry / behavior ----------------------------------------
; Native Rainmeter AudioLevel is used (no external plugins).
; Changing VizBarWidth / VizBarGap requires keeping VizBarPitch equal to
; VizBarWidth + VizBarGap. The menu's 64 / 96 bar buttons update these
; geometry values together so the active bars stay centred in VizWindowW.
; 96 bars: 95 * 8 + 5 = 765; (850 - 765) / 2 = 42.5.
; 64 bars: 63 * 11 + 6 = 699; (850 - 699) / 2 = 75.5.
; 128 bars: 127 * 6 + 4 = 766; (850 - 766) / 2 = 42.
VizWindowW=850
VizWindowH=288
VizBaseY=214
VizMaxHeight=172
VizBarWidth=4
VizBarGap=2
VizBarPitch=6
VizBarStartX=42
VizBarRadius=2
VizGlowPad=4
VizReflectionRatio=0.36
VizReflectionGap=6
VizPeakRadius=1.5
VizBands=128
; 1 hides extra bar meters; menu band buttons update these with VizBands.
VizHide64=1
VizHide96=1
VizHideBase=0
VizHideDot=1
VizHideRadial=1
VizHideBaseline=0
VizIdleAlpha=190
; Only the active alternate mode include is loaded (reduces idle shape cost).
VizModeInclude=Classic.inc
; Separate radial geometry/values (independent of classic bar geometry).
ClassicBands=128
; Number of solid color slices blended per Classic bar (6 = smoother gradient, ~1024 shapes at 128 bars).
ClassicGradientSteps=6
RadialPreset=Smooth
RadialBarCount=96
RadialInnerRadius=66
RadialBarWidth=4
; Solid color slices blended along each Radial bar (2-12; 6 = smooth, low CPU).
RadialGradientSteps=6
RadialMinLength=10
RadialMaxLength=48
RadialMirrorRatio=0.55
RadialEndpointDiameter=3
RadialRotation=0
RadialCenterCircle=1
VizHideClassicUI=0
VizHideRadialUI=1
VizHidePresetUI=1
VizSmooth=4.5

; AudioLevel FFT tuning defaults for the Classic visualizer.
; These defaults favour a responsive 30 FPS update without excess CPU cost.
VizFFTSize=1024
VizFFTOverlap=512
VizAttack=70
VizDecay=100
VizFreqMin=100
VizFreqMax=16500
VizSensitivity=35

; Bars drop quickly; peak dots glide down more slowly.
VizPeakFall=0.0053
VizIdlePeakFall=0.023
; Negative threshold keeps peak dots visible at rest on the baseline.
VizPeakThreshold=-1
VizAudioThreshold=0.001

; Visualizer update rate (milliseconds): fixed active rate avoids AudioLevel
; falling back to the 200ms idle polling path before an audio session starts.
; 30 FPS target (1000 / 30 ≈ 33 ms); high-frequency updates stay isolated to visualizer.
VizActiveUpdate=33
VizIdleUpdate=200
; Saved tuning per display mode (switching modes restores these).
ClassicFFTSize=1024
ClassicFFTOverlap=512
ClassicAttack=70
ClassicDecay=100
ClassicSmooth=4.5
ClassicSensitivity=35
ClassicActiveUpdate=33
ClassicPeakFall=0.0053
ClassicIdlePeakFall=0.023
ClassicFreqMin=100
ClassicFreqMax=16500
RadialFFTSize=1024
RadialFFTOverlap=512
RadialAttack=60
RadialDecay=170
RadialSmooth=8
RadialSensitivity=42
RadialActiveUpdate=33
RadialPeakFall=0.0135
RadialIdlePeakFall=0.0525
RadialFreqMin=100
RadialFreqMax=16500

; ---- Disk / clock experience settings --------------------------------------
DiskShowCount=5
DiskPanelH=214
DiskHide2=0
DiskHide3=0
DiskHide4=0
DiskHide5=0
DiskWarnPct=85
DiskUpdateSeconds=10
ClockShowSeconds=0
ClockUpdateMs=60000
ClockUse24Hour=1
ClockTimeSize=14
ClockDaySize=30
ClockDateSize=13.5
ClockDateFormat=%d  %B,  %Y.
; Set to :%S to show seconds on the clock.
ClockSecondsSuffix=

C64Attack=90
C64Decay=170
C64Smooth=4.5
C64Sensitivity=42
C64ActiveUpdate=33
C64PeakFall=0.0053
C64IdlePeakFall=0.023
C64FreqMin=100
C64FFTSize=1024
C64FreqMax=16500
C96Decay=170
C64BarWidth=6
C96Sensitivity=42
C64BarGap=5
C96PeakRadius=1.6
C64BarPitch=11
C96BarRadius=2.5
C64BarStartX=75.5
C96PeakFall=0.015
C64BarRadius=3
C96BarPitch=8
C64PeakRadius=1.8
C96FreqMin=100
C96BarWidth=5
C96FFTSize=1024
C96FFTOverlap=512
C96Attack=70
C96Smooth=6
C96ActiveUpdate=33
C96PeakFall=0.0053
C96IdlePeakFall=0.023
C96FreqMax=16500
C96BarGap=3
C96BarStartX=42.5
C64FFTOverlap=512
C128PeakRadius=1.5
C128FreqMax=16500
C128FFTSize=1024
C128FFTOverlap=512
C128Attack=70
C128Decay=100
C128Smooth=4.5
C128Sensitivity=35
C128ActiveUpdate=33
C128PeakFall=0.0053
C128IdlePeakFall=0.023
C128FreqMin=100
C128BarWidth=4
C128BarGap=2
C128BarPitch=6
C128BarStartX=42
C128BarRadius=2