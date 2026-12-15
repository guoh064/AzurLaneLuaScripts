local slot0_0
slot0_0 = class("VoteFinalsRaceShipsPageForRank", import(".VoteFinalsRaceShipsPage"))

slot0_0.getUIName = function(slot0)
	return "FinalsRaceShipsRank"
end

slot0_0.UpdateTop3 = function(slot0, slot1, slot2, slot3)
	slot0_0.super.UpdateTop3(slot0, slot1, slot2, slot3)
	setText(slot0.num1TF:Find("Text"), i18n("vote_lable_ship_votes", slot1 and slot0.voteGroup:GetVotes(slot1) or 0))
end

slot0_0.LoadPainting = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot0_1._loader

	slot3:GetPaintingPrefab({
		slot1_1,
		slot2_1,
		"pifu"
	}, true, function ()
		table.insert(slot0_1.loadedPaintings, {
			tr = slot1_1,
			painting = slot2_1
		})
	end)
end

return slot0_0
