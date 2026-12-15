slot0 = class("IslandAchvDetailPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandAchvDetailUI"
end

slot0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3
	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/top/title/Text"), i18n("island_achievement_title"))

	slot2 = slot0_1._tf

	setText(slot2:Find("total/Text"), i18n("island_achv_total"))

	slot1 = slot0_1._tf
	slot0_1.totalTF = slot1:Find("total/value")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("toggles/content")
	slot0_1.typeUIList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot3 = slot0_1._tf

	setActive(slot3:Find("tpl"), false)

	slot3 = slot0_1._tf

	setText(slot3:Find("tpl/status/get/Text"), i18n("handbook_claim"))

	slot3 = slot0_1._tf

	setText(slot3:Find("tpl/status/got/Text"), i18n("handbook_finished"))

	slot2 = slot0_1._tf
	slot2 = slot2:Find("view")
	slot0_1.scrollRect = slot2:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1 = slot0_1.typeUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitToggle(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateToggle(slot1, slot2)
		end
	end)

	slot0_1.typeIds = pg.island_achievement_group.all
	slot0_1.cards = {}
end

slot0.InitToggle = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot0_1.typeIds[slot1 + 1]
	slot2_1.name = slot3_1
	slot4 = pg.island_achievement_group[slot3_1]

	LoadImageSpriteAtlasAsync("islandachievement", slot4.icon, slot2_1:Find("icon"), true)
	setText(slot2_1:Find("name"), slot4.name)
	onToggle(slot0_1, slot2_1, function (slot0)
		if slot0 then
			slot2_1:GetComponent(typeof(Animation)):Play()

			slot0_1.showType = slot3_1

			slot0_1:FlushDetail()
		end
	end, SFX_PANEL)
end

slot0.UpdateToggle = function(slot0, slot1, slot2)
	local slot5
	slot5 = {}

	for slot9, slot10 in ipairs(pg.island_achievement_group[slot0.typeIds[slot1 + 1]].achievement_list) do
		for slot15, slot16 in ipairs(slot0.achvAgency:GetGroup(slot10):GetSortAchvList()) do
			table.insert(slot5, slot16)
		end
	end

	setActive(slot2:Find("name/tip"), underscore.any(slot5, function (slot0)
		return slot0:GetStatus() == IslandAchievement.STATUS.GET
	end))
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_GET_ACHV_AWARD_DONE, slot0.OnGetAchvAwardDone)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_GET_ACHV_AWARD_DONE, slot0.OnGetAchvAwardDone)
end

slot0.OnShow = function(slot0, slot1)
	slot0.showType = slot1 or pg.island_achievement_group.all[1]

	slot0:Flush()
end

slot0.Flush = function(slot0)
	slot0.achvAgency = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	setText(slot0.totalTF, #slot0.achvAgency:GetGotList() .. "/" .. slot0.achvAgency:GetTotalCnt())
	slot0.typeUIList:align(#slot0.typeIds)
	triggerToggle(slot0.typeUIList.container:Find(tostring(slot0.showType)), true)
end

slot0.FlushDetail = function(slot0_1)
	slot0_1.showGroupIds = pg.island_achievement_group[slot0_1.showType].achievement_list
	slot0_1.showAchvList = underscore.map(slot0_1.showGroupIds, function (slot0)
		local slot3
		slot3 = underscore.select(slot0_1.achvAgency:GetGroup(slot0):GetSortAchvList(), function (slot0)
			return not slot0:IsHideType() or slot0:GetStatus() == IslandAchievement.STATUS.GET
		end)

		return underscore.detect(slot3, function (slot0)
			return slot0:GetStatus() ~= IslandAchievement.STATUS.GOT
		end) or slot3[#slot3]
	end)

	table.sort(slot0_1.showAchvList, CompareFuncs({
		function (slot0)
			return slot0:GetStatus() == IslandAchievement.STATUS.GET and 0 or 1
		end,
		function (slot0)
			return slot0:GetStatus() == IslandAchievement.STATUS.GOT and 1 or 0
		end,
		function (slot0)
			return slot0.id
		end
	}))

	slot0_1.scrollRect.enabled = true

	slot0_1.scrollRect:SetTotalCount(#slot0_1.showAchvList, 0)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandAchievementCard.New(slot1, slot0_1)
	slot0_1.cards[slot1] = slot2_1

	onButton(slot0_1, slot2_1.getBtn, function ()
		slot2_1._tf:GetComponent(typeof(Animation)):Play()
		slot0_1:emit(IslandMediator.GET_ACHIEVEMENT_AWARD, {
			slot2_1.achv.id
		})
	end, SFX_PANEL)
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.showAchvList[slot1 + 1]

	if slot4 then
		slot3:Update(slot4)
	end
end

slot0.OnGetAchvAwardDone = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot1.id

	slot3_1 = function()
		for slot3, slot4 in pairs(slot0_1.cards) do
			if slot4.achv.id == slot2_1 then
				return slot4
			end
		end
	end

	seriesAsync({
		function (slot0)
			local slot1
			slot1 = slot3_1()

			if slot1 then
				slot1:PlayStageAnim(slot2_1, slot0)
			else
				slot0()
			end
		end
	}, function ()
		slot0_1.achvAgency = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

		setText(slot0_1.totalTF, #slot0_1.achvAgency:GetGotList() .. "/" .. slot0_1.achvAgency:GetTotalCnt())
		slot0_1.typeUIList:align(#slot0_1.typeIds)
		slot0_1:FlushDetail()
	end)
end

slot0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

return slot0
