local slot0_0, slot1_0
slot0_0 = class("AEBCSCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "AEBCSCoreActivityUI"
end

slot1_0 = 50152

slot0_0.init = function(slot0_1, ...)
	local slot1, slot2, slot3, slot4_1
	slot0_0.super.init(slot0_1, ...)

	slot1, slot2 = pg.TimeMgr.GetInstance():inTime(pg.activity_template[slot1_0].time)
	slot3 = nil

	if slot2 then
		slot3 = slot0_1:skinCommdityTimeStamp(pg.TimeMgr.GetInstance():Table2ServerTime(slot2))
	end

	if slot3 ~= nil then
		setText(slot0_1._tf:Find("adapt/top/btn_home/text_tip/Text (Legacy)"), slot3)
	end

	slot4_1 = nil

	slot0_1.tabsList:make(function (slot0, slot1, slot2_2)
		local slot4, slot5, slot6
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
				slot0_1:ONToggleName(slot2_2, slot3_2)

				slot4 = slot0_1.pageDic[slot3_2.id]

				if slot4 ~= nil then
					slot5 = slot2_2:Find("tip")
					slot6 = slot4:IsShowReminder()

					if slot6 == nil then
						setActive(slot5, slot3_2:readyToAchieve())
					else
						setActive(slot5, slot6)
					end

					onToggle(slot0_1, slot2_2, function (slot0)
						if slot0 then
							slot0_1:selectActivity(slot3_2)

							if slot4_1 ~= slot3_2.id then
								-- Nothing
							end

							slot4_1 = slot3_2.id
						end
					end, SFX_PANEL)
				end
			end
		end
	end)

	slot0_1.camEventId = pg.CameraFixMgr.GetInstance():bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateAdapt()
	end)

	slot0_1:UpdateAdapt()
end

slot0_0.UpdateAdapt = function(slot0)
	slot3 = pg.CameraFixMgr.GetInstance()
	slot0._tf:GetComponent(typeof(AspectRatioFitter)).aspectRatio = math.clamp(slot3.currentWidth / slot3.currentHeight, 1.3333333333333333, 2.3333333333333335)
end

slot0_0.ONToggleName = function(slot0, slot1, slot2)
	setText(slot1:Find("off/name"), i18n("danmachi_main_sheet" .. slot2:getConfig("is_show")))
	setText(slot1:Find("on/name"), i18n("danmachi_main_sheet" .. slot2:getConfig("is_show")))
end

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)

	if not slot0_1.contextData.activeScenario then
		slot0_1._tf:GetComponent(typeof(Animation)).enabled = true
	end

	onButton(slot0_1, slot0_1.btnBack, function ()
		local slot0
		slot0 = slot0_1.pageDic[slot0_1.activity.id]

		if slot0:IsShowingPopWindow() then
			slot0:ClosePopWindow()
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SOUND_BACK)
end

slot0_0.skinCommdityTimeStamp = function(slot0, slot1)
	local slot4
	slot4 = math.floor(math.max(slot1 - pg.TimeMgr.GetInstance():GetServerTime(), 0) / 86400)

	if slot4 > 0 then
		return i18n("limit_skin_time_day", slot4)
	else
		return i18n("masaina_main_other_tag")
	end
end

slot0_0.ActiveScenarioLayer = function(slot0, slot1)
	setActive(slot0._tf:Find("left_mask"), not slot1)
	setActive(slot0._tf:Find("adapt/tabs"), not slot1)
	setActive(slot0._tf:Find("adapt/decorate"), not slot1)
	setActive(slot0._tf:Find("adapt/btn_skin"), not slot1)

	slot0.contextData.activeScenario = slot1
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)

	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end

	for slot4, slot5 in pairs(slot0.pageDic) do
		if slot5.loader then
			slot5.loader:Clear()
		end
	end
end

return slot0_0
