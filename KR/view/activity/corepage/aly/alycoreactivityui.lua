local slot0_0, slot1_0
slot0_0 = class("ALYCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))
slot1_0 = 50055

slot0_0.getUIName = function(slot0)
	return "ALYCoreActivityUI"
end

slot0_0.init = function(slot0_1, ...)
	local slot1, slot2, slot3, slot4, slot5
	slot0_0.super.init(slot0_1, ...)

	slot1, slot2 = pg.TimeMgr.GetInstance():inTime(pg.activity_template[slot1_0].time)
	slot3 = nil

	if slot2 then
		slot3 = slot0_0:skinCommdityTimeStamps(pg.TimeMgr.GetInstance():Table2ServerTime(slot2))
	end

	slot5 = slot0_1._tf

	setText(slot5:Find("adapt/top/btn_home/text_tip/Text (Legacy)"), i18n("yumia_main_tip_4", slot3))
	slot0_1:Reset()

	slot4 = slot0_1.tabsList

	slot4:make(function (slot0, slot1_2, slot2_2)
		local slot4
		slot1_2 = slot1_2 + 1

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
				slot4 = slot0_1.pageDic[slot3_2.id]

				if slot3_2.id == 50063 or slot3_2.id == 50058 then
					setActive(slot2_2:Find("tip"), slot3_2:readyToAchieve())
				else
					setActive(slot2_2:Find("tip"), false)
				end

				onToggle(slot0_1, slot2_2, function (slot0)
					warning(slot1_2, slot0)

					if slot0 then
						if slot1_2 == 3 then
							setActive(slot0_1._tf:Find("Image/VX"), false)
						else
							setActive(slot0_1._tf:Find("Image/VX"), true)
						end

						slot0_1:selectActivity(slot3_2)
						quickPlayAnimation(slot2_2:Find("on"), "Anim_ALYCoreActivityUI_tabs_selected")
					end
				end, SFX_PANEL)
			end
		end
	end)

	slot4 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot4:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateAdapt()
	end)

	slot0_1:UpdateAdapt()

	slot4 = slot0_1._tf
	slot4 = slot4:Find("adapt/tabs/1/off")
	slot0_1.anim_1 = slot4:GetComponent(typeof(Animation))
	slot4 = slot0_1._tf
	slot4 = slot4:Find("adapt/tabs/2/off")
	slot0_1.anim_2 = slot4:GetComponent(typeof(Animation))
	slot4 = slot0_1._tf
	slot4 = slot4:Find("adapt/tabs/3/off")
	slot0_1.anim_3 = slot4:GetComponent(typeof(Animation))
	slot4 = slot0_1._tf
	slot4 = slot4:Find("adapt/tabs/4/off")
	slot0_1.anim_4 = slot4:GetComponent(typeof(Animation))
	slot4 = slot0_1._tf
	slot4 = slot4:Find("adapt/tabs/5/off")
	slot0_1.anim_5 = slot4:GetComponent(typeof(Animation))
	slot4 = slot0_1._tf
	slot0_1.anim_tf_Event = slot4:GetComponent(typeof(DftAniEvent))
	slot4 = slot0_1.anim_tf_Event

	slot4:SetStartEvent(function ()
		local slot3_2
		slot3_2 = "adapt/tabs/1"

		setCanvasGroupAlpha(slot0_1._tf:Find(slot3_2), 1)

		for slot3_2 = 4, 5 do
			onDelayTick(function ()
				if slot3_2 == 4 then
					setCanvasGroupAlpha(slot0_1._tf:Find("adapt/tabs/3"), 1)
					setCanvasGroupAlpha(slot0_1._tf:Find("adapt/tabs/4"), 1)
				elseif slot3_2 == 5 then
					setCanvasGroupAlpha(slot0_1._tf:Find("adapt/tabs/2"), 1)
					setCanvasGroupAlpha(slot0_1._tf:Find("adapt/tabs/5"), 1)
				end
			end, 0.08 * (slot3_2 - 3))
		end
	end)

	slot4 = slot0_1._tf
	slot4 = slot4:Find("adapt/tabs/1/off")
	slot0_1.anim_1_Event = slot4:GetComponent(typeof(DftAniEvent))
	slot4 = slot0_1.anim_1_Event

	slot4:SetStartEvent(function ()
		setCanvasGroupAlpha(slot0_1._tf:Find("adapt/tabs/3"), 1)
		setCanvasGroupAlpha(slot0_1._tf:Find("adapt/tabs/4"), 1)
	end)
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
end

slot0_0.UpdateAdapt = function(slot0)
	slot3 = pg.CameraFixMgr.GetInstance()
	slot0._tf:GetComponent(typeof(AspectRatioFitter)).aspectRatio = math.clamp(slot3.currentWidth / slot3.currentHeight, 1.3333333333333333, 2.1666666666666665)
end

slot0_0.Reset = function(slot0)
	for slot4 = 1, 5 do
		setText(slot0._tf:Find("adapt/tabs/" .. slot4 .. "/off/Label/name_bg/name"), i18n("yumia_main_tip_" .. slot4 + 4))
		setText(slot0._tf:Find("adapt/tabs/" .. slot4 .. "/on/Label/name_bg/name"), i18n("yumia_main_tip_" .. slot4 + 4))
	end
end

slot0_0.skinCommdityTimeStamps = function(slot0, slot1)
	local slot4
	slot4 = math.floor(math.max(slot1 - pg.TimeMgr.GetInstance():GetServerTime(), 0) / 86400)

	if slot4 > 0 then
		return slot4
	elseif slot4 <= 0 then
		return 0
	end
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)

	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end
end

return slot0_0
