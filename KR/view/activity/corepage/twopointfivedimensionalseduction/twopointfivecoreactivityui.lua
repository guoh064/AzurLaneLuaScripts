local slot0_0
slot0_0 = class("TwoPointFiveCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))
slot0_0.TIME_RES_BG = "time_bg"

slot0_0.getUIName = function(slot0)
	return "TwoPointFiveCoreActivityUI"
end

slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.init = function(slot0_1, ...)
	local slot2, slot3, slot1_1
	slot0_0.super.init(slot0_1, ...)

	slot1_1 = slot0_1._tf
	slot0_1.topPage = slot1_1:Find("adapt/TopPage")
	slot1_1 = slot0_1.topPage
	slot0_1.btnBack = slot1_1:Find("top/btn_back")
	slot1_1 = slot0_1._tf
	slot0_1.resTime = slot1_1:Find("adapt/TopPage/top/resTime/Text")
	slot1_1 = slot0_1._tf
	slot0_1.resTimebg = slot1_1:Find("adapt/TopPage/top/resTime")

	setActive(slot0_1.upper, true)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/shop_btn"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text"), i18n("HelenaCoreActivity_title"))

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text/Text_1"), i18n("HelenaCoreActivity_title2"))

	slot1_1 = nil
	slot2 = slot0_1.tabsList

	slot2:make(function (slot0, slot1, slot2_2)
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
				slot0_1:OnToggleName(slot2_2, slot3_2)

				if slot0_1.pageDic[slot3_2.id] ~= nil then
					setActive(slot2_2:Find("tip"), slot3_2:readyToAchieve())
					slot0_1:UpdateTabTipPosition(slot2_2, GetComponent(slot2_2, typeof(Toggle)).isOn)
					onToggle(slot0_1, slot2_2, function (slot0)
						if slot0 then
							if slot1_1 ~= slot3_2.id then
								slot0_1:refreshTime(slot3_2)
								slot0_1:selectActivity(slot3_2)
							end

							slot1_1 = slot3_2.id
						end

						setActive(slot2_2:Find("off"), not slot0)
						setActive(slot2_2:Find("on"), slot0)
						slot0_1:UpdateTabTipPosition(slot2_2, slot0)
						slot0_1:ScheduleTabTipPositions()
					end, SFX_PANEL)
					slot0_1:ScheduleTabTipPositions()
				end
			end
		end
	end)
end

slot0_0.ScheduleTabTipPositions = function(slot0_1)
	if slot0_1.tabTipPositionsPending then
		return
	end

	slot0_1.tabTipPositionsPending = true

	onNextTick(function ()
		local slot4
		slot0_1.tabTipPositionsPending = false

		if slot0_1.exited or IsNil(slot0_1.tabs) then
			return
		end

		Canvas.ForceUpdateCanvases()

		for slot3 = 0, slot0_1.tabs.childCount - 1 do
			slot4 = slot0_1.tabs:GetChild(slot3)

			if slot4.gameObject.activeSelf then
				slot0_1:UpdateTabTipPosition(slot4, GetComponent(slot4, typeof(Toggle)).isOn)
			end
		end
	end)
end

slot0_0.UpdateTabTipPosition = function(slot0, slot1, slot2)
	slot4 = slot1:Find(slot2 and "on" or "off"):Find("imgName")
	slot5 = slot1:Find("tip")
	slot6 = slot5.parent:InverseTransformPoint(slot4:TransformPoint(Vector3(slot4.rect.xMax, slot4.rect.yMax, 0)))

	setLocalPosition(slot5, {
		x = slot6.x,
		y = slot6.y
	})
end

slot0_0.IsImageTgName = function(slot0)
	return true
end

slot0_0.ActiveScenarioLayer = function(slot0, slot1)
	slot0.contextData.activeScenario = slot1
end

slot0_0.refreshTime = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()
	slot3 = string.lower(slot1:getConfig("page_info").class_name)

	setText(slot0.resTime, i18n("nier_core_countdown", math.floor(slot2 / 86400), math.floor(slot2 % 86400 / 3600)))
	GetImageSpriteFromAtlasAsync("ui/" .. slot3 .. "_atlas", slot0_0.TIME_RES_BG, slot0.resTimebg)
end

return slot0_0
