local slot0_0
slot0_0 = class("VoteFinalsRaceShipsPageForRank", import(".VoteFinalsRaceShipsPage"))

slot0_0.getUIName = function(slot0)
	return "FinalsRaceShipsRank"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.loadedPaintings = {}
end

slot0_0.UpdateTop3 = function(slot0, slot1, slot2, slot3)
	slot0:ClearPaintings()
	slot0_0.super.UpdateTop3(slot0, slot1, slot2, slot3)
	setText(slot0.num1TF:Find("Text"), i18n("vote_lable_ship_votes", slot1 and slot0.voteGroup:GetVotes(slot1) or 0))
end

slot0_0.LoadPainting = function(slot0_1, slot1_1, slot2_1)
	setPaintingPrefabAsync(slot1_1, slot2_1, "pifu", function ()
		table.insert(slot0_1.loadedPaintings, {
			tr = slot1_1,
			painting = slot2_1
		})
	end)
end

slot0_0.ClearPaintings = function(slot0)
	for slot4, slot5 in ipairs(slot0.loadedPaintings) do
		retPaintingPrefab(slot5.tr, slot5.painting)
	end

	slot0.loadedPaintings = {}
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0:ClearPaintings()
end

return slot0_0
