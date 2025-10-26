Laser = Object:extend()

function Laser:new(playerX, playerY, playerAngle)
  self.x = playerX
  self.y = playerY
  self.angle = playerAngle
  self.speed = 500
  self.length = 20
  self.cos = 0
  self.sin = 0
end

function Laser:update(dt)
  self.cos = math.cos(self.angle - math.pi/2)
  self.sin = math.sin(self.angle - math.pi/2)

  self.x = self.x + self.speed * self.cos * dt
  self.y = self.y + self.speed * self.sin * dt
end

function Laser:draw()
  local x1 = self.x
  local y1 = self.y
  local x2 = self.x + self.cos * self.length
  local y2 = self.y + self.sin * self.length
  love.graphics.line(x1, y1, x2, y2)
end
