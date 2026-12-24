local slot0_0
slot0_0 = class("CoreActivityMainScene", import("view.activity.ActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return nil
end

slot0_0.getResource = function(slot0, slot1)
	local slot2, slot9
	slot2 = {}

	if slot0:IsImageTgName() then
		for slot7, slot8 in ipairs(getProxy(ActivityProxy):getCorePanelActivities(slot0.contextData.coreName)) do
			slot9 = string.lower(slot8:getConfig("title_res_tag"))

			table.insert(slot2, "coreactivityuitable/" .. slot9 .. "_text")
			table.insert(slot2, "coreactivityuitable/" .. slot9 .. "_text_selected")
		end
	end

	table.insertto(slot2, slot0_0.super.getResource(slot0, slot1))

	return slot2
end

slot0_0.optionsPath = {
	"adapt/top/btn_home"
}

slot0_0.PlayBGM = function(slot0)
end

slot0_0.init = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.btnBack = slot1:Find("adapt/top/btn_back")
	slot1 = slot0_1._tf
	slot0_1.btnSkin = slot1:Find("adapt/btn_skin")
	slot1 = slot0_1._tf
	slot0_1.pageContainer = slot1:Find("page_list")
	slot1 = slot0_1._tf
	slot0_1.tabs = slot1:Find("adapt/tabs")
	slot0_1.windowList = {}
	slot0_1.awardWindow = AwardWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.chargeTipWindow = ChargeTipWindow.New(slot0_1._tf, slot0_1.event)
	slot3 = slot0_1.tabs
	slot0_1.tabsList = UIItemList.New(slot0_1.tabs, slot3:GetChild(0))
	slot1 = slot0_1.tabsList

	slot1:make(function (slot0, slot1, slot2_2)
		local slot5, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = underscore.detect(slot0_1.activities, function (slot0)
				return tostring(slot0:getConfig("is_show")) == slot2_2.name
			end)

			if not slot3_2 or slot3_2:isEnd() then
				setActive(slot2_2, false)
			elseif not slot0_1.pageDic[slot3_2.id] then
				warning(string.format("without page in act:", slot3_2.id))
			else
				slot5 = slot2_2:Find("tip")
				slot6 = slot0_1.pageDic[slot3_2.id]:IsShowReminder()

				if slot6 == nil then
					setActive(slot5, slot3_2:readyToAchieve())
				else
					setActive(slot5, slot6)
				end

				slot7 = slot0_1

				slot7:OnToggleUpdate(slot2_2, slot3_2)
				onToggle(slot0_1, slot2_2, function (slot0)
					if slot0 then
						slot0_1:selectActivity(slot3_2)
					end
				end, SFX_PANEL)
			end
		end
	end)

	slot0_1.switchCount = 0
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:bind(slot0_0.UPDATE_ACTIVITY, function (slot0, slot1)
		slot0_1:updateActivity(slot1)
	end)
	slot0_1:bind(slot0_0.GET_PAGE_BGM, function (slot0, slot1, slot2)
		slot2.bgm = slot0_1:getBGM(slot1) or slot0_1:getBGM()
	end)
	slot0_1:bind(slot0_0.FLUSH_TABS, function ()
		slot0_1:flushTabs()
	end)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)

	if slot0_1.btnSkin then
		onButton(slot0_1, slot0_1.btnSkin, function ()
			slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
		end, SFX_PANEL)
	end

	slot0_1:emit(ActivityMediator.SHOW_NEXT_ACTIVITY, slot0_1.contextData.coreName)
end

slot0_0.setActivities = function(slot0, slot1)
	slot0.activities = underscore.filter(slot1 or {}, function (slot0)
		return not slot0:isEnd()
	end)
	slot0.shareData = slot0.shareData or ActivityShareData.New()
	slot0.pageDic = slot0.pageDic or {}

	for slot5, slot6 in ipairs(slot0.activities) do
		slot0:instanceActivityPage(slot6)
	end

	table.sort(slot0.activities, CompareFuncs({
		function (slot0)
			return slot0:getShowPriority()
		end,
		function (slot0)
			return -slot0.id
		end
	}))
	slot0:flushTabs()
end

slot0_0.updateActivity = function(slot0, slot1)
	if ActivityConst.PageIdLink[slot1.id] then
		slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.PageIdLink[slot1.id])
	end

	if slot1:isShow() and slot1:isCorePage(slot0.contextData.coreName) and not slot1:isEnd() then
		slot0.activities[slot0:getActivityIndex(slot1.id) or #slot0.activities + 1] = slot1

		table.sort(slot0.activities, CompareFuncs({
			function (slot0)
				return slot0:getShowPriority()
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
			slot0:verifyTabs(slot0.activity.id)
		end
	end
end

slot0_0.instanceActivityPage = function(slot0, slot1)
	slot0_0.super.instanceActivityPage(slot0, slot1)

	for slot5, slot6 in pairs(slot0.pageDic) do
		slot6:SetCoreActivityUI(slot0)
	end
end

slot0_0.updateEntrances = function(slot0)
end

slot0_0.flushTabs = function(slot0)
	slot0.tabsList:align(slot0.tabs.childCount)
end

slot0_0.IsImageTgName = function(slot0)
	return false
end

slot0_0.OnToggleName = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot11
	slot3 = slot2:getConfig("title_res_tag")
	slot4 = "coreactivityuitable/" .. slot3 .. "_text"
	slot5 = "coreactivityuitable/" .. slot3 .. "_text_selected"

	setText(slot1:Find("on/name"), i18n(slot3))
	setText(slot1:Find("off/name"), i18n(slot3))

	slot6 = slot0:IsImageTgName()
	slot7 = checkABExist(slot4)
	slot8 = checkABExist(slot5)
	slot11 = slot1

	setActive(slot1.Find(slot11, "off/imgName"), slot6 and slot7)
	setActive(slot1:Find("off/name"), not slot6 or not slot7)

	slot11 = slot1

	setActive(slot1.Find(slot11, "on/imgName"), slot6 and slot8)
	setActive(slot1:Find("on/name"), not slot6 or not slot8)

	if slot0:IsImageTgName() then
		slot3 = string.lower(slot3)

		if slot7 then
			setImageSprite(slot1:Find("off/imgName"), GetSpriteFromAtlas(slot4, ""), true)
		end

		if slot8 then
			setImageSprite(slot1:Find("on/imgName"), GetSpriteFromAtlas(slot5, ""), true)
		end
	end
end

slot0_0.selectActivity = function(slot0_1, slot1)
	local slot2
	if slot0_1.nextActivity == slot1 or not slot0_1.nextActivity and slot0_1.activity and slot1.id == slot0_1.activity.id then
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

	if not slot0_1.activity or slot0_1.activity.id ~= slot1.id then
		local slot3_1
		slot3_1 = slot0_1.pageDic[slot1.id]

		assert(slot3_1, "找不到id:" .. slot1.id .. "的活动页，请检查")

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

	slot0_1.nextActivity = slot1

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
		slot0_1:OnPageSwitchDone(slot0, table.indexof(slot0_1.activities, slot0_1.activity))
	end)
end

slot0_0.OnPageSwitchDone = function(slot0, slot1, slot2)
end

slot0_0.verifyTabs = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0.activities[slot0:getActivityIndex(slot1) or slot0:getActivityIndex(slot0:GetActiveActivity()) or 1]

	if slot2 == nil then
		return
	end

	slot4 = slot0.tabs:Find(tostring(slot2:getConfig("is_show")))

	if slot4 then
		triggerToggle(slot4, true)
	end
end

slot0_0.GetActiveActivity = function(slot0)
	for slot4, slot5 in ipairs(slot0.activities) do
		if not slot5:isEnd() then
			return slot5.id
		end
	end
end

slot0_0.GetActivityIdByPageClass = function(slot0, slot1)
	local slot7
	slot2 = ipairs
	slot3 = slot0.activities or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = slot6:getConfig("page_info")

		if slot7 and slot7.class_name == slot1 then
			return slot6.id
		end
	end

	return nil
end

slot0_0.onBackPressed = function(slot0)
	local slot1
	slot1 = slot0.pageDic[slot0.activity.id]

	if slot1:IsShowingPopWindow() then
		slot1:ClosePopWindow()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.getActClass = function(slot0, slot1)
	return _G[slot1]
end

slot0_0.OnToggleUpdate = function(slot0, slot1, slot2)
end

return slot0_0
