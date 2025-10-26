Asteroid = Object:extend()

function Asteroid:new()
  -- Helper Variables
  local screenWidth = love.graphics.getWidth()
  local screenHeight = love.graphics.getHeight()
  local centerX = screenWidth / 2
  local centerY = screenHeight / 2

  -- Spawning outside 
  local spawnAngle = love.math.random() * math.pi * 2
  local distance = math.max(screenWidth, screenHeight) * 0.7

  self.x = centerX + math.cos(spawnAngle) * distance
  self.y = centerY + math.sin(spawnAngle) * distance


  self.speed = 200
  self.radius = love.math.random(10, 30)

  local targetX = love.math.random(0, screenWidth)
  local targetY = love.math.random(0, screenHeight)
  local angle = math.atan2(targetY - self.y, targetX - self.x)
  self.cos = math.cos(angle)
  self.sin = math.sin(angle)
end

function Asteroid:update(dt)
  self.x = self.x + self.speed * self.cos * dt
  self.y = self.y + self.speed * self.sin * dt
end

function Asteroid:draw()
  love.graphics.circle("line", self.x, self.y, self.radius)
end
