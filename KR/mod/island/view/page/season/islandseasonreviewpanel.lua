local slot0_0
slot0_0 = class("IslandSeasonReviewPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandSeasonReviewPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot1 = slot0._tf:Find("content")
	slot0.leftPanel = slot1:Find("left")
	slot0.titleImg = slot0._tf:Find("content/left/Image"):GetComponent(typeof(Image))
	slot0.seasonNumImg = slot0._tf:Find("content/left/num"):GetComponent(typeof(Image))
	slot0.infoPanel = slot1:Find("infos")
	slot0.emptyTF = slot1:Find("empty")

	setText(slot0.emptyTF:Find("Text"), i18n("island_season_review_miss"))
	setText(slot0.infoPanel:Find("season/title/Text"), i18n("island_season_title"))
	setText(slot0.infoPanel:Find("prod/title/Text"), i18n("island_season_review_produce"))
	setText(slot0.infoPanel:Find("relax/title/Text"), i18n("island_season_review_relax"))

	slot0.switchPanel = IslandSeasonSwitchPanel.New(slot0._tf)
	slot2 = slot0.infoPanel
	slot0.iconTF = slot2:Find("island/icon_mask/icon")
	slot5 = "relax/list"
	slot0.infoTFs = {
		slot0.infoPanel:Find("island/list"),
		slot0.infoPanel:Find("season/list"),
		slot0.infoPanel:Find("prod/list"),
		slot0.infoPanel:Find(slot5)
	}

	for slot5, slot6 in ipairs(slot0.infoTFs) do
		eachChild(slot6, function (slot0)
			setText(slot0:Find("name"), IslandSeasonReview.KEY2NAME[tonumber(slot0.name)])
		end)
	end
end

slot0_0.OnInit = function(slot0)
	slot0.newestId = IslandSeasonAgency.GetCurrentSeason() - 1
	slot0.rankType = PowerRank.TYPE_ISLAND_SEASON_PT
	slot0.playerRankVOs = {}
end

slot0_0.Show = function(slot0)
	slot0.super.Show(slot0)
	slot0:Flush(slot0.newestId)
	IslandSeasonRedDotHelper.UpdateEnterReview()
	slot0:emit(IslandSeasonPage.UPDATE_REDDOT, IslandSeasonPage.PAGE_REVIEW)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0.switchPanel:ExecuteAction("Hide")
end

slot0_0.Flush = function(slot0_1, slot1)
	local slot4, slot2_1
	slot2_1 = getProxy(IslandProxy):GetIsland():GetSeasonAgency():GetReviewData(slot1)

	setActive(slot0_1.emptyTF, not slot2_1)
	setActive(slot0_1.infoPanel, slot2_1)

	if slot2_1 then
		for slot6, slot7 in ipairs(slot0_1.infoTFs) do
			eachChild(slot7, function (slot0)
				setText(slot0:Find("value"), slot2_1:GetRecordData(tonumber(slot0.name)))
			end)
		end
	end

	slot0_1.seasonId = slot1

	if not slot0_1.playerRankVOs[slot1] or getProxy(BillboardProxy):canFetch(slot0_1.rankType, slot0_1.seasonId) then
		slot0_1:emit(IslandMediator.ON_GET_SEASON_RANK, slot0_1.rankType, slot0_1.seasonId)
	else
		slot0_1:UpdataIcon()
	end

	slot4 = slot0_1.switchPanel

	slot4:ExecuteAction("Show", slot1, function (slot0)
		slot0_1:Flush(slot0)
	end)

	slot0_1.titleImg.sprite = GetSpriteFromAtlas("ui/IslandSeasonTheme" .. slot1 .. "_atlas", "title")
	slot0_1.seasonNumImg.sprite = GetSpriteFromAtlas("ui/IslandSeasonTheme" .. slot1 .. "_atlas", "num")
end

slot0_0.UpdateRankVOs = function(slot0, slot1, slot2, slot3)
	slot0.playerRankVOs[slot1] = slot3
end

slot0_0.UpdataIcon = function(slot0)
	if slot0.playerRankVOs[slot0.seasonId] then
		-- Nothing
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.switchPanel then
		slot0.switchPanel:Destroy()

		slot0.switchPanel = nil
	end
end

return slot0_0
