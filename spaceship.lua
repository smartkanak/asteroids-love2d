Spaceship = Object:extend()

function Spaceship:new()
  self.x = love.graphics.getWidth() / 2
  self.y = love.graphics.getHeight() / 2
  self.r = 0
  self.width = 50
  self.height = 60
  self.speed = 300
end

function Spaceship:update(dt)
  if love.keyboard.isDown("w") then
    local cos = math.cos(self.r - math.pi/2)
    local sin = math.sin(self.r - math.pi/2)

    self.x = self.x + self.speed * cos * dt
    self.y = self.y + self.speed * sin * dt
  end

  if love.keyboard.isDown("right") then
    self.r = self.r + math.pi * 0.01 * self.speed * 0.75 * dt
  end
  if love.keyboard.isDown("left") then
    self.r = self.r - math.pi * 0.01 * self.speed * 0.75 * dt
  end
end

function Spaceship:draw()
  love.graphics.push()
  love.graphics.translate(self.x, self.y)
  love.graphics.rotate(self.r)
  love.graphics.polygon(
    "line",
    0, -30,
    -25, 30,
    -15, 20,
    15, 20,
    25, 30
  )
  love.graphics.pop()
end
