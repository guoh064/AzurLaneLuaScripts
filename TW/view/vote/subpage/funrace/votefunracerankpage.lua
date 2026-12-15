slot0 = class("VoteFunRaceRankPage", import("..FinalsRece.VoteFinalsRaceRankPage"))

slot0.getUIName = function(slot0)
	local slot1
	slot1 = slot0.contextData.voteGroup

	if slot1:IsFunMetaRace() then
		return "FinalsRaceRankForMeta"
	elseif slot1:IsFunSireRace() then
		return "FinalsRaceRankForSire"
	elseif slot1:IsFunKidRace() then
		return "FinalsRaceRankForKid"
	else
		assert(false)
	end
end

return slot0
