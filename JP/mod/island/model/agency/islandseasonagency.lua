local slot0_0
slot0_0 = class("IslandSeasonAgency", import(".IslandBaseAgency"))
slot0_0.ADD_PT = "IslandSeasonAgency.ADD_PT"
slot0_0.TW_SEASON_START = 4

slot0_0.OnInit = function(slot0, slot1)
	slot0.season = IslandSeason.New(slot1.season)
	slot0.reviews = {}
	slot2 = ipairs
	slot3 = slot1.season_review_list or {}

	for slot5, slot6 in slot2(slot3) do
		slot0.reviews[slot6.id] = IslandSeasonReview.New(slot6)
	end
end

slot0_0.NeedReset = function(slot0)
	return slot0.season.id < slot0_0.GetCurrentSeason() and slot0.season:IsEnd()
end

slot0_0.Reset = function(slot0, slot1)
	slot0.season = IslandSeason.New({
		id = slot0_0.GetCurrentSeason()
	})

	if slot1 then
		slot0.reviews[slot1.id] = slot1
	end
end

slot0_0.IsShowResetTip = function(slot0)
	return slot0.season:NeedTip()
end

slot0_0.SetResetTipFlag = function(slot0, slot1)
	slot0.season:SetTipFlag(slot1)
end

slot0_0.GetSeason = function(slot0)
	return slot0.season
end

slot0_0.AddPt = function(slot0, slot1)
	slot0.season:AddPt(slot1)
	slot0:DispatchEvent(slot0_0.ADD_PT)
end

slot0_0.GetReviewData = function(slot0, slot1)
	return slot0.reviews[slot1]
end

slot0_0.GetHighestRank = function(slot0)
	local slot1, slot7
	slot1 = math.huge

	for slot5, slot6 in pairs(slot0.reviews) do
		slot7 = slot6:GetRecordData(IslandSeasonReview.KEYS.PT_RANK)

		if slot7 < slot1 then
			slot1 = slot7
		end
	end

	return slot1
end

slot0_0.GetSeasonNum = function(slot0)
	return #underscore.keys(slot0.reviews) + (slot0.season:GetPt() > 0 and 1 or 0)
end

slot0_0.IsCurSeasonPtZero = function(slot0)
	return slot0.season:GetPt() == 0
end

slot0_0.GetCurrentSeason = function()
	return pg.island_set.season_now.key_value_int
end

slot0_0.seasonResetData = nil

slot0_0.AddResetData = function(slot0)
	slot0_0.seasonResetData = {
		awards = slot0.awards,
		pt = slot0.pt,
		seasonId = slot0.seasonId,
		rank = slot0.rank
	}
end

slot0_0.CheckReset = function()
	local slot0
	if slot0_0.seasonResetData then
		slot0 = Clone(slot0_0.seasonResetData)
		slot0_0.seasonResetData = nil

		return true, slot0
	else
		return false, nil
	end
end

return slot0_0
