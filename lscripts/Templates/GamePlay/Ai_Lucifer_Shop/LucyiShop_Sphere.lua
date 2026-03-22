function LucyiShop_Sphere:OnCreateEntity()
  local obj = AddObject("LucyiShop_Skull.CItem", nil, self.Pos, nil, true)
  
  obj:Apply()
  self._light = CloneTemplate("Manta.CLight")
  self._light.Color = Color:New(45, 175, 30, 0)
  self._light.IsDynamic = true
  self._light.Intensity = 1.2
  self._light.Range = 4
  self._light.StartFalloff = 3
  self._light.Pos:Set(0, 0, 0)
  self._light:Apply()
  ENTITY.RegisterChild(self._Entity, self._light._Entity, true)
  self:BindSound("specials/Trader/LucyiShop_Sphere_loop", 5, 15, true)
  self._orient = FRand(7.26)
  self._angler = Vector:New(0, 0, 0)
  self.TempAngle = self.rotationAngle
  self.PauseAngle = Vector:New(0, 0, 0.1)
  self._checkPFX = true
  Game.EnableItemShop = true
end

function LucyiShop_Sphere:Tick(delta)
  self._orient = self._orient + delta
  self._orient = math.mod(self._orient, math.pi * 2)
  self._angler.X = self._angler.X + delta * self.rotationAngle.X
  self._angler.Y = self._angler.Y + delta * self.rotationAngle.Y
  self._angler.Z = self._angler.Z + delta * self.rotationAngle.Z
  local q = Quaternion:New_FromEuler(self._angler.X, self._angler.Y, self._angler.Z)
  ENTITY.SetRotationQ(self._Entity, q.W, q.X, q.Y, q.Z)
  local n = 0
  for i, o in Actors, nil do
    if not o.NotCountable and o.OnDamage then
      n = n + 1
    end
  end
  if n == 0 and Game.EnableItemShop then
    if not self._checkPFX then
      self._light.Color = Color:New(45, 175, 30, 0)
      self._light:Apply(self._light)
      self._fxmag = AddPFX("Ai_luciy_shop_FX", 0.9, Vector:New(self.Pos.X, self.Pos.Y, self.Pos.Z))
      ENTITY.SetRotationQ(self._fxmag, q.W, q.X, q.Y, q.Z)
      PARTICLE.Die(self._fxmagpause)
      self._fxmagpause = nil
      AddPFX("Ai_Vamp_rocket_EX", 0.25, Vector:New(self.Pos.X, self.Pos.Y, self.Pos.Z))
      SOUND.Play3D("Atmosphere/Magic/alteration/ironflesh/mag_alteration_oakflesh_fire", self.Pos.X, self.Pos.Y, self.Pos.Z, 15, 30)
      self.rotationAngle = self.TempAngle
    end
    self._checkPFX = true
    self._uncheckPFX = nil
  else
    if not self._uncheckPFX then
      self._light.Color = Color:New(10, 40, 190, 0)
      self._light:Apply(self._light)
      if Trader._DrawQuickOptions then
        Trader._DrawQuickOptions = false
      end
      PARTICLE.Die(self._fxmag)
      self._fxmag = nil
      self._fxmagpause = AddPFX("Ai_luciy_shop_pause_FX", 0.9, Vector:New(self.Pos.X, self.Pos.Y, self.Pos.Z))
      AddPFX("phantom_teleport", 0.55, Vector:New(self.Pos.X, self.Pos.Y, self.Pos.Z))
      SOUND.Play3D("Atmosphere/Magic/alteration/ironflesh/mag_alteration_oakflesh_fire", self.Pos.X, self.Pos.Y, self.Pos.Z, 15, 30)
      self.rotationAngle = self.PauseAngle
    end
    self._uncheckPFX = true
    self._checkPFX = nil
  end
end
