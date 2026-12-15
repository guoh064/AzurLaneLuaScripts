local slot0_0
slot0_0 = class("VotePreRaceRankPage", import("....base.BaseSubView"))
slot0_0.RANK_DISPLAY_COUNT = 15

slot0_0.getUIName = function(slot0)
	return "PreRaceRank"
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.uiitemlist = UIItemList.New(slot0_1._tf:Find("content"), slot0_1._tf:Find("content/tpl"))
	slot0_1.prevBtn = slot0_1._tf:Find("prev")
	slot0_1.nextBtn = slot0_1._tf:Find("next")
	slot0_1.tip = slot0_1._tf:Find("tip")
	slot0_1.title1 = slot0_1._tf:Find("stages/title1")
	slot0_1.title2 = slot0_1._tf:Find("stages/title2")
	slot0_1.rankTitle = slot0_1._tf:Find("titles/rank_title")

	onButton(slot0_1, slot0_1.nextBtn, function ()
		local slot0
		slot0 = slot0_1.page + 1

		if slot0_1.maxPage < slot0 then
			slot0 = 1
		end

		slot0_1.page = slot0

		slot0_1:initRank(slot0_1.page)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevBtn, function ()
		local slot0
		slot0 = slot0_1.page - 1

		if slot0 <= 0 then
			slot0 = slot0_1.maxPage
		end

		slot0_1.page = slot0

		slot0_1:initRank(slot0_1.page)
	end, SFX_PANEL)
	setText(slot0_1._tf:Find("titles/rank_title"), i18n("vote_label_rank"))
	setText(slot0_1._tf:Find("tip"), i18n("vote_label_rank_fresh_time_tip"))
end

slot0_0.initRank = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = (slot1 - 1) * slot0_0.RANK_DISPLAY_COUNT
	slot3_1 = slot0_1.voteShips

	slot0_1.uiitemlist:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1 + slot1 + 1
			slot4 = slot3_1[slot3]

			if slot4 then
				slot0_1:UpdateShipInfo(slot2, slot4:getShipName(), slot3)
			end

			setActive(slot2, slot4)
		end
	end)
	slot0_1.uiitemlist:align(slot0_0.RANK_DISPLAY_COUNT)
	slot0_1:UpdateTitle()
end

slot0_0.UpdateShipInfo = function(slot0, slot1, slot2, slot3)
	slot5 = slot0.voteGroup:GetRiseColor(slot3)

	setText(slot1:Find("Text"), setColorStr(shortenString(slot2, 9), slot5))
	setText(slot1:Find("number"), setColorStr(slot3, slot5))
end

slot0_0.UpdateTitle = function(slot0)
	slot2 = slot0.voteGroup:getConfig("next_round_number")

	setActive(slot0.rankTitle, true)
end

slot0_0.Update = function(slot0, slot1)
	slot0.voteGroup = slot1
	slot0.voteShips = slot1:getList()
	slot0.page = 1
	slot0.maxPage = math.ceil(#slot0.voteShips / slot0_0.RANK_DISPLAY_COUNT)
	slot0.phase = slot1:GetStage()

	setActive(slot0.title1, slot0.phase == VoteGroup.VOTE_STAGE)
	setActive(slot0.title2, slot0.phase ~= VoteGroup.VOTE_STAGE)
	setActive(slot0.tip, slot0.phase == VoteGroup.VOTE_STAGE)
	slot0:UpdateTitle()
	slot0:initRank(slot0.page)
	slot0:Show()
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
