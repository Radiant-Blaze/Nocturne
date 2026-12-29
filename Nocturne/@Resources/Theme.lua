-- Nocturne shared theme engine
-- Writes the active palette into @Vault\DesignSystem\Design.inc and refreshes
-- every widget in the Nocturne group. No external dependencies.


local themes = {
  classic = {
    label='Classic', bg='0,0,0', bg2='0,0,0', accent='235,235,235', deep='150,150,150',
    highlight='250,250,250', pink='200,200,200', text='245,245,245', dim='150,150,150',
    track='55,55,55', hover='255,255,255', warning='255,176,80', error='255,92,112', glow='50'
  },
  midnight = {
    label='Midnight Violet', bg='23,20,38', bg2='33,28,56', accent='185,155,255', deep='129,114,255',
    highlight='226,214,255', pink='197,170,255', text='246,243,255', dim='171,162,198',
    track='53,47,81', hover='214,198,255', warning='255,184,107', error='255,107,138', glow='65'
  },
  arctic = {
    label='Arctic Signal', bg='16,33,43', bg2='22,46,59', accent='101,233,255', deep='130,183,255',
    highlight='204,247,255', pink='156,212,242', text='235,248,255', dim='147,177,192',
    track='42,67,80', hover='180,242,255', warning='255,196,107', error='255,111,130', glow='62'
  },
  sakura = {
    label='Sakura Dusk', bg='36,21,33', bg2='49,29,45', accent='255,159,205', deep='187,164,255',
    highlight='255,222,239', pink='231,184,224', text='255,243,250', dim='190,163,181',
    track='76,49,68', hover='255,208,232', warning='255,190,112', error='255,105,132', glow='64'
  },
  amber = {
    label='Solar Amber', bg='33,24,15', bg2='48,35,21', accent='255,193,106', deep='255,128,92',
    highlight='255,232,197', pink='242,190,155', text='255,246,232', dim='190,169,145',
    track='77,58,38', hover='255,217,164', warning='255,212,110', error='255,108,95', glow='60'
  },
  terminal = {
    label='Terminal Green', bg='16,29,23', bg2='22,43,34', accent='133,235,161', deep='69,201,138',
    highlight='209,255,224', pink='148,225,178', text='232,255,240', dim='145,179,157',
    track='41,66,52', hover='186,250,205', warning='255,202,108', error='255,112,125', glow='55'
  },
  oled = {
    label='OLED Mono', bg='9,9,9', bg2='16,16,16', accent='240,240,240', deep='153,153,153',
    highlight='255,255,255', pink='204,204,204', text='246,246,246', dim='168,168,168',
    track='54,54,54', hover='255,255,255', warning='255,190,110', error='255,105,120', glow='48'
  },
  synthwave = {
    label='Synthwave Pulse', bg='33,19,45', bg2='48,27,67', accent='255,101,173', deep='146,112,255',
    highlight='255,213,235', pink='224,166,245', text='255,242,252', dim='186,158,202',
    track='74,43,95', hover='255,168,210', warning='255,190,110', error='255,93,118', glow='75'
  },
  aurora = {
    label='Aurora Drift', bg='16,30,40', bg2='24,44,58', accent='117,235,209', deep='166,154,255',
    highlight='212,255,246', pink='164,218,228', text='235,250,253', dim='147,179,190',
    track='43,67,80', hover='186,247,235', warning='255,198,110', error='255,110,130', glow='66'
  }
}

local function path()
  local sp = SKIN:GetVariable('SKINSPATH')
  if sp and sp ~= '' then
    if sp:sub(-1) ~= '\\' then sp = sp .. '\\' end
    return sp .. '@Vault\\DesignSystem\\Design.inc'
  end
  local cur = SKIN:GetVariable('CURRENTPATH')
  if cur and cur ~= '' then
    return cur .. '..\\..\\@Vault\\DesignSystem\\Design.inc'
  end
  return '.\\@Vault\\DesignSystem\\Design.inc'
end

local ensureClassic

local function writeMap(values, opts)
  opts = opts or {}
  local file = path()
  local fh = io.open(file, 'r')
  if not fh then return end
  local content = fh:read('*a'); fh:close()
  local out = {}
  local found = {}
  for line in (content..'\n'):gmatch('(.-)\n') do
    local key = line:match('^(%w+)=')
    if key and values[key] ~= nil and not found[key] then
      table.insert(out, key .. '=' .. tostring(values[key]))
      found[key] = true
    else
      table.insert(out, line)
    end
  end
  for key,val in pairs(values) do
    if not found[key] then
      table.insert(out, key .. '=' .. tostring(val))
    end
  end
  local fw = io.open(file, 'w')
  if fw then fw:write(table.concat(out, '\n')); fw:close() end
  if ensureClassic then ensureClassic() end
  if not opts.skipRefresh then SKIN:Bang('!RefreshGroup', 'Nocturne') end
  -- Weather is intentionally not in the Nocturne refresh group: push palette
  -- changes to its loaded skin so its WebParser parent is never refetched.
  local weatherKeys = {'ColorBg','ColorBg2','ColorAccent','ColorAccentDeep','ColorHighlight',
    'ColorPink','ColorText','ColorTextDim','ColorTrack','ColorHover','ColorWarning','ColorError'}
  local cfg = 'Nocturne\\Weather'
  local anyWeather = false
  for _,k in ipairs(weatherKeys) do
    if values[k] ~= nil then
      SKIN:Bang('!SetVariable', k, tostring(values[k]), cfg)
      anyWeather = true
    end
  end
  if anyWeather then
    if values.ColorAccent ~= nil then
      SKIN:Bang('!SetVariable', 'WeatherStatusColor', tostring(values.ColorAccent), cfg)
    end
    SKIN:Bang('!UpdateMeterGroup', 'WeatherMeters', cfg)
    SKIN:Bang('!Redraw', cfg)
  end
end

local function writeVars(values)
  writeMap(values)
end

function ApplyTheme(name)
  local t = themes[string.lower(name)]
  if not t then return end
  writeMap({
    ColorBg=t.bg, ColorBg2=t.bg2, ColorAccent=t.accent, ColorAccentDeep=t.deep,
    ColorHighlight=t.highlight, ColorPink=t.pink, ColorText=t.text, ColorTextDim=t.dim,
    ColorTrack=t.track, ColorHover=t.hover, ColorWarning=t.warning, ColorError=t.error,
    GlowIntensity=t.glow, ThemeName=t.label, PanelAlpha='0'
  })
end

local function mix(a, b, pct)
  local out = {}
  for i=1,3 do
    out[i] = math.floor(a[i] * (1-pct) + b[i] * pct + 0.5)
  end
  return table.concat(out, ',')
end

local function parseColor(v)
  v = tostring(v or ''):gsub('#',''):gsub('%s','')
  if v:find(',') then
    local r,g,b = v:match('^(%d+),(%d+),(%d+)$')
    if not r then return nil end
    return {tonumber(r), tonumber(g), tonumber(b)}
  end
  if #v == 6 then
    local r,g,b = v:match('^(%x%x)(%x%x)(%x%x)$')
    if not r then return nil end
    return {tonumber(r,16), tonumber(g,16), tonumber(b,16)}
  end
  return nil
end

function SetRole(key, value)
  local allowed = {ColorBg=true, ColorBg2=true, ColorAccent=true, ColorAccentDeep=true,
    ColorHighlight=true, ColorPink=true, ColorText=true, ColorTextDim=true, ColorTrack=true, ColorHover=true}
  if not allowed[key] or value == nil or tostring(value) == '' then return end
  writeMap({[key] = tostring(value)})
end

function EnsureClassicAssets()
  if ensureClassic then ensureClassic() end
end

function SetBackground(value)
  if value == nil or tostring(value) == '' then return end
  writeMap({ColorBg2 = tostring(value), ColorBg = tostring(value)})
end

function SetAccent(value)
  local c = parseColor(value)
  if not c then return end
  local deep = {}
  local highlight = mix(c, {255,255,255}, 0.35)
  local hover = mix(c, {255,255,255}, 0.22)
  for i=1,3 do deep[i] = math.max(0, math.floor(c[i]*0.74 + 0.5)) end
  writeVars({
    ColorAccent=table.concat(c, ','),
    ColorAccentDeep=table.concat(deep, ','),
    ColorHighlight=highlight,
    ColorPink=hover,
    ColorHover=hover,
    ThemeName='Custom Accent'
  })
end

local profiles = {
  eco = {
    VizBands='64', VizBarWidth='6', VizBarGap='5', VizBarPitch='11', VizBarStartX='75.5',
    VizBarRadius='3', VizPeakRadius='1.8', VizHide64='1', VizHide96='1', VizSmooth='6',
    VizFFTSize='512', VizFFTOverlap='256', VizAttack='100', VizDecay='160',
    VizSensitivity='40', VizActiveUpdate='48', VizIdleUpdate='250', ProfileName='Eco'
  },
  balanced = {
    VizBands='96', VizBarWidth='5', VizBarGap='3', VizBarPitch='8', VizBarStartX='42.5',
    VizBarRadius='2.5', VizPeakRadius='1.6', VizHide64='0', VizHide96='1', VizSmooth='6',
    VizFFTSize='1024', VizFFTOverlap='512', VizAttack='140', VizDecay='220',
    VizSensitivity='42', VizActiveUpdate='32', VizIdleUpdate='200', ProfileName='Balanced'
  },
  high = {
    VizBands='128', VizBarWidth='4', VizBarGap='2', VizBarPitch='6', VizBarStartX='42',
    VizBarRadius='2', VizPeakRadius='1.5', VizHide64='0', VizHide96='0', VizSmooth='6',
    VizFFTSize='1024', VizFFTOverlap='512', VizAttack='140', VizDecay='220',
    VizSensitivity='40', VizActiveUpdate='32', VizIdleUpdate='200', ProfileName='High Detail'
  }
}

function ApplyProfile(name)
  local p = profiles[string.lower(name)]
  if not p then return end
  writeMap(p)
end

local function readFileValue(key, default)
  local fh = io.open(path(), 'r')
  if not fh then return default end
  local content = fh:read('*a'); fh:close()
  local v = content:match('\n' .. key .. '=([^\r\n]+)')
  return v or default
end

local tuningKeys = {
  'VizFFTSize','VizFFTOverlap','VizAttack','VizDecay','VizSmooth',
  'VizSensitivity','VizActiveUpdate','VizPeakFall','VizIdlePeakFall',
  'VizFreqMin','VizFreqMax'
}

local classicGeomKeys = {
  {'VizBarWidth','BarWidth'}, {'VizBarGap','BarGap'}, {'VizBarPitch','BarPitch'},
  {'VizBarStartX','BarStartX'}, {'VizBarRadius','BarRadius'}, {'VizPeakRadius','PeakRadius'}
}

local radialGeomKeys = {
  {'RadialInnerRadius','InnerRadius'}, {'RadialBarWidth','BarWidth'},
  {'RadialMinLength','MinLength'}, {'RadialMaxLength','MaxLength'},
  {'RadialMirrorRatio','MirrorRatio'}, {'RadialEndpointDiameter','EndpointDiameter'},
  {'RadialRotation','Rotation'}, {'RadialCenterCircle','CenterCircle'}
}

local function currentSlotPrefix()
  local mode = readFileValue('ModeName', 'Classic')
  if mode == 'Radial' then
    return 'R' .. readFileValue('RadialBarCount', '48')
  end
  return 'C' .. readFileValue('ClassicBands', '128')
end

local function saveSlot(prefix, values)
  for _,k in ipairs(tuningKeys) do
    values[prefix .. k:sub(4)] = readFileValue(k, '')
  end
  local mode = readFileValue('ModeName', 'Classic')
  if mode == 'Radial' then
    for _,pair in ipairs(radialGeomKeys) do
      values[prefix .. pair[2]] = readFileValue(pair[1], '')
    end
    values[prefix .. 'Preset'] = readFileValue('RadialPreset', 'Smooth')
  else
    for _,pair in ipairs(classicGeomKeys) do
      values[prefix .. pair[2]] = readFileValue(pair[1], '')
    end
  end
end

local function loadSlot(prefix, isRadial, values)
  if readFileValue(prefix .. 'FFTSize', '') == '' then return false end
  for _,k in ipairs(tuningKeys) do
    local v = readFileValue(prefix .. k:sub(4), '')
    if v ~= '' then values[k] = v end
  end
  if isRadial then
    for _,pair in ipairs(radialGeomKeys) do
      local v = readFileValue(prefix .. pair[2], '')
      if v ~= '' then values[pair[1]] = v end
    end
    local pr = readFileValue(prefix .. 'Preset', '')
    if pr ~= '' then values.RadialPreset = pr end
  else
    for _,pair in ipairs(classicGeomKeys) do
      local v = readFileValue(prefix .. pair[2], '')
      if v ~= '' then values[pair[1]] = v end
    end
  end
  return true
end

function SetTuning(key, value)
  local allowed = false
  for _,k in ipairs(tuningKeys) do if k == key then allowed = true break end end
  if not allowed then return end
  local mode = readFileValue('ModeName', 'Classic')
  local short = key:sub(4)
  local values = { [key] = tostring(value) }
  if mode == 'Radial' then
    values['Radial' .. short] = tostring(value)
  else
    values['Classic' .. short] = tostring(value)
  end
  values[currentSlotPrefix() .. short] = tostring(value)
  writeMap(values)
end

local function mixRgb(a, b, pct)
  return {
    math.floor(a[1] * (1 - pct) + b[1] * pct + 0.5),
    math.floor(a[2] * (1 - pct) + b[2] * pct + 0.5),
    math.floor(a[3] * (1 - pct) + b[3] * pct + 0.5)
  }
end

local function gradientColorAt(t, deep, accent, hi)
  -- Smooth dynamic gradient: deep at bottom -> accent midpoint -> highlight at top.
  if t <= 0.5 then return mixRgb(deep, accent, t * 2)
  else return mixRgb(accent, hi, (t - 0.5) * 2) end
end

ensureClassic = function()
  local root = path():gsub('@Vault.*$', '')
  local file = root .. 'Nocturne\\Visualizer\\Classic.inc'
  local count = math.max(8, tonumber(readFileValue('ClassicBands', '128')) or 128)
  local bw = tonumber(readFileValue('VizBarWidth', '4')) or 4
  local pitch = tonumber(readFileValue('VizBarPitch', '6')) or 6
  local startx = tonumber(readFileValue('VizBarStartX', '42')) or 42
  local basey = tonumber(readFileValue('VizBaseY', '214')) or 214
  local maxh = tonumber(readFileValue('VizMaxHeight', '172')) or 172
  local radius = tonumber(readFileValue('VizBarRadius', '2')) or 2
  local pk = tonumber(readFileValue('VizPeakRadius', '1.5')) or 1.5
  local steps = math.max(2, math.min(12, tonumber(readFileValue('ClassicGradientSteps', '6')) or 6))
  local deepC = parseColor(readFileValue('ColorAccentDeep', '130,183,255')) or {130,183,255}
  local accentC = parseColor(readFileValue('ColorAccent', '101,233,255')) or {101,233,255}
  local hiC = parseColor(readFileValue('ColorHighlight', '204,247,255')) or {204,247,255}
  local shapes = {}
  local n = 1
  local function addShape(s)
    local key = (n == 1) and 'Shape=' or ('Shape' .. n .. '=')
    shapes[#shapes+1] = key .. s
    n = n + 1
  end
  local smooth128 = (count == 128)
  local function bandExpr(i, bare)
    local cur = string.format('Clamp(%sMeasureBand%02d%s,0,1)', bare and '' or '[', i, bare and '' or ']')
    if not smooth128 then return cur end
    local left = string.format('Clamp(%sMeasureBand%02d%s,0,1)', bare and '' or '[', math.max(0, i-1), bare and '' or ']')
    local right = string.format('Clamp(%sMeasureBand%02d%s,0,1)', bare and '' or '[', math.min(count-1, i+1), bare and '' or ']')
    if i == 0 then return string.format('((3*%s+%s)/4)', cur, right) end
    if i == count-1 then return string.format('((%s+3*%s)/4)', left, cur) end
    return string.format('((%s+2*%s+%s)/4)', left, cur, right)
  end
  local function peakExpr(i, bare)
    local cur = string.format('Clamp(%sMeasurePeak%02d%s,0,1)', bare and '' or '[', i, bare and '' or ']')
    if not smooth128 then return cur end
    local left = string.format('Clamp(%sMeasurePeak%02d%s,0,1)', bare and '' or '[', math.max(0, i-1), bare and '' or ']')
    local right = string.format('Clamp(%sMeasurePeak%02d%s,0,1)', bare and '' or '[', math.min(count-1, i+1), bare and '' or ']')
    if i == 0 then return string.format('((3*%s+%s)/4)', cur, right) end
    if i == count-1 then return string.format('((%s+3*%s)/4)', left, cur) end
    return string.format('((%s+2*%s+%s)/4)', left, cur, right)
  end
  local lines = {}
  -- Cache blended values once per bar so the Shape meter only reads simple numbers.
  for i=0,count-1 do
    lines[#lines+1] = string.format('[MeasureClassicBand%02d]\nMeasure=Calc\nFormula=(%s)\nMinValue=0\nMaxValue=1\nUpdateDivider=1', i, bandExpr(i, true))
  end
  for i=0,count-1 do
    lines[#lines+1] = string.format('[MeasureClassicPeak%02d]\nMeasure=Calc\nFormula=(%s)\nMinValue=0\nMaxValue=1\nUpdateDivider=1', i, peakExpr(i, true))
  end
  -- Build slice colors once from the active theme palette (dynamic per theme/accent).
  local sliceColors = {}
  for k=0,steps-1 do
    local t = (k + 0.5) / steps
    sliceColors[k+1] = gradientColorAt(t, deepC, accentC, hiC)
  end
  for i=0,count-1 do
    local ms = string.format('[MeasureClassicBand%02d]', i)
    local x = startx + i * pitch
    local h = string.format('(%s*%.2f)', ms, maxh)
    local bh = string.format('(%s/%d)', h, steps)
    -- Smoothed multi-band gradient per bar: bottom deep -> top highlight.
    for k=0,steps-1 do
      local c = sliceColors[k+1]
      addShape(string.format('Rectangle %.2f,(%.2f-%s*%d),%.2f,%s,0 | Fill Color %d,%d,%d,255 | StrokeWidth 0', x, basey, bh, k+1, bw, bh, c[1], c[2], c[3]))
    end
    -- Lower mirror reflection (radial-style deep accent).
    addShape(string.format('Rectangle %.2f,(%.2f+4),%.2f,((%s) > 0.002 ? (%s*0.55) : 0),%.2f | Fill Color #ColorAccentDeep#,175 | StrokeWidth 0', x, basey, bw, h, h, radius))
  end
  for i=0,count-1 do
    local mp = string.format('[MeasureClassicPeak%02d]', i)
    local x = startx + i * pitch
    local cy = string.format('(%.2f-(%s*%.2f))', basey, mp, maxh)
    addShape(string.format('Ellipse %.2f,%s,%.2f,%.2f | Fill Color #ColorHighlight#,240 | StrokeWidth 0', x + bw/2, cy, pk, pk))
  end
  lines[#lines+1] = '[MeterClassicBars]\nMeter=Shape\nDynamicVariables=1\nX=0\nY=0\n' .. table.concat(shapes, '\n')
  local f = io.open(file, 'w'); if f then f:write(table.concat(lines, '\n') .. '\n'); f:close() end
end

local function ensureModes()
  local root = path():gsub('@Vault.*$', '')
  local radfile = root .. 'Nocturne\\Visualizer\\Radial.inc'
  local cx, cy = 425, 144
  local count = math.max(8, tonumber(readFileValue('RadialBarCount', '48')) or 48)
  local inner = tonumber(readFileValue('RadialInnerRadius', '62')) or 62
  local bw = tonumber(readFileValue('RadialBarWidth', '6')) or 6
  local minlen = tonumber(readFileValue('RadialMinLength', '10')) or 10
  local maxlen = tonumber(readFileValue('RadialMaxLength', '56')) or 56
  local mirror = tonumber(readFileValue('RadialMirrorRatio', '0.55')) or 0.55
  local endpoint = tonumber(readFileValue('RadialEndpointDiameter', '5')) or 5
  local rotation = tonumber(readFileValue('RadialRotation', '0')) or 0
  local steps = math.max(2, math.min(12, tonumber(readFileValue('RadialGradientSteps', '6')) or 6))
  local deepC = parseColor(readFileValue('ColorAccentDeep', '130,183,255')) or {130,183,255}
  local accentC = parseColor(readFileValue('ColorAccent', '101,233,255')) or {101,233,255}
  local hiC = parseColor(readFileValue('ColorHighlight', '204,247,255')) or {204,247,255}
  local sliceColors = {}
  for k=0,steps-1 do
    -- Slice 0 is outer tip (highlight), last slice is inner base (deep).
    sliceColors[k+1] = gradientColorAt((steps - 1 - k + 0.5) / steps, deepC, accentC, hiC)
  end
  local center = readFileValue('RadialCenterCircle', '1')
  local maxOuter = inner + minlen + maxlen
  local epR = endpoint / 2

  -- Static HUD meter: rings and optional center circle (not dynamically re-evaluated).
  local hlines = {'[MeterRadialHud]', 'Meter=Shape', 'Hidden=#VizHideRadial#', 'X=0', 'Y=0',
    string.format('Shape=Ellipse %.1f,%.1f,%.1f,%.1f | Fill Color 0,0,0,0 | Stroke Color #ColorAccent#,24 | StrokeWidth 1', cx, cy, maxOuter, maxOuter),
    string.format('Shape2=Ellipse %.1f,%.1f,%.1f,%.1f | Fill Color 0,0,0,0 | Stroke Color #ColorAccentDeep#,55 | StrokeWidth 1', cx, cy, inner, inner)}

  -- Animated meter: layered audio-reactive center blob + bars + endpoint dots.
  local rlines = {'[MeterRadial]', 'Meter=Shape', 'DynamicVariables=1', 'Hidden=#VizHideRadial#', 'X=0', 'Y=0',
    'BlobGrad=90 | #ColorAccentDeep#,130 ; 0.0 | #ColorAccent#,235 ; 0.333 | #ColorHighlight#,255 ; 0.667 | #ColorHighlight#,255 ; 1.0'}
  local shapeNo = 1
  local function addShape(s)
    local key = (shapeNo == 1) and 'Shape=' or ('Shape' .. shapeNo .. '=')
    rlines[#rlines+1] = key .. s
    shapeNo = shapeNo + 1
  end
  if center == '1' then
    -- One clean core circle at silence; concentric inner rings appear with audio.
    local b = '(Clamp([MeasureBand16],0,1)*1.6)'
    local l = '(Clamp([MeasureBand24],0,1)*1.6)'
    local m = '(Clamp([MeasureBand32],0,1)*1.6)'
    addShape(string.format('Ellipse %d,%d,(%s > 0.008 ? (9+(%s)*14) : 0),(%s > 0.008 ? (9+(%s)*14) : 0) | Fill Color #ColorAccent#,26 | StrokeWidth 0', cx, cy, b, b, b, b))
    addShape(string.format('Ellipse %d,%d,(%s > 0.008 ? (7+(%s)*14) : 0),(%s > 0.008 ? (7+(%s)*14) : 0) | Fill Color 0,0,0,0 | Stroke Color #ColorAccent#,190 | StrokeWidth 2', cx, cy, b, b, b, b))
    addShape(string.format('Ellipse %d,%d,(%s > 0.008 ? (8+(%s)*20) : 0),(%s > 0.008 ? (8+(%s)*20) : 0) | Fill Color 0,0,0,0 | Stroke Color #ColorAccentDeep#,140 | StrokeWidth 1.5', cx, cy, l, l, l, l))
    addShape(string.format('Ellipse %d,%d,(%s > 0.008 ? (9+(%s)*26) : 0),(%s > 0.008 ? (9+(%s)*26) : 0) | Fill Color 0,0,0,0 | Stroke Color #ColorHighlight#,100 | StrokeWidth 1', cx, cy, m, m, m, m))
    addShape(string.format('Ellipse %d,%d,(5+(%s)*2.5),(5+(%s)*2.5) | Fill LinearGradient BlobGrad | StrokeWidth 0', cx, cy, b, b))
  end
  for i=0,count-1 do
    local m = math.floor(i * 127 / (count - 1) + 0.5)
    if m < 0 then m = 0 elseif m > 127 then m = 127 end
    local ms = string.format('MeasureBand%02d', m)
    local mp = string.format('MeasurePeak%02d', m)
    local ang = rotation + i * 360 / count
    local bandVal = string.format('Clamp([%s],0,1)', ms)
    local len = string.format('((%s) > 0.015 ? (%.1f+(%s)*%.1f) : 0)', bandVal, minlen, bandVal, maxlen)
    local mir = string.format('((%s)*%.2f)', len, mirror)
    local key = (shapeNo == 1) and 'Shape=' or ('Shape' .. shapeNo .. '=')

    local sliceH = string.format('(%s/%d)', len, steps)
    -- Slight vertical overlap hides antialias seams; only the outer tip is rounded.
    local sliceDrawH = string.format('(%s+0.5)', sliceH)
    for k=0,steps-1 do
      local c = sliceColors[k+1]
      local keySlice = (shapeNo == 1) and 'Shape=' or ('Shape' .. shapeNo .. '=')
      local topY = string.format('(%.1f-%s+(%s*%d))', cy - inner, len, sliceH, k)
      local anchorY = string.format('(%.1f+%s-(%s*%d))', inner, len, sliceH, k)
      local sliceRadius = (k == 0) and (bw / 2) or 0
      rlines[#rlines+1] = string.format('%sRectangle %.1f,%s,%.1f,%s,%.1f | Fill Color %d,%d,%d,255 | StrokeWidth 0 | Rotate %.2f,%.1f,%s', keySlice, cx-bw/2, topY, bw, sliceDrawH, sliceRadius, c[1], c[2], c[3], ang, bw/2, anchorY)
      shapeNo = shapeNo + 1
    end
    key = 'Shape' .. shapeNo .. '='
    rlines[#rlines+1] = string.format('%sRectangle %.1f,%.1f,%.1f,%s,%.1f | Fill Color #ColorAccentDeep#,175 | StrokeWidth 0 | Rotate %.2f,%.1f,%.1f', key, cx-bw/2, cy-inner, bw, mir, bw/2, ang, bw/2, inner)
    shapeNo = shapeNo + 1
    local peakVal = string.format('Clamp([%s],0,1)', mp)
    local peakR = string.format('(%.1f+(%.1f+(%s)*%.1f))', inner, minlen, peakVal, maxlen)
    local rad = math.rad(ang)
    local ux, uy = math.sin(rad), -math.cos(rad)
    local px = string.format('(%.1f+(%.6f)*%s)', cx, ux, peakR)
    local py = string.format('(%.1f+(%.6f)*%s)', cy, uy, peakR)
    key = 'Shape' .. shapeNo .. '='
    rlines[#rlines+1] = string.format('%sEllipse %s,%s,%.2f,%.2f | Fill Color #ColorHighlight#,240 | StrokeWidth 0', key, px, py, epR, epR)
    shapeNo = shapeNo + 1
  end
  local f = io.open(radfile, 'w')
  if f then f:write(table.concat(hlines, '\n') .. '\n\n' .. table.concat(rlines, '\n') .. '\n'); f:close() end
end

local modes = {
  classic = { VizBaseY='214', VizMaxHeight='172', VizReflectionRatio='0.36', VizReflectionGap='6', ModeName='Classic' },
  radial = { VizBaseY='214', VizMaxHeight='172', VizReflectionRatio='0.36', VizReflectionGap='6', ModeName='Radial' }
}

function ApplyMode(name)
  local key = string.lower(name)
  local m = modes[key]
  if not m then return end
  local values = {}
  for k,v in pairs(m) do values[k] = v end
  local oldMode = readFileValue('ModeName', 'Classic')
  local targetMode = (key == 'radial') and 'Radial' or 'Classic'
  if oldMode ~= targetMode then
    local oldPrefix = (oldMode == 'Radial') and 'Radial' or 'Classic'
    for _,k in ipairs(tuningKeys) do
      local short = k:sub(4)
      values[oldPrefix .. short] = readFileValue(k, '')
    end
    for _,k in ipairs(tuningKeys) do
      local short = k:sub(4)
      local saved = readFileValue(targetMode .. short, '')
      if saved ~= '' then values[k] = saved end
    end
  end
  if key == 'radial' then
    ensureModes()
    values.VizBands='128'
    values.VizHideBase='1'; values.VizHide64='1'; values.VizHide96='1'
    values.VizHideRadial='0'; values.VizHideBaseline='1'
    values.VizIdleAlpha='0'
    values.VizModeInclude='Radial.inc'
    values.VizHideClassicUI='1'; values.VizHideRadialUI='0'; values.VizHidePresetUI='0'
  else
    local bands = tonumber(readFileValue('ClassicBands', '128')) or 128
    values.VizBands=tostring(bands)
    values.VizHideBase='0'
    values.VizHide64='1'
    values.VizHide96='1'
    values.VizHideRadial='1'; values.VizHideBaseline='0'; values.VizIdleAlpha='190'
    values.VizModeInclude='Classic.inc'
    values.VizHideClassicUI='0'; values.VizHideRadialUI='1'; values.VizHidePresetUI='1'
  end
  writeMap(values)
  if key ~= 'radial' then ensureClassic(); SKIN:Bang('!RefreshGroup', 'Nocturne') end
end

function CycleMode()
  local current = readFileValue('ModeName', 'Classic')
  if current == 'Radial' then ApplyMode('classic') else ApplyMode('radial') end
end

local radialPresets = {
  smooth = {
    RadialPreset='Smooth', RadialBarCount='48', RadialInnerRadius='62', RadialBarWidth='6',
    RadialMinLength='10', RadialMaxLength='56', RadialMirrorRatio='0.55',
    RadialEndpointDiameter='5', RadialRotation='0', RadialCenterCircle='1',
    VizFFTSize='1024', VizFFTOverlap='512', VizAttack='60', VizDecay='170',
    VizSmooth='8', VizSensitivity='42', VizActiveUpdate='33',
    VizPeakFall='0.0135', VizIdlePeakFall='0.0525'
  },
  eco = {
    RadialPreset='Eco', RadialBarCount='48', RadialInnerRadius='62', RadialBarWidth='5',
    RadialMinLength='8', RadialMaxLength='50', RadialMirrorRatio='0.45',
    RadialEndpointDiameter='4', RadialRotation='0', RadialCenterCircle='1',
    VizFFTSize='512', VizFFTOverlap='256', VizAttack='80', VizDecay='200',
    VizSmooth='6', VizSensitivity='40', VizActiveUpdate='33',
    VizPeakFall='0.0135', VizIdlePeakFall='0.0525'
  },
  high = {
    RadialPreset='High', RadialBarCount='64', RadialInnerRadius='66', RadialBarWidth='5',
    RadialMinLength='10', RadialMaxLength='52', RadialMirrorRatio='0.55',
    RadialEndpointDiameter='3.5', RadialRotation='0', RadialCenterCircle='1',
    VizFFTSize='1024', VizFFTOverlap='512', VizAttack='40', VizDecay='130',
    VizSmooth='5', VizSensitivity='42', VizActiveUpdate='33',
    VizPeakFall='0.0135', VizIdlePeakFall='0.0525'
  }
}

function ApplyRadialPreset(name)
  local key = string.lower(tostring(name))
  local p = radialPresets[key]
  if not p then return end
  local values = {}
  for k,v in pairs(p) do values[k] = v end
  values.VizHideDot = values.VizHideDot or '1'
  for _,k in ipairs(tuningKeys) do
    if values[k] ~= nil then values['Radial' .. k:sub(4)] = values[k] end
  end
  local slot = 'R' .. tostring(values.RadialBarCount or readFileValue('RadialBarCount', '48'))
  for _,k in ipairs(tuningKeys) do
    values[slot .. k:sub(4)] = values[k] or readFileValue(k, '')
  end
  for _,pair in ipairs(radialGeomKeys) do
    values[slot .. pair[2]] = values[pair[1]] or readFileValue(pair[1], '')
  end
  values[slot .. 'Preset'] = values.RadialPreset or 'Smooth'
  writeMap(values)
  ensureModes()
  SKIN:Bang('!RefreshGroup', 'Nocturne')
end

function CycleRadialPreset()
  local order = {'Smooth','Eco','High'}
  local current = readFileValue('RadialPreset', 'Smooth')
  local nextName = order[1]
  for i=1,#order do
    if order[i] == current then nextName = order[(i % #order) + 1]; break end
  end
  local map = {['Smooth']='smooth',['Eco']='eco',['High']='high'}
  ApplyRadialPreset(map[nextName] or 'smooth')
end

local radialCountSettings = {
  ['48'] = { w='6', inner='62', ep='5', min='10', max='56' },
  ['64'] = { w='5', inner='66', ep='3.5', min='10', max='52' },
  ['96'] = { w='4', inner='66', ep='3', min='10', max='48' }
}

function ApplyRadialBarCount(n)
  local key = tostring(n)
  local c = radialCountSettings[key]
  if not c then return end
  local mode = readFileValue('ModeName', 'Classic')
  local oldCount = readFileValue('RadialBarCount', '48')
  local values = {
    RadialBarCount=key, RadialBarWidth=c.w, RadialInnerRadius=c.inner,
    RadialEndpointDiameter=c.ep, RadialMinLength=c.min, RadialMaxLength=c.max
  }
  if mode == 'Radial' and oldCount ~= key then
    saveSlot('R' .. oldCount, values)
  end
  local slot = 'R' .. key
  local loaded = loadSlot(slot, true, values)
  if not loaded then
    local preset = readFileValue('RadialPreset', 'Smooth')
    if preset ~= 'Smooth' and preset ~= 'Eco' and preset ~= 'High' then preset = 'Smooth' end
    values.RadialPreset = preset
    for _,k in ipairs(tuningKeys) do
      values[slot .. k:sub(4)] = values[k] or readFileValue(k, '')
    end
    for _,pair in ipairs(radialGeomKeys) do
      values[slot .. pair[2]] = values[pair[1]] or readFileValue(pair[1], '')
    end
    values[slot .. 'Preset'] = preset
  end
  for _,k in ipairs(tuningKeys) do
    values['Radial' .. k:sub(4)] = values[k] or readFileValue(k, '')
  end
  writeMap(values)
  ensureModes()
  SKIN:Bang('!RefreshGroup', 'Nocturne')
end

local bandSettings = {
  ['64'] = { w='6', g='5', p='11', x='75.5', r='3', pk='1.8', h64='1', h96='1' },
  ['96'] = { w='5', g='3', p='8', x='42.5', r='2.5', pk='1.6', h64='0', h96='1' },
  ['128'] = { w='4', g='2', p='6', x='42', r='2', pk='1.5', h64='0', h96='0' }
}

function ApplyBands(name)
  local key = tostring(name)
  local b = bandSettings[key]
  if not b then return end
  local mode = readFileValue('ModeName', 'Classic')
  local oldBands = readFileValue('ClassicBands', '128')
  local values = { ClassicBands=key }
  if mode == 'Classic' and oldBands ~= key then
    saveSlot('C' .. oldBands, values)
  end
  if mode == 'Radial' then
    -- Classic band buttons are hidden here; store selection without touching radial.
    values.VizBands='128'
    values.VizHideBase='1'; values.VizHide64='1'; values.VizHide96='1'
    values.VizHideRadial='0'; values.VizModeInclude='Radial.inc'
  else
    values.VizBands=key
    values.VizHideBase='0'; values.VizHide64='1'; values.VizHide96='1'
    values.VizHideRadial='1'; values.VizModeInclude='Classic.inc'
    values.VizBarWidth=b.w; values.VizBarGap=b.g; values.VizBarPitch=b.p
    values.VizBarStartX=b.x; values.VizBarRadius=b.r; values.VizPeakRadius=b.pk
    local slot = 'C' .. key
    local loaded = loadSlot(slot, false, values)
    if not loaded then
      for _,k in ipairs(tuningKeys) do
        values[slot .. k:sub(4)] = values[k] or readFileValue(k, '')
      end
      for _,pair in ipairs(classicGeomKeys) do
        values[slot .. pair[2]] = values[pair[1]]
      end
    end
    for _,k in ipairs(tuningKeys) do
      values['Classic' .. k:sub(4)] = values[k] or readFileValue(k, '')
    end
  end
  writeMap(values)
  if mode == 'Classic' then
    ensureClassic()
    SKIN:Bang('!RefreshGroup', 'Nocturne')
  end
end


-- Weather location/variable updates. These write Design.inc and refresh only
-- the Weather skin so its WebParser parent picks up the new coordinates.
local weatherPending = nil

local function weatherConfig() return 'Nocturne\\Weather' end
local function menuConfig() return 'Nocturne\\Menu' end
local function trim(s) return (tostring(s or ''):gsub('^%s+', ''):gsub('%s+$', '')) end

local function readWeatherValues()
  return {
    name = readFileValue('WeatherLocationName', 'New York'),
    lat = readFileValue('WeatherLatitude', '40.7128'),
    lon = readFileValue('WeatherLongitude', '-74.0060')
  }
end

local function setWeatherState(text, colorKey)
  SKIN:Bang('!SetVariable', 'WeatherLocationState', tostring(text or ''), menuConfig())
  SKIN:Bang('!SetVariable', 'WeatherLocationStateColor', tostring(colorKey or '#ColorTextDim#'), menuConfig())
  SKIN:Bang('!UpdateMeterGroup', 'WeatherLocationUI', menuConfig())
  SKIN:Bang('!Redraw', menuConfig())
end

local function updateWeatherMenu(name, lat, lon)
  local cfg = menuConfig()
  SKIN:Bang('!SetVariable', 'WeatherLocationName', name, cfg)
  SKIN:Bang('!SetVariable', 'WeatherLatitude', lat, cfg)
  SKIN:Bang('!SetVariable', 'WeatherLongitude', lon, cfg)
  SKIN:Bang('!TextEdit:SetText', 'MeterEditWeatherName', name)
  SKIN:Bang('!TextEdit:SetText', 'MeterEditWeatherLat', lat)
  SKIN:Bang('!TextEdit:SetText', 'MeterEditWeatherLon', lon)
  SKIN:Bang('!UpdateMeterGroup', 'WeatherLocationUI', cfg)
  SKIN:Bang('!Redraw', cfg)
end

local function pushWeather()
  local v = readWeatherValues()
  local cfg = weatherConfig()
  SKIN:Bang('!SetVariable', 'WeatherLocationName', v.name, cfg)
  SKIN:Bang('!SetVariable', 'WeatherLatitude', v.lat, cfg)
  SKIN:Bang('!SetVariable', 'WeatherLongitude', v.lon, cfg)
  SKIN:Bang('!Refresh', cfg)
end

local function normalizeCoords(lat, lon)
  local latS = trim(lat):gsub(',', '.')
  local lonS = trim(lon):gsub(',', '.')
  local nlat, nlon = tonumber(latS), tonumber(lonS)
  if not nlat or not nlon then return nil end
  if nlat < -90 or nlat > 90 or nlon < -180 or nlon > 180 then return nil end
  return string.format('%.4f', nlat), string.format('%.4f', nlon)
end

local function saveWeather(name, lat, lon, stateText)
  local nlat, nlon = normalizeCoords(lat, lon)
  if not nlat then
    setWeatherState('INVALID COORDINATES', '#ColorWarning#')
    return false
  end
  name = trim(name)
  if name == '' then name = 'Custom' end
  -- Skip the Nocturne group refresh: it would reload Menu mid-script and
  -- abort pushWeather/updateWeatherMenu. Refresh Weather explicitly instead.
  writeMap({
    WeatherLocationName=name,
    WeatherLatitude=nlat,
    WeatherLongitude=nlon
  }, {skipRefresh=true})
  pushWeather()
  weatherPending = nil
  updateWeatherMenu(name, nlat, nlon)
  setWeatherState(stateText, '#ColorTextDim#')
  return true
end

function QueueWeatherField(field, value)
  if not weatherPending then weatherPending = readWeatherValues() end
  value = trim(value)
  if field == 'name' then weatherPending.name = value
  elseif field == 'lat' then weatherPending.lat = value
  elseif field == 'lon' then weatherPending.lon = value end
  setWeatherState('PRESS APPLY TO SAVE', '#ColorTextDim#')
end

function ApplyWeatherFields()
  if not weatherPending then weatherPending = readWeatherValues() end
  saveWeather(weatherPending.name, weatherPending.lat, weatherPending.lon, 'LOCATION SAVED')
end

function SetWeatherLocationFields(name, lat, lon)
  saveWeather(name, lat, lon, 'LOCATION SAVED')
end

function ResetWeatherLocation()
  saveWeather('New York', '40.7128', '-74.0060', 'DEFAULT RESTORED')
end

function SetWeatherLocation()
  pushWeather()
  updateWeatherMenu(readFileValue('WeatherLocationName', 'New York'),
    readFileValue('WeatherLatitude', '40.7128'),
    readFileValue('WeatherLongitude', '-74.0060'))
end


function SetDiskCount(count)
  count = tonumber(count)
  if not count then return end
  if count < 1 then count = 1 end
  if count > 5 then count = 5 end
  count = math.floor(count)
  writeMap({
    DiskShowCount=tostring(count),
    DiskPanelH=tostring(34 + 36 * count),
    DiskHide2=(count < 2 and '1' or '0'),
    DiskHide3=(count < 3 and '1' or '0'),
    DiskHide4=(count < 4 and '1' or '0'),
    DiskHide5=(count < 5 and '1' or '0')
  })
end

function ApplyDiskCount(count)
  SetDiskCount(count)
  SKIN:Bang('!DeactivateConfig', 'Nocturne\\Disks', '5 Disks.ini')
  SKIN:Bang('!ActivateConfig', 'Nocturne\\Disks', '5 Disks.ini')
end
