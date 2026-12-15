local slot0_0
slot0_0 = class("BuildShipScene", import("...base.BaseUI"))
slot0_0.PAGE_BUILD = 1
slot0_0.PAGE_QUEUE = 2
slot0_0.PAGE_SUPPORT = 3
slot0_0.PAGE_UNSEAM = 4
slot0_0.PAGE_PRAY = 5
slot0_0.PAGE_NEWSERVER = 6
slot0_0.PROJECTS = {
	SPECIAL = "special",
	ACTIVITY = "new",
	HEAVY = "heavy",
	LIGHT = "light"
}

slot0_0.getResource = function(slot0)
	return table.insertto({
		"ui/al_bg01"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "BuildShipUI"
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.setPools = function(slot0, slot1)
	slot0.pools = {}

	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.pools, slot6)
	end
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.contextData.player = slot1
end

slot0_0.setUseItem = function(slot0, slot1)
	slot0.contextData.itemVO = slot1 or Item.New({
		count = 0,
		id = pg.ship_data_create_material[1].use_item
	})

	if slot0.poolsPage and slot0.poolsPage:GetLoaded() then
		slot0.poolsPage:UpdateItem(slot0.contextData.itemVO.count)
	end
end

slot0_0.setStartCount = function(slot0, slot1)
	slot0.contextData.startCount = slot1
end

slot0_0.setFlagShip = function(slot0, slot1)
	slot0.contextData.falgShip = slot1
end

slot0_0.RefreshActivityBuildPool = function(slot0, slot1)
	slot0.poolsPage:RefreshActivityBuildPool(slot1)
end

slot0_0.RefreshFreeBuildActivity = function(slot0)
	slot0.poolsPage:RefreshFreeBuildActivity()
	slot0.poolsPage:UpdateTicket()
end

slot0_0.RefreshRegularExchangeCount = function(slot0)
	slot0.poolsPage:RefreshRegularExchangeCount()
end

slot0_0.init = function(slot0)
	Input.multiTouchEnabled = false
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.topPanel = slot0.blurPanel:Find("adapt/top")
	slot1 = slot0.topPanel
	slot0.backBtn = slot1:Find("back_btn")
	slot0.toggles = {
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/build_btn"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/queue_btn"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/support_btn"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/unseam_btn"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/pray_btn"),
		slot0.blurPanel:Find("adapt/left_length/frame/tagRoot/other_build_btn")
	}
	slot0.tip = slot0.toggles[2]:Find("tip")
	slot0.contextData.msgbox = BuildShipMsgBox.New(slot0._tf, slot0.event)
	slot0.contextData.helpWindow = BuildShipHelpWindow.New(slot0._tf, slot0.event)
	slot0.poolsPage = BuildShipPoolsPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.supportShipPoolPage = SupportShipPoolPage.New(slot0._tf, slot0.event, slot0.contextData)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6, slot5_1, slot2_1
	slot0_1:OverlayPanel(slot0_1.blurPanel)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)

	slot1 = slot0_1.blurPanel
	slot1 = slot1:Find("adapt/left_length/stamp")
	slot4 = getProxy(TaskProxy)

	setActive(slot1, slot4:mingshiTouchFlagEnabled())

	slot5_1 = function()
		getProxy(TaskProxy):dealMingshiTouchFlag(11)
	end

	slot6 = SFX_CONFIRM

	onButton(slot0_1, slot1, slot5_1, slot6)

	for slot5_1, slot6 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot6, function (slot0)
			slot0_1:switchPage(slot5_1, slot0)
		end, SFX_PANEL)
	end

	slot2_1 = getProxy(ActivityProxy)
	slot3 = slot2_1:getActivityById(ActivityConst.ACTIVITY_PRAY_POOL)

	if slot3 and not slot3:isEnd() then
		setActive(slot0_1.toggles[slot0_0.PAGE_PRAY], true)
	else
		setActive(slot0_1.toggles[slot0_0.PAGE_PRAY], false)
	end

	if underscore.any(slot0_1.pools, function (slot0)
		local slot2
		slot2 = slot2_1:getBuildPoolActivity(slot0)

		return checkExist(slot2, {
			"getConfig",
			{
				"type"
			}
		}) == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD
	end) then
		setActive(slot0_1.toggles[slot0_0.PAGE_NEWSERVER], true)
	else
		setActive(slot0_1.toggles[slot0_0.PAGE_NEWSERVER], false)
	end

	slot4 = slot0_1.contextData.page or pg.SeriesGuideMgr.GetInstance():isRunning() and slot0_0.PAGE_BUILD or slot0_0.PAGE_NEWSERVER

	if not isActive(slot0_1.toggles[slot4]) then
		slot4 = slot0_0.PAGE_BUILD
	end

	triggerToggle(slot0_1.toggles[slot4], true)

	slot5 = slot0_1._loader

	slot5:GetPrefab("ui/al_bg01", "", true, function (slot0)
		slot0:SetActive(true)
		setParent(slot0, slot0_1._tf)
		slot0.transform:SetAsFirstSibling()
	end)
	TagTipHelper.SetFreeBuildMark()

	slot0_1.bulinTip = AprilFoolBulinSubView.ShowAprilFoolBulin(slot0_1, slot0_1.blurPanel)
end

slot0_0.checkPage = function(slot0)
	local slot1_1
	if slot0.contextData.msgbox and slot0.contextData.msgbox:GetLoaded() and slot0.contextData.msgbox:isShowing() then
		slot0.contextData.msgbox:Hide()
	end

	if slot0.contextData.helpWindow and slot0.contextData.helpWindow:GetLoaded() and slot0.contextData.helpWindow:isShowing() then
		slot0.contextData.helpWindow:Hide()
	end

	slot1_1 = getProxy(ActivityProxy)

	if underscore.any(slot0.pools, function (slot0)
		local slot2
		slot2 = slot1_1:getBuildPoolActivity(slot0)

		return checkExist(slot2, {
			"getConfig",
			{
				"type"
			}
		}) == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD
	end) then
		setActive(slot0.toggles[slot0_0.PAGE_NEWSERVER], true)
	else
		setActive(slot0.toggles[slot0_0.PAGE_NEWSERVER], false)
	end

	if not isActive(slot0.toggles[slot0_0.PAGE_NEWSERVER]) and slot0.contextData.page == slot0_0.PAGE_NEWSERVER then
		triggerToggle(slot0.toggles[slot0_0.PAGE_BUILD], true)
	else
		slot0.poolsPage:Flush(slot0.pools)
	end
end

slot0_0.switchPage = function(slot0, slot1, slot2)
	if slot2 then
		slot0.contextData.page = slot1 == slot0_0.PAGE_UNSEAM and slot0_0.PAGE_BUILD or slot1
	end

	if slot1 == slot0_0.PAGE_UNSEAM then
		if slot2 then
			slot0:emit(BuildShipMediator.OPEN_DESTROY)
		end
	elseif slot1 == slot0_0.PAGE_QUEUE then
		if slot2 then
			slot0:emit(BuildShipMediator.OPEN_PROJECT_LIST)
		else
			slot0:emit(BuildShipMediator.REMOVE_PROJECT_LIST)
		end
	elseif slot1 == slot0_0.PAGE_SUPPORT then
		slot0.supportShipPoolPage:ExecuteAction("ShowOrHide", slot2)

		if slot2 then
			slot0.supportShipPoolPage:ExecuteAction("Flush")
		end
	elseif slot1 == slot0_0.PAGE_BUILD then
		slot0.poolsPage:ExecuteAction("ShowOrHide", slot2)

		if slot2 then
			slot0.poolsPage:ExecuteAction("Flush", slot0.pools, false)
		end
	elseif slot1 == slot0_0.PAGE_NEWSERVER then
		slot0.poolsPage:ExecuteAction("ShowOrHide", slot2)

		if slot2 then
			slot0.poolsPage:ExecuteAction("Flush", slot0.pools, true)
		end
	elseif slot1 == slot0_0.PAGE_PRAY then
		if slot2 then
			slot0:emit(BuildShipMediator.OPEN_PRAY_PAGE)
		else
			slot0:emit(BuildShipMediator.CLOSE_PRAY_PAGE)
		end
	end
end

slot0_0.updateQueueTip = function(slot0, slot1)
	setActive(slot0.tip, slot1 > 0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.contextData.helpWindow:GetLoaded() and slot0.contextData.helpWindow:isShowing() then
		slot0.contextData.helpWindow:Hide()

		return
	end

	if slot0.contextData.msgbox:GetLoaded() and slot0.contextData.msgbox:isShowing() then
		slot0.contextData.msgbox:Hide()

		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.willExit = function(slot0)
	Input.multiTouchEnabled = true

	slot0.contextData.msgbox:Destroy()
	slot0.contextData.helpWindow:Destroy()
	slot0.poolsPage:Destroy()
	slot0.supportShipPoolPage:Destroy()
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
end

return slot0_0
