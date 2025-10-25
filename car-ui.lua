local cars = {
  { name = "BMW M4 F82", id = "bmw_m4", skin = "default", image = "content/cars/bmw_m4/preview.jpg" },
  { name = "Nissan GT-R R35", id = "nissan_gtr", skin = "default", image = "content/cars/nissan_gtr/preview.jpg" },
  { name = "Toyota Supra A90", id = "toyota_supra_a90", skin = "default", image = "content/cars/toyota_supra_a90/preview.jpg" },
  { name = "Porsche 911 GT3 RS", id = "ks_porsche_911_gt3_rs", skin = "default", image = "content/cars/ks_porsche_911_gt3_rs/preview.jpg" },
}

local showMenu = false
local selectedCar = nil
local fade = 0

function script.update(dt)
  if showMenu then
    fade = math.min(fade + dt * 5, 1)
  else
    fade = math.max(fade - dt * 5, 0)
  end
  if ac.isKeyPressed(0x4D) then
    showMenu = not showMenu
  end
end

function drawCarCard(car, pos, size)
  ui.pushID(car.id)
  ui.drawRectFilled(pos, pos + size, rgbm(0,0,0,0.65), 12)
  if ui.imageButton(car.image, size, false, true) then
    selectedCar = car
  end
  ui.setCursor(pos + vec2(10, size.y - 30))
  ui.textColored(car.name, rgbm(1,1,1,1))
  ui.popID()
end

function script.drawUI()
  if fade <= 0 then return end
  local screen = ui.windowSize()
  local overlayAlpha = fade * 0.85
  ui.drawRectFilled(vec2(0,0), screen, rgbm(0,0,0,overlayAlpha))
  local menuWidth, menuHeight = 800, 500
  local menuPos = vec2((screen.x - menuWidth) / 2, (screen.y - menuHeight) / 2)
  ui.drawRectFilled(menuPos, menuPos + vec2(menuWidth, menuHeight), rgbm(0.05,0.05,0.05,0.95), 16)
  ui.drawRect(menuPos, menuPos + vec2(menuWidth, menuHeight), rgbm(0.8,0,0,1), 2, 16)
  ui.setCursor(menuPos + vec2(20, 20))
  ui.pushFont(ui.Font.Title)
  ui.textColored("CAR SELECTOR", rgbm(0.8, 0, 0, 1))
  ui.popFont()
  local start = menuPos + vec2(40, 80)
  local cardSize = vec2(180, 120)
  local spacing = vec2(200, 140)
  local col = 0
  local row = 0
  for _, car in ipairs(cars) do
    local pos = start + vec2(spacing.x * col, spacing.y * row)
    drawCarCard(car, pos, cardSize)
    col = col + 1
    if col >= 3 then
      col = 0
      row = row + 1
    end
  end
  if selectedCar then
    local bottom = menuPos + vec2(menuWidth / 2 - 120, menuHeight - 80)
    ui.pushFont(ui.Font.Title)
    ui.setCursor(bottom)
    ui.textColored("Selected: " .. selectedCar.name, rgbm(1,1,1,1))
    ui.popFont()
    ui.setCursor(bottom + vec2(0, 35))
    if ui.button("Spawn Car", vec2(240, 40)) then
      ac.loadCar(0, selectedCar.id, selectedCar.skin, ac.getDriverName(1))
      showMenu = false
    end
  end
end
