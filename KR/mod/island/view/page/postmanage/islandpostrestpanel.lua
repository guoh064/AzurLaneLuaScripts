local slot0_0
slot0_0 = class("IslandPostRestPanel", import("view.base.BaseSubView"))
slot0_0.MAX_ASSISTANT_CNT = 2
slot0_0.MAX_SHELF_CNT = 5
slot0_0.ScrollValue = 0

slot0_0.getUIName = function(slot0)
	return "IslandPostRestPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.scrollTF = slot0._tf:Find("view")
	slot1 = slot0._tf:Find("view/content")
	slot2 = slot1:Find("tpl")

	setText(slot2:Find("btns/opening/Text"), i18n("island_manage_view"))
	setText(slot2:Find("btns/close/Text"), i18n("island_manage_result"))
	setText(slot2:Find("btns/lock/Text"), i18n("word_lock"))
	setText(slot2:Find("name/event/Text"), i18n("island_post_event_label"))

	slot0.uiList = UIItemList.New(slot1, slot2)
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_1.restIds = pg.island_set.post_manage_operate.key_value_varchar
	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)
	onScroll(slot0_1, slot0_1.scrollTF, function (slot0)
		slot0_0.ScrollValue = slot0.x
	end)
end

slot0_0.TriggerEvent = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = -1

	for slot6, slot7 in ipairs(slot0.restIds) do
		if slot7 == slot1 then
			slot2_1 = slot6

			break
		end
	end

	if slot2_1 < 0 then
		return
	end

	slot3 = slot0.uiList

	slot3:eachActive(function (slot0, slot1)
		if slot0 + 1 == slot2_1 then
			triggerButton(slot1:Find("btns/opening"))
		end
	end)
end

slot0_0.InitItem = function(slot0_1, slot1_1, slot2)
	onButton(slot0_1, slot2:Find("btns/prepare"), function ()
		slot0_1:OpenRestaurant(slot0_1.restIds[slot1_1 + 1])
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("btns/opening"), function ()
		slot0_1:OpenRestaurant(slot0_1.restIds[slot1_1 + 1])
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("btns/close"), function ()
		slot0_1:OpenRestaurant(slot0_1.restIds[slot1_1 + 1])
	end, SFX_PANEL)
end

slot0_0.OpenRestaurant = function(slot0, slot1)
	slot0:emit(IslandMediator.OPEN_PAGE, "IslandRestaurantPage", {
		slot1,
		true
	})
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot9, slot10, slot5_1, slot8_1, slot6_1, slot7_1
	slot3 = slot0_1.restIds[slot1 + 1]
	slot2.name = slot3

	setText(slot2:Find("name"), pg.island_manage_restaurant[slot3].name)

	slot5_1 = slot0_1.rests[slot3]

	setActive(slot2:Find("lock"), not slot5_1)
	setActive(slot2:Find("btns/lock"), not slot5_1)
	setActive(slot2:Find("rank"), slot5_1)

	slot8_1 = slot2

	setActive(slot2.Find(slot8_1, "opening"), slot5_1 and slot5_1:GetStatus() == IslandRestaurant.STATUS.OPENING)

	if slot5_1 then
		slot6_1 = slot5_1:GetEventInfo()

		setActive(slot2:Find("name/event"), slot5_1:GetEventInfo() ~= 0)
	else
		setActive(slot2:Find("name/event"), false)
	end

	onButton(slot0_1, slot2:Find("name/event"), function ()
		slot0_1:emit(IslandPostManagePage.EVENT_SHOW_SP_EVENT_TIP, slot5_1, false)
	end, SFX_PANEL)

	slot6_1 = slot5_1 and slot5_1:GetAssistants() or {}

	UIItemList.StaticAlign(slot2:Find("ships"), slot2:Find("ships/tpl"), slot0_0.MAX_ASSISTANT_CNT, function (slot0, slot1, slot2)
		local slot3, slot4, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot6_1[slot1 + 1]
			slot4 = setActive

			slot4(slot2:Find("lock"), not slot3)

			slot4 = slot3 and slot3.shipId
			slot7 = slot2

			setActive(slot2.Find(slot7, "icon"), slot4 and slot4 ~= 0)

			if slot4 and slot4 ~= 0 then
				LoadImageSpriteAsync("squareicon/" .. IslandShip.StaticGetPrefab(slot4), "", slot2:Find("icon"))
			end
		end
	end)

	slot7_1 = slot5_1 and slot5_1:GetCommondities() or {}
	slot8_1 = slot5_1 and slot5_1:GetShelfCnt() or 0

	UIItemList.StaticAlign(slot2:Find("shelfs"), slot2:Find("shelfs/tpl"), slot0_0.MAX_SHELF_CNT, function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot7_1[slot1 + 1]

			setActive(slot2:Find("lock"), slot8_1 < slot1 + 1)
			setActive(slot2:Find("drop"), slot3)

			if slot3 then
				updateCustomDrop(slot2:Find("drop"), Drop.New({
					type = DROP_TYPE_ISLAND_ITEM,
					id = slot3.id,
					count = slot3.num
				}))
			end
		end
	end)

	if slot5_1 then
		slot9 = slot5_1:getConfig("opening_number")
		slot10 = slot5_1:GetRemainCnt()

		setText(slot2:Find("btns/prepare/Text"), string.format("%s(%d/%d)", i18n("island_manage_prepare"), slot10, slot9))
		setText(slot2:Find("btns/end/Text"), string.format("%s(%d/%d)", i18n("island_manage_daily_cnt_tip"), slot10, slot9))
		LoadImageSpriteAsync("island/islandrestaurant/" .. slot5_1:GetRankIcon(), "", slot2:Find("rank"), true)
		slot0_1:UpdataStatusInfo(slot2, slot5_1)
	end
end

slot0_0.UpdataStatusInfo = function(slot0, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot2:GetStatus()

	if slot3_1 == IslandRestaurant.STATUS.OPENING then
		slot4 = pg.TimeMgr.GetInstance()

		setText(slot1:Find("opening/Text"), slot4:DescCDTime(slot2:GetEndTime() - slot4:GetServerTime()))
	end

	eachChild(slot1:Find("btns"), function (slot0)
		setActive(slot0, slot0.name == slot3_1)
	end)
end

slot0_0.Show = function(slot0)
	slot0.super.Show(slot0)
	slot0:Flush()
	slot0:CheckEventTip()
	scrollTo(slot0.scrollTF, slot0_0.ScrollValue)
end

slot0_0.CheckEventTip = function(slot0)
	local slot2
	if not getProxy(SettingsProxy):ShouldTipIslandRestEvet() then
		return
	end

	slot2 = nil

	for slot6, slot7 in pairs(slot0.rests) do
		slot8 = slot7:GetEventInfo()

		if slot7:GetEventInfo() ~= 0 then
			slot2 = slot7

			break
		end
	end

	if slot2 then
		slot0:emit(IslandPostManagePage.EVENT_SHOW_SP_EVENT_TIP, slot2, true)
	end
end

slot0_0.Flush = function(slot0_1)
	slot0_1:StopTimer()

	slot0_1.rests = getProxy(IslandProxy):GetIsland():GetManageAgency():GetRestaurants()

	table.sort(slot0_1.restIds, CompareFuncs({
		function (slot0)
			return slot0_1.rests[slot0] and 0 or 1
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1.rests[slot0]

			return slot1 and slot0_1:GetStatusSortWeight(slot1:GetStatus()) or 999
		end,
		function (slot0)
			return slot0
		end
	}))
	slot0_1.uiList:align(#slot0_1.restIds)
	slot0_1:StartTimer()
	slot0_1:UpdateTime()
end

slot0_0.GetStatusSortWeight = function(slot0, slot1)
	return switch(slot1, {
		[IslandRestaurant.STATUS.CLOSE] = function ()
			return 1
		end,
		[IslandRestaurant.STATUS.PREPARE] = function ()
			return 2
		end,
		[IslandRestaurant.STATUS.OPENING] = function ()
			return 3
		end,
		[IslandRestaurant.STATUS.END] = function ()
			return 4
		end
	}, function ()
		return 999
	end)
end

slot0_0.UpdateTime = function(slot0_1)
	local slot1
	slot1 = slot0_1.uiList

	slot1:eachActive(function (slot0, slot1)
		local slot2
		slot2 = slot0_1.rests[slot0_1.restIds[slot0 + 1]]

		if slot2 then
			slot0_1:UpdataStatusInfo(slot1, slot2)
		end
	end)
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnHide = function(slot0)
	slot0:StopTimer()
end

slot0_0.OnDestroy = function(slot0)
	slot0:OnHide()
end

return slot0_0
