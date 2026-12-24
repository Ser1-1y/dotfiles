-- Claudeyard 2026-12-01: Honor Fn+P performance mode indicator.
-- State comes from honor-perf-monitor.service ("PERF ON" / "PERF OFF").
local function readState()
  local raw = noctalia.readFile("/run/honor-perf")
  if not raw then return "?" end
  if string.find(raw, "ON") then return "ON" end
  if string.find(raw, "OFF") then return "OFF" end
  return "?"
end

function update()
  noctalia.setUpdateInterval(1000)
  local s = readState()
  if s == "ON" then
    barWidget.setGlyph("rocket")
    barWidget.setText("")
    barWidget.setColor("primary")
    barWidget.setGlyphColor("primary")
    barWidget.setTooltip("Режим производительности: ВКЛ (Fn+P). Клик — переключить")
  elseif s == "OFF" then
    barWidget.setGlyph("leaf")
    barWidget.setText("")
    barWidget.setColor("on_surface")
    barWidget.setGlyphColor("on_surface")
    barWidget.setTooltip("Режим производительности: ВЫКЛ (Fn+P). Клик — переключить")
  else
    barWidget.setGlyph("help")
    barWidget.setText("")
    barWidget.setTooltip("Режим неизвестен: служба honor-perf-monitor не запущена")
  end
end
