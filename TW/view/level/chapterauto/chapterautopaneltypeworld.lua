local slot0_0
slot0_0 = class("ChapterAutoPanelTypeWorld", import("view.base.BaseSubView"))
slot0_0.Listeners = {
	onUpdateStamina = "OnUpdateStamina"
}

slot0_0.getUIName = function(slot0)
	return "ChapterAutoPanelTypeWorld"
end

slot0_0.OnLoaded = function(slot0_1)
	for slot4, slot5_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot4] = function (...)
			slot0_0[slot5_1](slot0_1, ...)
		end
	end

	setText(slot0_1.uiStartBtn:Find("Text"), i18n("auto_battle_confirm_button"))
	setText(slot0_1.uiUtilTime:Find("header"), i18n("auto_battle_time_left"))
	setText(slot0_1.uiUtilCost:Find("header"), i18n("auto_battle_cost_extra"))
	setText(slot0_1.uiUtilTime:Find("header"), i18n("auto_battle_time_left"))
	setText(slot0_1.uiUtilCost:Find("header"), i18n("auto_battle_cost_extra"))
	setText(slot0_1.uiLeftProficiencyHeaderText, i18n("auto_battle_class_exp_head"))
	setText(slot0_1.uiUtilLevel:Find("title_bg/Text"), i18n("world_auto_plan_level"))
	setText(slot0_1.uiUtilCount:Find("title_bg/Text"), i18n("world_auto_plan_quantity"))
	setText(slot0_1.uiProficiency:Find("title_bg/Text"), i18n("auto_battle_base_loot"))
	setText(slot0_1.uiDrops:Find("title_bg/Text"), i18n("world_auto_plan_award"))
	setText(slot0_1.uiUtilLevel:Find("toggles/until_3/Text"), i18n("world_auto_level_less_3"))
	setText(slot0_1.uiUtilLevel:Find("toggles/4/Text"), "4")
	setText(slot0_1.uiUtilLevel:Find("toggles/5/Text"), "5")
	setText(slot0_1.uiUtilLevel:Find("toggles/all/Text"), i18n("world_auto_level_all"))

	slot0_1.ticketUIList = UIItemList.New(slot0_1.uiTicketTF, slot0_1.uiTicketTF:Find("tpl"))
	slot0_1.awardUIList = UIItemList.New(slot0_1.uiRightAwardContentTF, slot0_1.uiRightAwardContentTF:Find("item"))
end

slot0_0.InitData = function(slot0)
	slot0.mapDic = nowWorld():GetDelegateMapDic()
	slot0.countMax = getGameset("world_auto_battle_map_limit")[1]
	slot0.needTicket = false

	setActive(slot0.uiUtilCost:Find("Image_1"), slot0.needTicket)
end

slot0_0.CheckHazardInFilter = function(slot0, slot1_1)
	for slot5, slot6 in pairs(slot0.toggleDic) do
		if slot6 and switch(slot5, {
			until_3 = function ()
				return slot1_1 < 4
			end,
			["4"] = function ()
				return slot1_1 == 4
			end,
			["5"] = function ()
				return slot1_1 == 5
			end,
			["6"] = function ()
				return slot1_1 == 6
			end,
			all = function ()
				return true
			end
		}) then
			return true
		end
	end

	return false
end

slot0_0.CheckToggles = function(slot0_1)
	local slot1, slot2, slot3, slot5
	slot1 = {}

	for slot5, slot6 in pairs(slot0_1.toggleDic) do
		if slot6 then
			table.insert(slot1, slot5)
		end
	end

	if #slot1 == 0 or #slot1 >= slot0_1.uiUtilLevel:Find("toggles").childCount - 1 then
		slot0_1.toggleDic = {
			all = true
		}
	else
		slot0_1.toggleDic = {}

		for slot5, slot6 in ipairs(slot1) do
			slot0_1.toggleDic[slot6] = true
		end
	end

	slot3 = slot0_1.uiUtilLevel
	slot5 = "toggles"

	eachChild(slot3:Find(slot5), function (slot0, slot1)
		triggerToggle(slot0, tobool(slot0_1.toggleDic[slot0.name]))
	end)

	slot0_1.filterMaps = {}

	for slot5, slot6 in pairs(slot0_1.mapDic) do
		if slot0_1:CheckHazardInFilter(slot5) then
			table.insertto(slot0_1.filterMaps, slot6)
		end
	end

	table.sort(slot0_1.filterMaps, CompareFuncs({
		function (slot0)
			return slot0:GetDanger()
		end,
		function (slot0)
			return slot0.id
		end
	}))

	slot2 = math.min(slot0_1.countMax, #slot0_1.filterMaps)
	slot3 = math.min(slot2, slot0_1.countMaps or 0)
	slot0_1.countMaps = nil

	slot0_1:SetSlider(slot3)
	setSlider(slot0_1.uiUtilCount:Find("Slider"), 0, slot2, slot3)
end

slot0_0.SetSlider = function(slot0, slot1)
	local slot3, slot5, slot6, slot12
	slot1 = calcFloor(slot1)

	if slot0.countMaps == slot1 then
		return
	end

	slot0.countMaps = slot1

	setText(slot0.uiUtilCount:Find("Slider/Text"), string.format("%d/%d", slot0.countMaps, math.min(slot0.countMax, #slot0.filterMaps)))

	slot5 = 0
	slot0.expCount = slot5
	slot0.timeCount = 0
	slot0.bookCount = 0
	slot0.staminaCount = 0
	slot0.awards = {}

	for slot5 = 1, slot0.countMaps do
		slot7 = pg.world_auto_statistics[slot0.filterMaps[slot5].id]
		slot0.staminaCount = slot0.staminaCount + slot7.oil_limit
		slot0.bookCount = slot0.bookCount + 1
		slot0.timeCount = slot0.timeCount + slot7.time_correction
		slot0.expCount = slot0.expCount + slot7.drop_expbook

		table.insertto(slot0.awards, slot7.award_display)
	end

	setText(slot0.uiUtilCost:Find("value"), string.format("<icon name=stamina h=0.8 w=0.8 /><color=%s>%s×%d</color>", slot0.staminaMgr:GetTotalStamina() < slot0.staminaCount and COLOR_RED or COLOR_GREEN, i18n("world_ap"), slot0.staminaCount))

	slot3 = ChapterAutoTicket.GetDrop(ChapterAutoTicket.TYPE.WORLD)
	slot3.count = slot0.bookCount

	setText(slot0.uiUtilCost:Find("value_1"), slot0.needTicket and string.format("<icon name=ticket h=0.8 w=0.8 /><color=%s>%s×%d</color>", slot0.ownTicketCnt < slot3.count and COLOR_RED or COLOR_GREEN, slot3:getName(), slot3.count) or "")
	setText(slot0.uiUtilTime:Find("time"), pg.TimeMgr.GetInstance():DescCDTime(slot0.timeCount))
	setText(slot0.uiLeftProficiencyText, slot0.expCount)

	slot5 = {}
	slot6 = {}

	for slot10, slot11 in ipairs(slot0.awards) do
		slot12 = Drop.New({
			count = 0,
			type = slot11[1],
			id = slot11[2]
		})

		if not slot5[slot12.type .. "_" .. slot12.id] then
			slot5[slot12.type .. "_" .. slot12.id] = slot12

			table.insert(slot6, slot12)
		end
	end

	slot0.awards = slot6

	slot0.awardUIList:align(#slot0.awards)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1.toggleDic = {}
	slot2 = slot0_1.uiUtilLevel

	eachChild(slot2:Find("toggles"), function (slot0, slot1)
		local slot2_2
		slot2_2 = slot0.name

		onToggle(slot0_1, slot0, function (slot0)
			if tobool(slot0_1.toggleDic[slot2_2]) == slot0 then
				return
			end

			if slot2_2 == "all" then
				slot0_1.toggleDic = {
					all = true
				}
			else
				slot0_1.toggleDic[slot2_2] = slot0
				slot0_1.toggleDic.all = false
			end

			slot0_1:CheckToggles()
		end, SFX_PANEL)
	end)

	slot3 = slot0_1.uiUtilCount

	onSlider(slot0_1, slot3:Find("Slider"), function (slot0)
		slot0_1:SetSlider(slot0)
		setSlider(slot0_1.uiUtilCount:Find("Slider"), 0, math.min(slot0_1.countMax, #slot0_1.filterMaps), calcFloor(slot0))
	end)

	slot1 = slot0_1.ticketUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.ticketList[slot1 + 1]

			setText(slot2:Find("Text"), slot3:GetCount())

			slot4 = slot3:IsForever()

			setActive(slot2:Find("time"), not slot4)

			if not slot4 then
				slot5 = slot3:GetRemainTime()
				slot6 = slot5 > 86400

				setText(slot2:Find("time/Text"), i18n(slot6 and "auto_battle_book_day" or "auto_battle_book_hour", math.floor(slot5 / (slot6 and 86400 or 3600))))
			end
		end
	end)

	slot1 = slot0_1.awardUIList

	slot1:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.awards[slot1]

			updateDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
		end
	end)
	onButton(slot0_1, slot0_1.uiStartBtn, function ()
		if slot0_1.countMaps < 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_times_zero"))

			return
		end

		if slot0_1.needTicket and slot0_1.ownTicketCnt < slot0_1.bookCount then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_not_enough_resource"))

			return
		end

		if slot0_1.staminaMgr:GetTotalStamina() < slot0_1.staminaCount then
			slot0_1.staminaMgr:Show()

			return
		end

		slot0_1:OnStart()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.Show = function(slot0, ...)
	slot0:BlurPanel(slot0._tf)
	slot0:RegisterStaminaMgr()
	slot0:Enter(...)
	slot0_0.super.Show(slot0)
end

slot0_0.Hide = function(slot0)
	slot0:UnOverlayPanel(slot0._tf, slot0.viewComponent.rtPanelList)
	slot0:RemoveStaminaMgr()
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

slot0_0.RegisterStaminaMgr = function(slot0)
	slot0:RemoveStaminaMgr()

	slot0.staminaMgr = nowWorld().staminaMgr

	slot0.staminaMgr:AddListener(WorldStaminaManager.EventUpdateStamina, slot0.onUpdateStamina)
end

slot0_0.RemoveStaminaMgr = function(slot0)
	if not slot0.staminaMgr then
		return
	end

	slot0.staminaMgr:RemoveListener(WorldStaminaManager.EventUpdateStamina, slot0.onUpdateStamina)

	slot0.staminaMgr = nil
end

slot0_0.OnUpdateStamina = function(slot0)
	slot0:RefreshView()
end

slot0_0.Enter = function(slot0)
	slot0:InitData()

	slot0.ticketCnt = 0

	slot0:RefreshTickets()

	slot0.toggleDic = {
		all = true
	}

	slot0:CheckToggles()
end

slot0_0.RefreshView = function(slot0)
	slot0:Enter()
end

slot0_0.RefreshTickets = function(slot0)
	slot1 = getProxy(ChapterAutoProxy)
	slot0.ticketList = slot1:GetTicketListByType(ChapterAutoTicket.TYPE.WORLD)

	table.sort(slot0.ticketList, CompareFuncs({
		function (slot0)
			return slot0.id
		end
	}))
	slot0.ticketUIList:align(#slot0.ticketList)

	slot0.ownTicketCnt = slot1:GetValidTicketCntByType(ChapterAutoTicket.TYPE.WORLD)
end

slot0_0.OnStart = function(slot0, slot1)
	pg.m02:sendNotification(GAME.START_WORLD_CHAPTER_AUTO, {
		type = ChapterAutoProxy.TYPE.WORLD,
		list = underscore(slot0.filterMaps):chain():first(slot0.countMaps):map(function (slot0)
			return slot0.id
		end):value(),
		needTicket = slot0.needTicket
	})
end

return slot0_0
