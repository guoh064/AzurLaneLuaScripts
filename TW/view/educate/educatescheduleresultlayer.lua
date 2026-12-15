local slot0_0
slot0_0 = class("EducateScheduleResultLayer", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateScheduleResultUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))
	slot0_1.inAnimPlaying = true

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1.inAnimPlaying = false

		slot0_1.animEvent:SetEndEvent(function ()
			slot0_1:emit(slot0_0.ON_CLOSE)
		end)
	end)

	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")
	slot0_1.personalTF = slot0_1.windowTF:Find("personal")
	slot0_1.majorArrTF = slot0_1.windowTF:Find("major")
	slot0_1.minorArrTF = slot0_1.windowTF:Find("minor")
	slot0_1.resTF = slot0_1.windowTF:Find("res/content")

	setText(slot0_1.windowTF:Find("tip"), i18n("child_close_tip"))
	slot0_1:BlurPanel(slot0_1._tf, {
		groupDelta = 1
	})
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:_close()
	end, SFX_CANCEL)

	slot1 = slot0_1.contextData.plan_results or {}
	slot0_1.result = {}
	slot0_1.resResult = {}
	slot0_1.resultEvent = {}
	slot0_1.resResultEvent = {}
	slot0_1.drops = {}

	slot2 = function(slot0, slot1)
		for slot5, slot6 in ipairs(slot0) do
			table.insert(slot0_1.drops, slot6)

			if slot6.type == EducateConst.DROP_TYPE_ATTR then
				if slot1 then
					if not slot0_1.resultEvent[slot6.id] then
						slot0_1.resultEvent[slot6.id] = 0
					end

					slot0_1.resultEvent[slot6.id] = slot0_1.resultEvent[slot6.id] + slot6.number
				else
					if not slot0_1.result[slot6.id] then
						slot0_1.result[slot6.id] = 0
					end

					slot0_1.result[slot6.id] = slot0_1.result[slot6.id] + slot6.number
				end
			end

			if slot6.type == EducateConst.DROP_TYPE_RES then
				if slot1 then
					if not slot0_1.resResultEvent[slot6.id] then
						slot0_1.resResultEvent[slot6.id] = 0
					end

					slot0_1.resResultEvent[slot6.id] = slot0_1.resResultEvent[slot6.id] + slot6.number
				else
					if not slot0_1.resResult[slot6.id] then
						slot0_1.resResult[slot6.id] = 0
					end

					slot0_1.resResult[slot6.id] = slot0_1.resResult[slot6.id] + slot6.number
				end
			end
		end
	end

	for slot6, slot7 in ipairs(slot1) do
		slot2(slot7.plan_drops)
		slot2(slot7.event_drops, true)
		slot2(slot7.spec_event_drops)
	end

	slot0_1.char = getProxy(EducateProxy):GetCharData()
	slot0_1.natureIds = slot0_1.char:GetAttrIdsByType(EducateChar.ATTR_TYPE_PERSONALITY)
	slot0_1.majorIds = slot0_1.char:GetAttrIdsByType(EducateChar.ATTR_TYPE_MAJOR)
	slot3 = slot0_1.char
	slot0_1.minorIds = slot3:GetAttrIdsByType(EducateChar.ATTR_TYPE_MINOR)
	slot0_1.resIds = {
		EducateChar.RES_MOOD_ID,
		EducateChar.RES_MONEY_ID
	}

	slot0_1:updatePersonalPanel()
	slot0_1:updateMajorPanel()
	slot0_1:updateMinorPanel()
	slot0_1:updateResPanel()
end

slot0_0.updatePersonalPanel = function(slot0)
	local slot7, slot9
	slot1 = EducateHelper.IsShowNature()

	setActive(slot0.personalTF, slot1)

	if slot1 then
		for slot5, slot6 in ipairs(slot0.natureIds) do
			slot7 = slot0.personalTF:Find(tostring(slot6))

			setText(slot7:Find("old"), pg.child_attr[slot6].name .. " " .. slot0.char:GetAttrById(slot6))

			slot9 = slot0.result[slot6]
			slot9 = slot9 or 0

			setActive(slot7:Find("new"), slot9 ~= 0)

			if slot9 ~= 0 then
				setText(slot7:Find("new"), (slot9 > 0 and "+" or "") .. " " .. slot9)
				setTextColor(slot7:Find("new"), Color.NewHex(slot9 > 0 and "39BFFF" or "FF6767"))
			end
		end
	end
end

slot0_0.updateMajorPanel = function(slot0)
	local slot5, slot8, slot11, slot12
	for slot4 = 1, slot0.majorArrTF.childCount do
		slot5 = slot0.majorArrTF:GetChild(slot4 - 1)
		slot6 = slot0.majorIds[slot4]

		GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "attr_" .. slot6, slot5:Find("icon_bg/icon"), true)
		setScrollText(slot5:Find("name_mask/name"), pg.child_attr[slot6].name)

		slot7 = slot0.char:GetAttrInfo(slot6)

		setText(slot5:Find("grade/Text"), slot7)

		slot8 = slot0.char:GetAttrById(slot6)

		setText(slot5:Find("value_old"), slot8)
		setImageColor(slot5:Find("gradient"), Color.NewHex(EducateConst.GRADE_2_COLOR[slot7][1]))
		setImageColor(slot5:Find("grade"), Color.NewHex(EducateConst.GRADE_2_COLOR[slot7][2]))

		slot11 = slot0.result[slot6]
		slot11 = slot11 or 0
		slot12 = slot11 == 0 and "39393C" or "39BFFF"

		setActive(slot5:Find("VX"), slot11 ~= 0)
		setImageColor(slot5:Find("arrow"), Color.NewHex(slot12))
		setText(slot5:Find("value_new"), slot8 + slot11)
		setTextColor(slot5:Find("value_new"), Color.NewHex(slot12))
	end
end

slot0_0.updateMinorPanel = function(slot0)
	local slot6, slot10
	for slot4 = 1, slot0.minorArrTF.childCount do
		local slot5_1, slot8_1, slot9_1
		slot5_1 = slot0.minorArrTF:GetChild(slot4 - 1)
		slot6 = slot0.minorIds[slot4]

		GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "attr_" .. slot6, slot5_1:Find("icon"), true)
		setText(slot5_1:Find("name"), pg.child_attr[slot6].name)
		setText(slot5_1:Find("value/value/old"), slot0.char:GetAttrById(slot6))

		slot8_1 = slot0.result[slot6]
		slot8_1 = slot8_1 or 0

		setText(slot5_1:Find("value/value/add"), "")

		slot9_1 = slot0.resultEvent[slot6]
		slot9_1 = slot9_1 or 0

		setText(slot5_1:Find("value/event_add"), "")

		slot10 = slot8_1 ~= 0 or slot9_1 ~= 0

		setActive(slot5_1:Find("VX"), slot10)

		if slot10 then
			onDelayTick(function ()
				if slot8_1 > 0 then
					setText(slot5_1:Find("value/value/add"), "+" .. slot8_1)
				end

				if slot9_1 > 0 then
					setText(slot5_1:Find("value/event_add"), "+" .. slot9_1)
				end
			end, 0.891)
		end
	end
end

slot0_0.updateResPanel = function(slot0)
	local slot5, slot6, slot8, slot10
	for slot4 = 1, #slot0.resIds do
		slot5 = slot0.resTF:GetChild(slot4 - 1)
		slot6 = slot0.resIds[slot4]

		GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "res_" .. slot6, slot5:Find("icon"), true)
		setText(slot5:Find("name"), pg.child_resource[slot6].name)

		if slot0.char:GetResById(slot6) < 0 then
			slot7 = 0
		end

		setText(slot5:Find("value/value/old"), slot7)

		slot8 = slot0.resResult[slot6]
		slot8 = slot8 or 0

		setText(slot5:Find("value/value/add"), slot8 == 0 and "" or "+" .. slot8)

		slot10 = slot0.resResultEvent[slot6]
		slot10 = slot10 or 0

		setText(slot5:Find("value/event_add"), slot10 == 0 and "" or "+" .. slot10)
	end
end

slot0_0._close = function(slot0)
	if slot0.inAnimPlaying then
		return
	end

	slot0.anim:Play("anim_educate_result_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	getProxy(EducateProxy):OnNextWeek()
	slot0.animEvent:SetEndEvent(nil)

	if slot0.drops then
		EducateHelper.UpdateDropsData(slot0.drops)
	end

	slot0:UnOverlayPanel(slot0._tf)

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0
