local slot0_0
slot0_0 = class("TeamType")
slot0_0.Vanguard = "vanguard"
slot0_0.Main = "main"
slot0_0.Submarine = "submarine"
slot0_0.FormShips = "ships"
slot0_0.FormCommander = "commander"
slot0_0.TeamTypeIndex = {
	slot0_0.Vanguard,
	slot0_0.Main,
	slot0_0.Submarine
}
slot0_0.VanguardMax = 3
slot0_0.MainMax = 3
slot0_0.SubmarineMax = 3

slot0_0.GetTeamShipMax = function(slot0)
	if slot0 == slot0_0.Vanguard then
		return slot0_0.VanguardMax
	elseif slot0 == slot0_0.Main then
		return slot0_0.MainMax
	elseif slot0 == slot0_0.Submarine then
		return slot0_0.SubmarineMax
	end
end

slot0_0.TeamPos = {
	FLAG_SHIP = "FlagShip",
	LEADER = "Leader",
	CENTER = "Center",
	REAR = "Rear",
	CONSORT = "Consort",
	SUB_LEADER = "SubLeader",
	SUB_CONSORT = "SubConsort",
	UPPER_CONSORT = "UpperConsort",
	LOWER_CONSORT = "LowerConsort"
}

return slot0_0
