_G.love = require "love"

function love.load()
  Object = require "classic"
  require "spaceship"
  require "asteroid"
  require "laser"
  player = Spaceship()
  a = Asteroid()

  lasers = {}
end

function love.keypressed(key)
  if key == "space" then
    local laser = Laser(player.x, player.y, player.r)
    table.insert(lasers, laser)
  end
end

function love.update(dt)
  for _, laser in ipairs(lasers) do
    laser:update(dt)
  end

  player:update(dt)
  a:update(dt)
end

function love.draw()
  for _, laser in ipairs(lasers) do
    laser:draw()
  end

  player:draw()
  a:draw()
end
