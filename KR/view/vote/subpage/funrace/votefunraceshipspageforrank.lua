slot0 = class("VoteFunRaceShipsPageForRank", import("..FinalsRece.VoteFinalsRaceShipsPageForRank"))

slot0.getUIName = function(slot0)
	local slot1
	slot1 = slot0.contextData.voteGroup

	if slot1:IsFunMetaRace() then
		return "FinalsRaceShipsRankForMeta"
	elseif slot1:IsFunSireRace() then
		return "FinalsRaceShipsRankForSire"
	elseif slot1:IsFunKidRace() then
		return "FinalsRaceShipsRankForKid"
	else
		assert(false)
	end
end

return slot0
