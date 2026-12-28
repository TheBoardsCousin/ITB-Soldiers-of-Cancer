TBC_MidMech = Pawn:new {
	Class = "Brute",
	Name = "Midpoint Mech",
	Health = 3,
	MoveSpeed = 3,
	Image = "MechNeedle",
	ImageOffset = 5,
	SkillList = { "TBC_Midpoint" },
	SoundLocation = "/mech/brute/needle_mech/",
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_METAL,
	Flying = true,
	Massive = true,
}

TBC_BurstMech = Pawn:new {
	Class = "Science",
	Health = 3,
	Image = "MechFourway",
	Name = "Starburst Mech",
	ImageOffset = 5,
	MoveSpeed = 4,
	SkillList = { "TBC_Starburst" },
	SoundLocation = "/mech/science/fourway_mech/",
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_METAL,
	Massive = true,
}

TBC_DualArtMech = Pawn:new {
	Class = "Ranged",
	Health = 2,
	Image = "MechTrimissile",
	Name = "Dual Mech",
	ImageOffset = 5,
	MoveSpeed = 4,
	SkillList = { "TBC_DualArt" },
	SoundLocation = "/mech/distance/trimissile_mech/",
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_METAL,
	Massive = true,
}
