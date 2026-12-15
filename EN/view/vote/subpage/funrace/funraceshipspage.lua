slot0 = class("FunRaceShipsPage", import("..FinalsRece.VoteFinalsRaceShipsPage"))

slot0.getUIName = function(slot0)
	local slot1
	slot1 = slot0.contextData.voteGroup

	if slot1:IsFunMetaRace() then
		return "FinalsRaceShipsForMeta"
	elseif slot1:IsFunSireRace() then
		return "FinalsRaceShipsForSire"
	elseif slot1:IsFunKidRace() then
		return "FinalsRaceShipsForKid"
	else
		assert(false)
	end
end

return slot0
