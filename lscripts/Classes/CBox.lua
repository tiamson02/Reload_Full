CBox = {
  Size = {
    Width = 2,
    Height = 4,
    Depth = 1
  },
  Actions = {
    OnTouch = {},
    OnTouchEx = {}
  },
  TouchAction = {},
  ToLaunch = {},
  Oriented = false,
  OrientedAngle = 0,
  Pos = Vector:New(0, 0, 0),
  _Class = "CBox",
  ABoxColor = Color:New(230, 230, 230, 0),
  ABoxLineColor = Color:New(100, 150, 170, 0),
  RenderBox = false,
  RenderBoxColor = Color:New(230, 230, 230, 0)
}
Inherit(CBox, CObject)

function CBox:OnPlay(first)
  self:SetupOriented()
end

function CBox:OnInitTemplate()
  self:SetupOriented()
end

function CBox:OnClone(old)
  if old == CBox then
    self.Pos = OppositeToCamera()
  else
    self.Pos.X = old.Pos.X - 0.5
    self.Pos.Z = old.Pos.Z - 0.5
  end
  self._Entity = nil
end

function CBox:Apply(old)
  if self.TouchAction and table.getn(self.TouchAction) > 0 then
    if not self.Actions then
      self.Actions = {}
    end
    self.Actions.OnTouch = self.TouchAction
    self.Actions.OnTouchEx = self.TouchAction
  end
  self.TouchAction = nil
  if self.HasRegion then
  end
  self:SetupOriented()
  if self.OnApply then
    self:OnApply()
  end
end

function CBox:SetupOriented()
  if not self.Oriented then
    return
  end
  local w = self.Size.Width / 2
  local h = self.Size.Height / 2
  local d = self.Size.Depth / 2
  local points = {}
  points[1] = Vector:New(-w, -h, -d)
  points[2] = Vector:New(-w, -h, d)
  points[3] = Vector:New(w, -h, d)
  points[4] = Vector:New(w, -h, -d)
  points[5] = Vector:New(-w, h, -d)
  points[6] = Vector:New(-w, h, d)
  points[7] = Vector:New(w, h, d)
  points[8] = Vector:New(w, h, -d)
  for i, v in points, nil do
    v:Rotate(0, self.OrientedAngle, 0)
    v:Add(self.Pos)
  end
  self._maxX = -9999
  self._minX = 9999
  self._maxY = -9999
  self._minY = 9999
  self._maxZ = -9999
  self._minZ = 9999
  for i, v in points, nil do
    self._maxX = math.max(v.X, self._maxX)
    self._maxY = math.max(v.Y, self._maxY)
    self._maxZ = math.max(v.Z, self._maxZ)
    self._minX = math.min(v.X, self._minX)
    self._minY = math.min(v.Y, self._minY)
    self._minZ = math.min(v.Z, self._minZ)
  end
end

function CBox:IsInside(x, y, z)
  if self.Oriented then
    return self:IsInsideOriented(x, y, z)
  end
  local w = self.Size.Width / 2
  local h = self.Size.Height / 2
  local d = self.Size.Depth / 2
  if x >= self.Pos.X - w and x <= self.Pos.X + w and y >= self.Pos.Y - h and y <= self.Pos.Y + h and z >= self.Pos.Z - d and z <= self.Pos.Z + d then
    return true
  end
  return false
end

function CBox:IsInsideExtruded(x, y, z, ex, ey, ez)
  local w = self.Size.Width / 2 + ex
  local h = self.Size.Height / 2 + ey
  local d = self.Size.Depth / 2 + ez
  if x >= self.Pos.X - w and x <= self.Pos.X + w and y >= self.Pos.Y - h and y <= self.Pos.Y + h and z >= self.Pos.Z - d and z <= self.Pos.Z + d then
    return true
  end
  return false
end

function CBox:IsInsideOriented(x, y, z)
  if x > self._minX and x < self._maxX and y > self._minY and y < self._maxY and z > self._minZ and z < self._maxZ then
    local v = Vector:New(x, y, z)
    v:Sub(self.Pos)
    v:Rotate(0, self.OrientedAngle, 0)
    local w = self.Size.Width / 2
    local h = self.Size.Height / 2
    local d = self.Size.Depth / 2
    if v.X >= -w and w >= v.X and v.Y >= -h and h >= v.Y and v.Z >= -d and d >= v.Z then
      return true
    end
  end
  return false
end

function CBox:LaunchObjects()
  if self.Actions then
    self:LaunchAction(self.Actions.OnTouch)
    self:LaunchAction(self.Actions.OnTouchEx)
  end
  Game:Print(self._Name .. " lunch")
  for i, v in self.ToLaunch, nil do
    local obj = _G[v]
    if obj then
      Game:Print(self._Name .. " launch " .. obj._Name)
      if obj.OnLaunch then
        obj:OnLaunch()
      end
      obj._Launched = true
    end
  end
end

function CreateRegion(width, height, depth)
  local w = width / 2
  local h = height / 2
  local d = depth / 2
  local p = {}
  p[1] = Vector:New(-w, -h, -d)
  p[2] = Vector:New(-w, -h, d)
  p[3] = Vector:New(w, -h, d)
  p[4] = Vector:New(w, -h, -d)
  p[5] = Vector:New(-w, h, -d)
  p[6] = Vector:New(-w, h, d)
  p[7] = Vector:New(w, h, d)
  p[8] = Vector:New(w, h, -d)
  local e = ENTITY.Create(ETypes.Region)
  REGION.BuildFromPoint(e, p)
  WORLD.AddEntity(e, true)
  return e
end

function CBox:Render()
  if self.RenderBox then
    local w = self.Size.Width / 2
    local h = self.Size.Height / 2
    local d = self.Size.Depth / 2
    local r, g, b = self.RenderBoxColor.R, self.RenderBoxColor.G, self.RenderBoxColor.B
    local rot = Quaternion:New()
    rot:RotateByAngleAxis(self.OrientedAngle, 0, 1, 0)
    R3D.RenderTranslucentBox(-w, -h, -d, w, h, d, r, g, b, self.Pos.X, self.Pos.Y, self.Pos.Z, rot.W, rot.X, rot.Y, rot.Z)
  end
end
