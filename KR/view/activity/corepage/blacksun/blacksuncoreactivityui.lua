local slot0_0
slot0_0 = class("BlackSunCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "BlackSunCoreActivityUI"
end

slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.init = function(slot0_1, ...)
	local slot1_1
	slot0_1.topPage = slot0_1._tf:Find("adapt/TopPage")
	slot0_1.btnBack = slot0_1.topPage:Find("top/btn_back")
	slot0_1.btnSkin = slot0_1._tf:Find("adapt/btn_skin")
	slot0_1.btnDown = slot0_1._tf:Find("adapt/btnDown")
	slot0_1.btnUp = slot0_1._tf:Find("adapt/btnUp")
	slot0_1.windowList = {}
	slot0_1.pageContainer = slot0_1._tf:Find("page_list")
	slot0_1.awardWindow = AwardWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.chargeTipWindow = ChargeTipWindow.New(slot0_1._tf, slot0_1.event)

	setText(slot0_1._tf:Find("adapt/TopPage/top/deco/Text"), i18n("HelenaCoreActivity_title"))
	setText(slot0_1._tf:Find("adapt/TopPage/top/deco/Text/Text_1"), i18n("HelenaCoreActivity_title2"))

	slot1_1 = nil
	slot0_1.tabRect = slot0_1._tf:Find("adapt/tabRect")
	slot0_1.tabs = slot0_1._tf:Find("adapt/tabRect/content")
	slot0_1.tabTpl = slot0_1.tabs:GetChild(0)
	slot0_1.tabsList = UIItemList.New(slot0_1.tabs, slot0_1.tabTpl)

	slot0_1.tabsList:make(function (slot0, slot1, slot2_2)
		local slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.activities[slot1 + 1]

			if not slot3_2 or slot3_2:isEnd() then
				setActive(slot2_2, false)
			elseif not slot0_1.pageDic[slot3_2.id] then
				warning(string.format("without page in act:", slot3_2.id))
			else
				slot0_1:OnToggleName(slot2_2, slot3_2)

				if slot0_1.pageDic[slot3_2.id] ~= nil then
					slot5 = slot3_2:readyToAchieve()

					if slot0_1:IsImageTgName() and slot0_1:ShowTipRelyTabPic() then
						setActive(slot2_2:Find("on/imgName/tip"), slot5)
						setActive(slot2_2:Find("off/imgName/tip"), slot5)
					else
						setActive(slot2_2:Find("tip"), slot5)
					end

					onToggle(slot0_1, slot2_2, function (slot0)
						if slot0 then
							if slot1_1 ~= slot3_2.id then
								slot0_1:selectActivity(slot3_2)
							end

							slot1_1 = slot3_2.id
						end

						setActive(slot2_2:Find("off"), not slot0)
						setActive(slot2_2:Find("on"), slot0)
					end, SFX_PANEL)
				end
			end
		end
	end)

	slot0_1.switchCount = 0
	slot0_1.tabsOriginPos = slot0_1.tabs.localPosition
	slot0_1.tabScrollRect = slot0_1.tabRect:GetComponent(typeof(ScrollRect))
end

slot0_0.didEnter = function(slot0_1)
	if slot0_1.btnDown then
		onButton(slot0_1, slot0_1.btnDown, function ()
			slot0_1:ScrollTabs(1)
		end, SFX_PANEL)
	end

	if slot0_1.btnUp then
		onButton(slot0_1, slot0_1.btnUp, function ()
			slot0_1:ScrollTabs(-1)
		end, SFX_PANEL)
	end

	if slot0_1.tabScrollRect then
		onScroll(slot0_1, slot0_1.tabRect, function ()
			slot0_1:updateTabBtn()
		end)
	end

	slot0_0.super.didEnter(slot0_1)
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.tabs))

	if slot0_0.super.willExit then
		slot0_0.super.willExit(slot0)
	end
end

slot0_0.IsImageTgName = function(slot0)
	return true
end

slot0_0.ActiveScenarioLayer = function(slot0, slot1)
	slot0.contextData.activeScenario = slot1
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

slot0_0.verifyTabs = function(slot0, slot1)
	local slot2
	slot2 = slot0:getActivityIndex(slot1)
	slot2 = slot2 or slot0:getActivityIndex(slot0:GetActiveActivity()) or 1

	if slot0.tabs.childCount < slot2 then
		return
	end

	slot0:ScrollTabToVisible(slot2)
	triggerToggle(slot0.tabs:GetChild(slot2 - 1), true)
end

slot0_0.ScrollTabToVisible = function(slot0, slot1)
	local slot3, slot5, slot6, slot8, slot9
	slot2 = slot0:GetTabLayoutGroup()
	slot3 = slot0:GetTabStep()
	slot5 = (slot0.tabScrollRect and slot0.tabScrollRect.viewport or slot0.tabRect).rect.height
	slot6 = slot0:GetScrollOffset()
	slot7 = slot2.padding.top + (slot1 - 1) * slot3
	slot8 = slot7 + slot3 - slot2.spacing
	slot9 = nil

	if slot7 < slot6 then
		slot9 = (slot1 - 1) * slot3
	elseif slot8 > slot6 + slot5 then
		slot9 = slot8 - slot5
	end

	if slot9 then
		slot0:ScrollToOffset(slot9, false)
	end
end

slot0_0.flushTabs = function(slot0)
	slot0.tabsList:align(slot0:GetActiveTabCount())
	slot0:ScrollToOffset(slot0:GetScrollOffset(), false)
end

slot0_0.GetMaxShowTabCount = function(slot0)
	if not slot0.maxShowTabCount then
		slot1 = slot0:GetTabLayoutGroup()
		slot0.maxShowTabCount = math.max(1, math.floor(((slot0.tabScrollRect and slot0.tabScrollRect.viewport or slot0.tabRect).rect.height - slot1.padding.top + slot1.spacing) / slot0:GetTabStep()))
	end

	return slot0.maxShowTabCount
end

slot0_0.GetActiveTabCount = function(slot0)
	return table.getCount(slot0.activities or {})
end

slot0_0.GetTabLayoutGroup = function(slot0)
	return slot0.tabs:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))
end

slot0_0.GetTabStep = function(slot0)
	return slot0.tabTpl:GetComponent("LayoutElement").preferredHeight + slot0:GetTabLayoutGroup().spacing
end

slot0_0.GetScrollOffset = function(slot0)
	return slot0.tabs.localPosition.y - slot0.tabsOriginPos.y
end

slot0_0.GetMaxScrollOffset = function(slot0)
	local slot1
	slot1 = slot0:GetActiveTabCount()

	if slot0.tabScrollRect then
		slot2 = slot0:GetTabLayoutGroup()

		return math.max(0, math.max(0, slot1 * slot0:GetTabStep() - slot2.spacing) + slot2.padding.top + slot2.padding.bottom - (slot0.tabScrollRect.viewport or slot0.tabRect).rect.height)
	else
		return (math.max(1, slot1 - slot0:GetMaxShowTabCount() + 1) - 1) * slot0:GetTabStep()
	end
end

slot0_0.ScrollTabs = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0:GetTabStep()
	slot3 = slot0:GetScrollOffset()
	slot4 = 1
	slot5 = nil

	slot0:ScrollToOffset(slot1 > 0 and (math.ceil((slot3 + slot4) / slot2) + 1) * slot2 or (math.ceil((slot3 - slot4) / slot2) - 1) * slot2, true)
end

slot0_0.ScrollToOffset = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0_1.tabsOriginPos.y + math.clamp(slot1, 0, slot0_1:GetMaxScrollOffset())

	if slot0_1.tabScrollRect then
		slot0_1.tabScrollRect:StopMovement()
	end

	slot4 = go(slot0_1.tabs)

	LeanTween.cancel(slot4)

	if slot2 then
		slot5 = LeanTween.moveLocalY(slot4, slot3, 0.2)
		slot5 = slot5:setEase(LeanTweenType.easeOutQuad)

		slot5:setOnComplete(System.Action(function ()
			slot0_1:updateTabBtn()
		end))
	else
		slot5 = slot0_1.tabs.localPosition
		slot0_1.tabs.localPosition = Vector3(slot5.x, slot3, slot5.z)
	end

	slot0_1:updateTabBtn()
end

slot0_0.updateTabBtn = function(slot0)
	local slot1, slot2, slot3
	slot1 = 1
	slot2 = slot0:GetScrollOffset()
	slot3 = slot0:GetMaxScrollOffset()

	setActive(slot0.btnUp, slot1 < slot2)
	setActive(slot0.btnDown, slot2 < slot3 - slot1)
end

slot0_0.ShowTipRelyTabPic = function(slot0)
	return true
end

return slot0_0
