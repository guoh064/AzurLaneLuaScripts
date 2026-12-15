slot0 = class("IslandManagePage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandManageUI"
end

slot0.OnLoaded = function(slot0)
	setText(slot0._tf:Find("top/title/Text"), i18n("island_manage_title"))

	slot1 = slot0._tf:Find("window/view/content")
	slot2 = slot1:Find("tpl")

	setText(slot2:Find("bg/event/Text"), i18n("island_manage_sp_event"))
	setText(slot2:Find("bg/status/prepare/Text"), i18n("island_manage_no_work"))
	setText(slot2:Find("bg/status/end/Text"), i18n("island_manage_end_work"))
	setText(slot2:Find("btns/opening/Text"), i18n("island_manage_view"))
	setText(slot2:Find("btns/close/Text"), i18n("island_manage_result"))

	slot0.uiList = UIItemList.New(slot1, slot2)
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventInit then
			onButton(slot0_1, slot2:Find("btns/prepare"), function ()
				slot0_1:OpenPage(IslandRestaurantPage, slot0_1.restIds[slot1_2 + 1])
			end, SFX_PANEL)
			onButton(slot0_1, slot2:Find("btns/opening"), function ()
				slot0_1:OpenPage(IslandRestaurantPage, slot0_1.restIds[slot1_2 + 1])
			end, SFX_PANEL)
			onButton(slot0_1, slot2:Find("btns/close"), function ()
				slot0_1:OpenPage(IslandRestaurantPage, slot0_1.restIds[slot1_2 + 1])
			end, SFX_PANEL)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdataRest(slot1_2, slot2)
		end
	end)

	slot0_1.restIds = pg.island_manage_restaurant.all
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(IslandManageAgecny.UPDATE_RESTAURANT, slot0.Flush)
	slot0:AddListener(IslandManageAgecny.ADD_RESTAURANT, slot0.Flush)
	slot0:AddListener(IslandManageAgecny.ON_DAILY_REFRESH, slot0.Flush)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(IslandManageAgecny.UPDATE_RESTAURANT, slot0.Flush)
	slot0:RemoveListener(IslandManageAgecny.ADD_RESTAURANT, slot0.Flush)
	slot0:RemoveListener(IslandManageAgecny.ON_DAILY_REFRESH, slot0.Flush)
end

slot0.OnShow = function(slot0_1)
	local slot2, slot1_1
	slot0_1:BlurPanel()
	slot0_1:Flush()

	slot1_1 = {}
	slot2 = slot0_1.uiList

	slot2:eachActive(function (slot0, slot1_2)
		slot1_2:GetComponent(typeof(CanvasGroup)).alpha = 0

		table.insert(slot1_1, function (slot0_3)
			local slot1
			slot1 = slot1_2
			slot1 = slot1:GetComponent(typeof(Animation))

			slot1:Play()

			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				slot0_3()
			end, 0.05, nil)
		end)
	end)
	seriesAsync(slot1_1)
end

slot0.OnEnable = function(slot0)
	slot0:Flush()
end

slot0.Flush = function(slot0_1)
	slot0_1:StopTimer()

	slot0_1.rests = getProxy(IslandProxy):GetIsland():GetManageAgency():GetRestaurants()

	table.sort(slot0_1.restIds, CompareFuncs({
		function (slot0)
			return slot0_1.rests[slot0] and 0 or 1
		end,
		function (slot0)
			return slot0
		end
	}))
	slot0_1.uiList:align(#slot0_1.restIds)
	slot0_1:StartTimer()
	slot0_1:UpdateTime()
end

slot0.UpdataRest = function(slot0, slot1, slot2)
	local slot5
	slot3 = slot0.restIds[slot1 + 1]
	slot4 = pg.island_manage_restaurant[slot3]
	slot2.name = slot3

	LoadImageSpriteAsync("island/islandrestaurant/" .. slot4.icon, "", slot2:Find("bg"))
	setText(slot2:Find("bg/name/Text"), slot4.name)
	setText(slot2:Find("bg/name_en/Text"), slot4.name_en)

	slot5 = slot0.rests[slot3]
	slot6 = not slot5

	setActive(slot2:Find("bg/rank"), not slot6)
	setActive(slot2:Find("bg/lock"), slot6)
	setActive(slot2:Find("bg/event"), not slot6)
	setActive(slot2:Find("bg/status"), not slot6)
	setActive(slot2:Find("btns"), not slot6)

	if slot5 then
		slot7 = slot5:getConfig("opening_number")
		slot8 = slot5:GetRemainCnt()

		setText(slot2:Find("btns/prepare/Text"), string.format("%s(%d/%d)", i18n("island_manage_prepare"), slot8, slot7))
		setText(slot2:Find("btns/end/Text"), string.format("%s(%d/%d)", i18n("island_manage_daily_cnt_tip"), slot8, slot7))
		LoadImageSpriteAsync("island/islandrestaurant/" .. slot5:GetRankIcon(), "", slot2:Find("bg/rank"))
		setActive(slot2:Find("bg/event"), slot5:GetEventInfo() ~= 0)
		slot0:UpdataStatusInfo(slot2, slot5)
	end
end

slot0.UpdataStatusInfo = function(slot0, slot1, slot2)
	local slot5, slot3_1
	slot3_1 = slot2:GetStatus()

	setActive(slot1:Find("bg/status/prepare"), slot3_1 == IslandRestaurant.STATUS.PREPARE)
	setActive(slot1:Find("bg/status/opening"), slot3_1 == IslandRestaurant.STATUS.OPENING or slot3_1 == IslandRestaurant.STATUS.CLOSE)
	setActive(slot1:Find("bg/status/end"), slot3_1 == IslandRestaurant.STATUS.END)

	if slot3_1 == IslandRestaurant.STATUS.OPENING then
		slot5 = pg.TimeMgr.GetInstance()

		setText(slot1:Find("bg/status/opening/Text"), slot5:DescCDTime(slot2:GetEndTime() - slot5:GetServerTime()))
	elseif slot3_1 == IslandRestaurant.STATUS.CLOSE then
		setText(slot1:Find("bg/status/opening/Text"), "00:00:00")
	end

	eachChild(slot1:Find("btns"), function (slot0)
		setActive(slot0, slot0.name == slot3_1)
	end)
end

slot0.UpdateTime = function(slot0_1)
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

slot0.StartTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0.StopTimer = function(slot0)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.OnHide = function(slot0)
	slot0:StopTimer()
	slot0:UnBlurPanel()
end

slot0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0.OnDestroy = function(slot0)
	slot0:OnHide()
end

return slot0
