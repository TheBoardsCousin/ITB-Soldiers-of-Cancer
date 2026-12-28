local mod = {
	id = "TBC_Cancer_As_In_Crab",
	name = "Soldiers of Cancer",
	icon = "icon.png",
	description = "These mechs break beyond the limits of taxicab geometry to attack the vek from innovative new angles.",
	version = "1.0",
	modApiVersion = "2.8.3",
	gameVersion = "1.2.88",
}

function mod:init()
	require(self.scriptPath .."weapons")
	require(self.scriptPath .."pawns")
end

function mod:load(options, version)
	modApi:addSquad(
		{
			id = "TBC_Cancer_As_In_Crabs",
			"Soldiers of Cancer",				-- title
			"TBC_MidMech",			-- mech #1
			"TBC_DualArtMech",			-- mech #2
			"TBC_BurstMech",			-- mech #3
		},
		"Soldiers of Cancer",
		"These mechs break beyond the limits of taxicab geometry to attack the vek from innovative new angles.",
		self.resourcePath .."icon.png"
	)
end

return mod