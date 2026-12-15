local slot0_0
slot0_0 = class("IslandSeasonActivityPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandSeasonActivityPanel"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_1.tabsList = UIItemList.New(slot0_1.rtTabsContent, slot0_1.rtTabsTpl)
	slot1 = slot0_1.tabsList

	slot1:make(function (slot0, slot1, slot2_2)
		local slot4
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot5_2, slot6_2
			slot3_2 = slot0_1.activities[slot1]
			slot4 = slot3_2 and slot3_2.id
			slot4 = slot4 or 0
			slot2_2.name = slot4

			slot5_2 = function(slot0)
				setActive(slot2_2:Find("red"), IslandSeasonRedDotHelper.TipActivity(slot0))
			end

			if slot3_2 then
				slot6_2 = slot3_2:getIslandConfig("title_res_tag")

				setText(slot2_2:Find("on/Text"), slot6_2)
				setText(slot2_2:Find("off/Text"), slot6_2)
				slot5_2(slot3_2)
			else
				setText(slot2_2:Find("on/Text"), i18n("island_no_activity"))
				setText(slot2_2:Find("on/Text/en"), i18n("island_activity_decorative_word"))
				setText(slot2_2:Find("off/Text"), i18n("island_no_activity"))
			end

			slot6_2 = slot0_1.pageDic[slot4]

			onToggle(slot0_1, slot2_2, function (slot0)
				if slot6_2 and slot0 then
					slot0_1:selectActivity(slot3_2)
					slot5_2(slot3_2)
				end
			end, SFX_PANEL)
		end
	end)

	slot0_1.switchCount = 0
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:Flush()
	IslandGuideChecker.CheckGuide("ISLAND_GUIDE_14")
end

slot0_0.Flush = function(slot0)
	if not slot0:isShowing() then
		return
	end

	if not slot0.activities then
		slot0:setActivities(getProxy(ActivityProxy):getIslandPanelActivities())
	end

	if slot0.activity then
		slot0.pageDic[slot0.activity.id]:ExecuteAction("ShowOrHide", true)
	else
		slot0:verifyTabs()
	end
end

slot0_0.verifyTabs = function(slot0, slot1)
	if #slot0.activities > 0 then
		triggerToggle(slot0.rtTabsContent:GetChild((slot0:getActivityIndex(slot1) or 1) - 1), true)
	end
end

slot0_0.getActivityIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.activities) do
		if slot6.id == slot1 then
			return slot5
		end
	end

	return nil
end

slot0_0.setActivities = function(slot0, slot1)
	slot0.activities = slot1 or {}
	slot0.shareData = slot0.shareData or ActivityShareData.New()
	slot0.pageDic = slot0.pageDic or {}

	for slot5, slot6 in ipairs(slot1) do
		slot0:instanceActivityPage(slot6)
	end

	slot0.activity = nil

	table.sort(slot0.activities, CompareFuncs({
		function (slot0)
			return -slot0:getIslandConfig("is_show")
		end,
		function (slot0)
			return -slot0.id
		end
	}))
	slot0:flushTabs()
end

slot0_0.OnTaskUpdate = function(slot0, slot1_1)
	for slot5, slot6 in pairs(slot0.activities) do
		if slot6:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TASK_LIST and _.any(_.flatten(slot6:getIslandConfig("config_data")), function (slot0)
			return slot0 == slot1_1
		end) then
			slot0:updateActivity(slot6)
		end
	end
end

slot0_0.updateActivity = function(slot0, slot1)
	local slot2
	slot2 = ActivityConst.IslandPageIdLinks[slot1.id]

	if slot2 then
		for slot6, slot7 in ipairs(slot2) do
			slot0:_updateActivity(getProxy(ActivityProxy):getActivityById(slot7))
		end
	else
		slot0:_updateActivity(slot1)
	end
end

slot0_0._updateActivity = function(slot0, slot1)
	if slot1:isIslandShow() and not slot1:isEnd() then
		slot0.activities[slot0:getActivityIndex(slot1.id) or #slot0.activities + 1] = slot1

		table.sort(slot0.activities, CompareFuncs({
			function (slot0)
				return -slot0:getIslandConfig("is_show")
			end,
			function (slot0)
				return -slot0.id
			end
		}))

		if not slot0.pageDic[slot1.id] then
			slot0:instanceActivityPage(slot1)
		end

		slot0:flushTabs()

		if slot0:isShowing() and slot0.activity and slot0.activity.id == slot1.id then
			slot0.activity = slot1

			slot0.pageDic[slot1.id]:ActionInvoke("Flush", slot1)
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

slot0_0.getActClass = function(slot0, slot1)
	return import("Mod.Island.View.page.activity." .. slot1)
end

slot0_0.instanceActivityPage = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1:getIslandConfig("page_info")

	if slot2.class_name and not slot0.pageDic[slot1.id] and not slot1:isEnd() then
		slot4 = slot0:getActClass(slot2.class_name).New(slot0.rtPages, slot0.event, slot0.contextData)

		if slot4:UseSecondPage(slot1) then
			slot4:SetUIName(slot2.ui_name2)
		else
			slot4:SetUIName(slot2.ui_name)
		end

		slot4:SetShareData(slot0.shareData)

		slot0.pageDic[slot1.id] = slot4
	end
end

slot0_0.flushTabs = function(slot0)
	setActive(slot0.rtPagesEmpty, #slot0.activities == 0)
	slot0.tabsList:align(math.max(#slot0.activities, 1))
end

slot0_0.selectActivity = function(slot0_1, slot1)
	local slot2
	if slot0_1.nextActivity == slot1 or not slot0_1.nextActivity and slot0_1.activity and slot1.id == slot0_1.activity.id then
		return
	end

	IslandSeasonRedDotHelper.UpdateActEnterTip(slot1)
	slot0_1:emit(IslandSeasonPage.UPDATE_REDDOT, IslandSeasonPage.PAGE_ACTIVITY)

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
	end)
end

slot0_0.OnDestroy = function(slot0)
	slot0.shareData = nil

	for slot4, slot5 in pairs(slot0.pageDic) do
		slot5:Destroy()
	end

	slot0.pageDic = nil
	slot0.activities = nil
	slot0.switchCount = nil
end

slot0_0.OnHide = function(slot0)
	slot4 = slot0._parentTf

	slot0:UnOverlayPanel(slot0._tf, slot4)

	for slot4, slot5 in pairs(slot0.pageDic) do
		if slot5 and slot5:isShowing() then
			slot5:Hide()
		end
	end
end

return slot0_0
