--[[===============Version 2.0 - Final Release!============================]]--
--[[==================Create by STR_Paragor================================]]--
--========================================================================== 
WeaponDelay = 
{
	VarX = 0, -- Переменная отвечающая за x поворот мыши
	VarX2 = 0, -- Переменная отвечающая за y поворот мыши
	VarY = 0, -- Переменная отвечающая за y поворот мыши
	VarSummX = 0, -- Сумма количества поворота мыши
	VarSummY = 0,
	VarDelayX = 0, -- число заддержки
	VarDelayY = 0,
	DelayX = 0, -- Заддержка числа
	DelayY = 1,
}
--==========================================================================
function WeaponDelay:Tick(delta)
	if not Lev then return end
	delta = delta / INP.GetTimeMultiplier()
    self.VarX,self.VarX2 = MOUSE.GetDelta()
	
	self.VarSummX = self.VarSummX + self.VarX
    self.VarDelayX = self.VarDelayX + (self.VarSummX - self.VarDelayX) * delta*10
	self.DelayX = (self.VarSummX - self.VarDelayX)
------------------------------------------------------------------------------------	
	self.VarY = Lev.Ang.Y 
	
	self.VarDelayY = self.VarDelayY + (self.VarY - self.VarDelayY) * delta * 10
	self.DelayY = (self.VarY - self.VarDelayY)
end
--===============================================================================================