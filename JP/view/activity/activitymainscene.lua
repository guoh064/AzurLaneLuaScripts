local slot0_0, slot1_0
slot0_0 = class("ActivityMainScene", import("..base.BaseUI"))
slot0_0.LOCK_ACT_MAIN = "ActivityMainScene:LOCK_ACT_MAIN"
slot0_0.UPDATE_ACTIVITY = "ActivityMainScene:UPDATE_ACTIVITY"
slot0_0.GET_PAGE_BGM = "ActivityMainScene.GET_PAGE_BGM"
slot0_0.FLUSH_TABS = "ActivityMainScene.FLUSH_TABS"

slot0_0.getResource = function(slot0)
	local slot2, slot8, slot10, slot1_1
	slot1_1 = {
		"activitybanner",
		"activityuitable",
		"ui/ActivitybonusWindow",
		"ui/ActivitybonusWindow_nonPt",
		"ui/ChargeTipUI",
		"ui/MonthCardTipWindow",
		"ui/GiftPackageTipWindow",
		"ui/CrusingTipWindow",
		"ui/iconcolorful",
		"activitybanner/empty",
		"activityuitable/activity_text",
		"activityuitable/activity_text_selected"
	}

	slot2 = function(slot0)
		if not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	for slot6, slot7 in ipairs(getProxy(ActivityProxy):getPanelActivities()) do
		slot8 = slot7:getConfig("title_res_tag")

		if noEmptyStr(slot8) then
			slot2("activityuitable/" .. slot8 .. "_text")
			slot2("activityuitable/" .. slot8 .. "_text_selected")
		end
	end

	for slot7, slot8 in ipairs(getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)) do
		slot10 = pg.activity_template[pg.activity_task_permanent[slot8].id].title_res_tag

		if noEmptyStr(slot10) then
			slot2("activityuitable/" .. slot10 .. "_text")
			slot2("activityuitable/" .. slot10 .. "_text_selected")
		end
	end

	for slot7, slot8 in ipairs(slot0_0.GetOnShowEntranceData()) do
		slot2("activitybanner/" .. slot8.banner)

		if HXSet.isHx() then
			slot2("activitybanner/" .. slot8.banner .. "_hx")
		end
	end

	table.insertto(slot1_1, slot0_0.super.getResource(slot0))

	return slot1_1
end

slot0_0.getUIName = function(slot0)
	return "ActivityMainUI"
end

slot0_0.PlayBGM = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.locked then
		return
	end

	for slot4, slot5 in pairs(slot0.windowList) do
		if isActive(slot5._tf) then
			slot0:HideWindow(slot5.class)

			return
		end
	end

	if slot0.awardWindow and slot0.awardWindow:GetLoaded() and slot0.awardWindow:isShowing() then
		slot0.awardWindow:Hide()

		return
	end

	for slot4, slot5 in pairs(slot0.pageDic) do
		if slot5.onBackPressed and slot5:onBackPressed() then
			return
		end
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot1_0 = nil

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1.entranceList = UIItemList.New(slot0_1.entranceContent, slot0_1.entranceTpl)
	slot0_1.windowList = {}
	slot0_1.awardWindow = AwardWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.chargeTipWindow = ChargeTipWindow.New(slot0_1._tf, slot0_1.event)

	setActive(slot0_1.tab, false)
	setActive(slot0_1.lockAll, false)
	setActive(slot0_1.permanentFinshMask, false)

	slot2 = slot0_1.permanentFinshMask

	setText(slot2:Find("piece/Text"), i18n("activity_permanent_tips2"))

	slot3 = slot0_1.permanentFinshMask

	onButton(slot0_1, slot3:Find("piece/arrow/Image"), function ()
		slot0_1:emit(ActivityMediator.FINISH_ACTIVITY_PERMANENT)
	end, SFX_PANEL)

	slot0_1.tabsList = UIItemList.New(slot0_1.tabs, slot0_1.tab)
	slot1 = slot0_1.tabsList

	slot1:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot5_2
			slot3_2 = slot0_1.activities[slot1 + 1]
			slot2.name = slot3_2.id
			slot4 = slot3_2:getConfig("title_res_tag")

			if slot4 then
				slot5_2 = slot2:Find("red")

				setImageSprite(slot2:Find("off/text"), GetSpriteFromAtlas("activityuitable/" .. slot4 .. "_text", "") or GetSpriteFromAtlas("activityuitable/activity_text", ""), true)
				setImageSprite(slot2:Find("on/text"), GetSpriteFromAtlas("activityuitable/" .. slot4 .. "_text_selected", "") or GetSpriteFromAtlas("activityuitable/activity_text_selected", ""), true)
				setActive(slot5_2, slot3_2:readyToAchieve())
				onToggle(slot0_1, slot2, function (slot0)
					if slot0 then
						slot0_1:selectActivity(slot3_2)
					end
				end, SFX_PANEL)
			end

			slot5_2 = slot0_1.pageDic[slot3_2.id]

			onToggle(slot0_1, slot2, function (slot0)
				if slot5_2 then
					if slot0 then
						slot0_1:selectActivity(slot3_2)
					end
				else
					slot0_1:loadActivityPanel(slot0, slot3_2)
				end
			end, SFX_PANEL)
		end
	end)

	slot0_1.switchCount = 0
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:bind(slot0_0.LOCK_ACT_MAIN, function (slot0, slot1)
		slot0_1.locked = slot1

		setActive(slot0_1.lockAll, slot1)
	end)
	slot0_1:bind(slot0_0.UPDATE_ACTIVITY, function (slot0, slot1)
		slot0_1:updateActivity(slot1)
	end)
	slot0_1:bind(slot0_0.GET_PAGE_BGM, function (slot0, slot1, slot2)
		slot2.bgm = slot0_1:getBGM(slot1) or slot0_1:getBGM()
	end)
	slot0_1:bind(slot0_0.FLUSH_TABS, function ()
		slot0_1:flushTabs()
	end)
	getProxy(CommanderManualProxy):TaskProgressAdd(2020, 1)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	slot0_1:updateEntrances()
	slot0_1:emit(ActivityMediator.SHOW_NEXT_ACTIVITY)

	if slot0_1.contextData.event then
		slot0_1:emit(slot0_1.contextData.event, slot0_1.contextData.data)

		slot0_1.contextData.event = nil
		slot0_1.contextData.data = nil
	end

	pg.CameraFixMgr.GetInstance():Adapt()
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.shareData:SetPlayer(slot1)
end

slot0_0.setFlagShip = function(slot0, slot1)
	slot0.shareData:SetFlagShip(slot1)
end

slot0_0.updateTaskLayers = function(slot0)
	if not slot0.activity then
		return
	end

	slot0:updateActivity(slot0.activity)
end

slot0_0.getActClass = function(slot0, slot1)
	slot2, slot3 = pcall(import, "view.activity.subPages." .. slot1)

	if not slot2 then
		slot4, slot3 = pcall(import, "view.activity.Remaster.re." .. slot1)

		if not slot4 then
			error("模块未找到: " .. slot1)
		end
	end

	return slot3
end

slot0_0.instanceActivityPage = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1:getConfig("page_info")

	if slot2.class_name and not slot0.pageDic[slot1.id] and not slot1:isEnd() then
		slot4 = slot0:getActClass(slot2.class_name).New(slot0.pageContainer, slot0.event, slot0.contextData)

		if slot4:UseSecondPage(slot1) then
			slot4:SetUIName(slot2.ui_name2)
		else
			slot4:SetUIName(slot2.ui_name)
		end

		slot4:SetShareData(slot0.shareData)

		slot0.pageDic[slot1.id] = slot4
	end
end

slot0_0.setActivities = function(slot0, slot1)
	slot0.activities = underscore.filter(slot1 or {}, function (slot0)
		return slot0:checkPageABExist()
	end)
	slot0.shareData = slot0.shareData or ActivityShareData.New()
	slot0.pageDic = slot0.pageDic or {}

	for slot5, slot6 in ipairs(slot1) do
		slot0:instanceActivityPage(slot6)
	end

	slot0.activity = nil

	table.sort(slot0.activities, CompareFuncs({
		function (slot0)
			return -slot0:getShowPriority()
		end,
		function (slot0)
			return -slot0.id
		end
	}))
	slot0:flushTabs()
end

slot0_0.getActivityIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.activities) do
		if slot6.id == slot1 then
			return slot5
		end
	end

	return nil
end

slot0_0.updateActivity = function(slot0, slot1)
	if ActivityConst.PageIdLink[slot1.id] then
		slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.PageIdLink[slot1.id])
	end

	if slot1:isShow() and slot1:isCorePage(slot0.contextData.coreName or "") and not slot1:isEnd() and slot1:checkPageABExist() then
		slot0.activities[slot0:getActivityIndex(slot1.id) or #slot0.activities + 1] = slot1

		table.sort(slot0.activities, CompareFuncs({
			function (slot0)
				return -slot0:getShowPriority()
			end,
			function (slot0)
				return -slot0.id
			end
		}))

		if not slot0.pageDic[slot1.id] then
			slot0:instanceActivityPage(slot1)
		end

		slot0:flushTabs()

		if slot0.activity and slot0.activity.id == slot1.id then
			slot0.activity = slot1

			slot0.pageDic[slot1.id]:ActionInvoke("Flush", slot1)
			setActive(slot0.permanentFinshMask, pg.activity_task_permanent[slot1.id] and slot1:canPermanentFinish())
		end
	end
end

slot0_0.removeActivity = function(slot0, slot1)
	local slot2
	slot2 = slot0:getActivityIndex(slot1)

	if slot2 then
		table.remove(slot0.activities, slot2)
		slot0.pageDic[slot1]:Destroy()

		slot0.pageDic[slot1] = nil

		slot0:flushTabs()

		if slot0.activity and slot0.activity.id == slot1 then
			slot0.activity = nil

			slot0:verifyTabs()
		end
	end
end

slot0_0.GetOnShowEntranceData = function()
	local slot0
	slot0 = slot1_0
	slot1_0 = slot0 or require("GameCfg.activity.EntranceData")

	assert(slot1_0, "Missing EntranceData.lua!")

	slot0 = slot1_0
	slot1_0 = slot0 or {}
	slot0 = _.select(slot1_0, function (slot0)
		return slot0.isShow and slot0.isShow()
	end)

	table.insertto(slot0, slot0_0.createEntranceData())

	return slot0
end

slot0_0.createEntranceData = function()
	local slot0
	slot0 = {}

	for slot4, slot5 in ipairs(pg.activity_entrance.all) do
		local slot6_1
		slot6_1 = pg.activity_entrance[slot5]

		if pg.TimeMgr.GetInstance():inTime(slot6_1.time) then
			table.insert(slot0, {
				event = ActivityMediator.EVENT_GO_SCENE,
				data = {
					SCENE.ACTIVITY,
					{
						id = slot6_1.act_ids[1]
					}
				},
				banner = slot6_1.banner,
				isShow = function ()
					local slot5
					for slot3, slot4 in ipairs(slot6_1.act_ids) do
						slot5 = getProxy(ActivityProxy):getActivityById(slot4)

						if slot5 and not slot5:isHide() then
							return true
						end
					end

					return false
				end,
				isTip = function ()
					for slot3, slot4 in ipairs(slot6_1.act_ids) do
						if Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(slot4)) then
							return true
						end
					end

					return false
				end
			})
		end
	end

	return slot0
end

slot0_0.updateEntrances = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_0.GetOnShowEntranceData()
	slot2 = math.max(#slot1_1, 5)

	slot0_1.entranceList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]
			slot4 = "empty"

			removeOnButton(slot2)

			slot5 = false

			if slot3_2 and table.getCount(slot3_2) ~= 0 and slot3_2.isShow() then
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(slot3_2.event, slot3_2.data[1], slot3_2.data[2])
				end, SFX_PANEL)

				slot4 = slot3_2.banner

				if slot3_2.isTip then
					slot5 = slot3_2.isTip()
				end
			end

			setActive(slot2:Find("tip"), slot5)
			LoadImageSpriteAsync("activitybanner/" .. slot4, slot2)
		end
	end)
	slot0_1.entranceList:align(slot2)
end

slot0_0.flushTabs = function(slot0)
	slot0.tabsList:align(#slot0.activities)
end

slot0_0.selectActivity = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.nextActivity == slot1_1 or not slot0_1.nextActivity and slot0_1.activity and slot1_1.id == slot0_1.activity.id then
		return
	end

	slot2 = {}

	if slot0_1.activity and not slot0_1.nextActivity then
		slot0_1.switchCount = slot0_1.switchCount + 1

		table.insert(slot2, function (slot0_2)
			local slot1
			slot1 = slot0_1.pageDic[slot0_1.activity.id]

			slot1:ActionInvoke("SwitchOut", function ()
				slot0_1.switchCount = slot0_1.switchCount - 1

				slot0_2()
			end)
		end)
	end

	if not slot0_1.activity or slot0_1.activity.id ~= slot1_1.id then
		local slot3_1
		slot3_1 = slot0_1.pageDic[slot1_1.id]

		assert(slot3_1, "找不到id:" .. slot1_1.id .. "的活动页，请检查")

		slot0_1.switchCount = slot0_1.switchCount + 1

		table.insert(slot2, function (slot0_2)
			local slot1
			slot1 = slot3_1

			slot1:Load()

			slot1 = slot3_1

			slot1:ActionInvoke("ShowOrHide", false)

			slot1 = slot3_1

			slot1:CallbackInvoke(function ()
				slot0_1.switchCount = slot0_1.switchCount - 1

				slot0_2()
			end)
		end)
	end

	slot0_1.nextActivity = slot1_1

	parallelAsync(slot2, function ()
		local slot0
		if slot0_1.switchCount > 0 then
			return
		end

		if slot0_1.activity then
			slot0_1.pageDic[slot0_1.activity.id]:ActionInvoke("ShowOrHide", false)
		end

		slot0_1.activity = slot0_1.nextActivity
		slot0_1.contextData.id = slot0_1.nextActivity.id
		slot0_1.nextActivity = nil
		slot0 = slot0_1.pageDic[slot0_1.activity.id]

		slot0:ActionInvoke("ShowOrHide", true)
		slot0:ActionInvoke("Flush", slot0_1.activity)
		setActive(slot0_1.permanentFinshMask, pg.activity_task_permanent[slot1_1.id] and slot1_1:canPermanentFinish())
	end)
end

slot0_0.checkAutoHideActivity = function(slot0)
	if slot0.activity and not slot0.activity:isShow() then
		slot0:removeActivity(slot0.activity.id)
	end
end

slot0_0.verifyTabs = function(slot0, slot1)
	triggerToggle(slot0.tabs:GetChild((slot0:getActivityIndex(slot1) or 1) - 1), true)
end

slot0_0.loadActivityPanel = function(slot0, slot1, slot2)
	local slot4
	slot3 = slot2:getConfig("type")
	slot4 = nil

	if slot4 and slot1 then
		slot0:emit(ActivityMediator.OPEN_LAYER, slot4)
	elseif slot4 and not slot1 then
		slot0:emit(ActivityMediator.CLOSE_LAYER, slot4.mediator)
	else
		originalPrint("------活动id为" .. slot2.id .. "类型为" .. slot2:getConfig("type") .. "的页面不存在")
	end
end

slot0_0.getBonusWindow = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	slot3 = slot0_1._tf:Find(slot1_1)

	if not slot3 then
		slot4 = PoolMgr.GetInstance()

		slot4:GetUI("ActivitybonusWindow", true, function (slot0)
			SetParent(slot0, slot0_1._tf, false)

			slot0.name = slot1_1

			slot2_1(slot0)
		end)
	else
		slot2_1(slot3)
	end
end

slot0_0.ShowWindow = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot1_1.__cname

	if not slot0_1.windowList[slot3_1] then
		slot0_1:getBonusWindow(slot3_1, function (slot0)
			slot0_1.windowList[slot3_1] = slot1_1.New(tf(slot0), slot0_1)

			slot0_1.windowList[slot3_1]:Show(slot2_1)
		end)
	else
		slot0_1.windowList[slot3_1]:Show(slot2_1)
	end
end

slot0_0.HideWindow = function(slot0, slot1)
	local slot2
	slot2 = slot1.__cname

	if not slot0.windowList[slot2] then
		return
	end

	slot0.windowList[slot2]:Hide()
end

slot0_0.ShowAwardWindow = function(slot0, slot1, slot2, slot3, slot4)
	slot0.awardWindow:ExecuteAction("Flush", slot1, slot2, slot3, slot4)
end

slot0_0.OnChargeSuccess = function(slot0, slot1)
	slot0.chargeTipWindow:ExecuteAction("Show", slot1)
end

slot0_0.willExit = function(slot0)
	slot0.switchCount = nil
	slot0.shareData = nil

	for slot4, slot5 in pairs(slot0.pageDic) do
		slot5:Destroy()
	end

	for slot4, slot5 in pairs(slot0.windowList) do
		slot5:Dispose()
	end

	if slot0.awardWindow then
		slot0.awardWindow:Destroy()

		slot0.awardWindow = nil
	end

	if slot0.chargeTipWindow then
		slot0.chargeTipWindow:Destroy()

		slot0.chargeTipWindow = nil
	end
end

return slot0_0
