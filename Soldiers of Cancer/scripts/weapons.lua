
TBC_DualArt = ArtilleryDefault:new{
	Class = "Ranged",
	Icon = "weapons/ranged_dual.png",
	Description = "Launch 2 powerful artillery shots diagonally.",
	Name = "Dual Artillery",
	Damage = 2,
	Sound = "",
	ArtilleryStart = 1,
	ArtillerySize = 8,
	Rarity = 3,
	Explosion = "",
	PowerCost = 0,
	BounceAmount = 2,
	FireSound = "/weapons/artillery_volley",
	ImpactSound = "/impact/generic/explosion",
	Upgrades = 2,
	UpgradeCost = {2,2},
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,2),
		Building = Point(0,2),
		Enemy = Point(2,2),
		Enemy2 = Point(4,2)
	},
}
					
function TBC_DualArt:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local dist = p1:Manhattan(p2)
	local curr = p2+DIR_VECTORS[(dir+1)%4]*dist
		ret:AddSound(self.FireSound)
	if Board:IsValid(curr) then
	local damage = SpaceDamage(curr, self.Damage, dir)
	damage.sAnimation = "explopush2_"..dir
	ret:AddBounce(p1, 1)
	ret:AddArtillery(damage,"effects/shotup_tribomb_missile.png", NO_DELAY)

	end
	local curr = p2+DIR_VECTORS[(dir-1)%4]*dist
	if Board:IsValid(curr) then
	local damage = SpaceDamage(curr, self.Damage, dir)
	damage.sAnimation = "explopush2_"..dir
	ret:AddArtillery(damage,"effects/shotup_tribomb_missile.png")
	ret:AddBounce(curr, self.BounceAmount)
	ret:AddBounce(p2+DIR_VECTORS[(dir+1)%4]*dist, self.BounceAmount)
	end

	
	return ret
end

Weapon_Texts.TBC_DualArt_Upgrade2 = "+1 Damage"
Weapon_Texts.TBC_DualArt_Upgrade1 = "+1 Damage"

TBC_DualArt_B = TBC_DualArt:new{
	UpgradeDescription = "Deals 1 additional damage to all targets.",
	Damage = 3,
}
TBC_DualArt_A = TBC_DualArt:new{
	UpgradeDescription = "Deals 1 additional damage to all targets.",
	Damage = 3,
}
TBC_DualArt_AB = TBC_DualArt:new{
	Damage = 4,
}

TBC_Starburst = Skill:new{  
	PathSize = 1,
	Class = "Science",
	Icon = "weapons/support_missiles.png",
	Description = "Damage and push all diagonal tiles in the same direction.",
	Name = "Starburst Rockets",
	Explosion = "",
	Damage = 1,
	PowerCost = 0,
	ZoneTargeting = ZONE_ALL,
	Upgrades = 2,
	IceVersion = 0,
	Push = 1,--TOOLTIP HELPER,
	Range = false,--TOOLTIP HELPER
	UpgradeCost = { 2,3 },
	UpgradeList = { "+1 Damage",  "+1 Range"  },
		FireSound = "/weapons/artillery_volley",
		ImpactSound = "/impact/generic/explosion",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(3,3),
		Target = Point(2,1),
		Friendly = Point(1,3),
		Friendly2 = Point(1,1),
		Building = Point(3,1)
	}
}
		
function TBC_Starburst:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		ret:push_back(point + DIR_VECTORS[i])
		if self.Range then
			ret:push_back(point + DIR_VECTORS[i] * 2)
		end
	end
	
	return ret
end

function TBC_Starburst:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local dist = p1:Manhattan(p2)
	ret:AddBounce(p1, 1)
	for i = DIR_START, DIR_END do
		local curr = p1+DIR_VECTORS[i]*dist + DIR_VECTORS[(i+1)%4]*dist
		local damage = SpaceDamage(curr, self.Damage, dir)
		damage.sAnimation = "explopush1_"..dir


		if i == DIR_END then
			if Board:IsValid(curr) then
				ret:AddArtillery(damage,"effects/shotup_missileswarm.png")
			end
			for j = DIR_START, DIR_END do
				ret:AddBounce(p1+DIR_VECTORS[j]*dist + DIR_VECTORS[(j+1)%4]*dist, 1)
			end
		else
			if Board:IsValid(curr) then
				ret:AddArtillery(damage,"effects/shotup_missileswarm.png",NO_DELAY)
			end
		end
	end
	return ret
end	
TBC_Starburst_A = TBC_Starburst:new{
		Damage = 2,
		UpgradeDescription = "Deals 1 additional damage to all targets.",
}

TBC_Starburst_B = TBC_Starburst:new{
		Range = true,
		UpgradeDescription = "Increases range by 1.",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(4,5),
		Target = Point(2,1),
		Friendly = Point(0,5),
		Friendly2 = Point(0,1),
		Building = Point(4,1)
	}
}

TBC_Starburst_AB = TBC_Starburst:new{
		Range = true,
		Damage = 2,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(4,5),
		Target = Point(2,1),
		Friendly = Point(0,5),
		Friendly2 = Point(0,1),
		Building = Point(4,1)
	}
}



TBC_Midpoint = Skill:new{
	Class = "Brute",
	Name = "Bomb Drop",
	Description = "Jump diagonally in a line, dropping a bomb over the middle of the path.",
	Icon = "weapons/brute_jetmech.png",
	AttackAnimation = "ExploRaining1",
	Sound = "/general/combat/stun_explode",
	Rarity = 3,
	Explosion = "ExploAir1",
	Damage = 1,
	Range = 3,
	MinMove = 2,
	AnimDelay = 0.2,
	PathSize = INT_MAX,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = {1,2},
	Buildings = true,
	LaunchSound = "/weapons/charge",
	ImpactSound = "/weapons/charge_impact",
	BombSound = "/impact/generic/explosion",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(1,3),
		Enemy = Point(2,2),
		Target = Point(3,1),
		Enemy2 = Point(2,1),
	}
}
function TBC_Midpoint:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for k = 1, 8 do
			if not Board:IsBlocked(DIR_VECTORS[i]*k*2 + point + DIR_VECTORS[(i+1)%4]*k*2, Pawn:GetPathProf()) then
				ret:push_back(DIR_VECTORS[i]*k*2 + point + DIR_VECTORS[(i+1)%4]*k*2)
			end
		end
	end
	return ret
end
			
function TBC_Midpoint:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local dirX = GetDirection(Point(p2.x, 0)-Point(p1.x, 0))
	local dirY = GetDirection(Point(0, p2.y)-Point(0, p1.y))

	local distance = p1:Manhattan(p2)/4

	local curr = p1
		prevcurr = curr
		bombloc = curr + DIR_VECTORS[dirX]*distance + DIR_VECTORS[dirY]*distance
		curr = curr + DIR_VECTORS[dirX]*2*distance + DIR_VECTORS[dirY]*2*distance

		local move = PointList()
		move:push_back(prevcurr)
		move:push_back(curr)

		ret:AddLeap(move, 0.25)

		local damage = SpaceDamage(bombloc, self.Damage)
		if not self.Buildings and Board:IsBuilding(bombloc) then		-- Target Buildings - 
			damage.iDamage = DAMAGE_ZERO
		end
		damage.sAnimation = self.AttackAnimation
		damage.sSound = self.BombSound
		ret:AddDelay(.25)			
		ret:AddDamage(damage)
		for dir = 0, 3 do
			local dam = SpaceDamage(bombloc + DIR_VECTORS[dir], 0, dir)
			dam.sAnimation = "airpush_"..dir
			ret:AddDamage(dam)
		end
		
		ret:AddBounce(bombloc,3)
		
	--	ret:AddSound(self.BombLaunchSound)
		ret:AddDelay(.3)


	return ret
end

Weapon_Texts.TBC_Midpoint_Upgrade1 = "Buildings Immune"
Weapon_Texts.TBC_Midpoint_Upgrade2 = "+1 Damage"
TBC_Midpoint_A = TBC_Midpoint:new{
		UpgradeDescription = "No longer damages grid buildings.",
		Buildings = false,
	TipImage = {
		Unit = Point(1,3),
		Building = Point(2,2),
		Target = Point(3,1),
		Enemy = Point(2,1),
	}
}

TBC_Midpoint_B = TBC_Midpoint:new{
		UpgradeDescription = "Deals 1 additional damage to all targets.",
		Damage = 2,
}

TBC_Midpoint_AB = TBC_Midpoint:new{
		Damage = 2,
		Buildings = false,
	TipImage = {
		Unit = Point(1,3),
		Building = Point(2,2),
		Target = Point(3,1),
		Enemy = Point(2,1),
	}
}
