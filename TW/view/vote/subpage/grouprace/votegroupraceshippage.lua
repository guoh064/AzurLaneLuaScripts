local slot0_0
slot0_0 = class("VoteGroupRaceShipPage", import("..PreRace.VotePreRaceShipPage"))

slot0_0.getUIName = function(slot0)
	return "GroupRaceShips"
end

slot0_0.onInitItem = function(slot0_1, slot1)
	local slot2_1
	slot0_0.super.onInitItem(slot0_1, slot1)

	slot2_1 = slot0_1.voteItems[slot1]

	onButton(slot0_1, slot2_1.go, function ()
		if slot0_1.CallBack and slot0_1.phase == VoteGroup.VOTE_STAGE then
			slot0_1.CallBack(slot2_1, slot2_1.voteShip.votes)
		end
	end, SFX_PANEL)
end

slot0_0.UpdateShips = function(slot0, slot1, slot2)
	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
