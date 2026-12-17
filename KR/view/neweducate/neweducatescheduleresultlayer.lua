local slot0_0
slot0_0 = class("NewEducateScheduleResultLayer", import("view.newEducate.base.NewEducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewEducateScheduleResultUI"
end

slot0_0.SetData = function(slot0)
	slot0.attrIds = slot0.contextData.char:GetAttrIds()
	slot0.moneyResId = slot0.contextData.char:GetResIdByType(NewEducateChar.RES_TYPE.MONEY)
	slot1 = slot0.contextData.char
	slot0.moodResId = slot1:GetResIdByType(NewEducateChar.RES_TYPE.MOOD)
	slot0.resIds = {
		slot0.moneyResId,
		slot0.moodResId
	}
	slot0.unlockPlanNum = slot0.contextData.char:GetRoundData():getConfig("plan_num")
	slot0.planIds = slot0.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.PLAN):GetPlans()
end

slot0_0.init = function(slot0_1)
	slot0_1.rootTF = slot0_1._tf:Find("root")
	slot0_1.anim = slot0_1.rootTF:GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1.rootTF:GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.plansTF = slot0_1.rootTF:Find("window/plans/content")
	slot0_1.planUIList = UIItemList.New(slot0_1.plansTF, slot0_1.plansTF:Find("tpl"))
	slot0_1.attrsTF = slot0_1.rootTF:Find("window/attr")
	slot0_1.attrUIList = UIItemList.New(slot0_1.attrsTF, slot0_1.attrsTF:Find("tpl"))
	slot0_1.resTF = slot0_1.rootTF:Find("window/res/content")
	slot0_1.resUIList = UIItemList.New(slot0_1.resTF, slot0_1.resTF:Find("tpl"))

	setText(slot0_1.rootTF:Find("window/tip"), i18n("child_close_tip"))

	slot0_1.moodTF = slot0_1.rootTF:Find("window/benefit/mood")
	slot0_1.moodStageTF = slot0_1.moodTF:Find("left/Text")
	slot0_1.moodEffectTF = slot0_1.moodTF:Find("right/value")

	setText(slot0_1.moodTF:Find("right/Text"), i18n("child2_mood_benefit"))
	slot0_1:BlurPanel(slot0_1._tf, {
		groupDelta = 1
	})
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:SetData()
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:_close()
	end, SFX_CANCEL)

	slot0_1.result = {}
	slot0_1.benefit = {}

	underscore.each(slot0_1.contextData.drops, function (slot0)
		if not slot0_1.result[slot0.id] then
			slot0_1.result[slot0.id] = 0
		end

		slot0_1.result[slot0.id] = slot0_1.result[slot0.id] + slot0.number

		if slot0.isBenefit then
			if not slot0_1.benefit[slot0.type] then
				slot0_1.benefit[slot0.type] = {}
			end

			if not slot0_1.benefit[slot0.type][slot0.id] then
				slot0_1.benefit[slot0.type][slot0.id] = 0
			end

			slot0_1.benefit[slot0.type][slot0.id] = slot0_1.benefit[slot0.type][slot0.id] + slot0.number
		end
	end)

	slot1 = slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.PLAN)
	slot0_1.oldRes = slot1:GetResources() or {}
	slot0_1.oldAttrs = slot1:GetAttrs() or {}

	slot0_1:UpdataMood()
	slot0_1.attrUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateAttr(slot1, slot2)
		end
	end)
	slot0_1.attrUIList:align(#slot0_1.attrIds)
	slot0_1.resUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateRes(slot1, slot2)
		end
	end)
	slot0_1.resUIList:align(#slot0_1.resIds)
	slot0_1.planUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdatePlan(slot1, slot2)
		end
	end)
	slot0_1.planUIList:align(slot0_1.unlockPlanNum)
end

slot0_0.UpdataMood = function(slot0)
	slot1, slot2 = slot0.contextData.char:GetMoodStage()

	setText(slot0.moodStageTF, i18n("child2_mood_stage" .. slot1))
	setText(slot0.moodEffectTF, slot2 / 100 .. "%")
	setActive(slot0.moodTF:Find("buff"), slot2 >= 0)
	setActive(slot0.moodTF:Find("debuff"), slot2 < 0)
end

slot0_0.GetExtraStr = function(slot0, slot1, slot2, slot3)
	local slot6
	slot4 = ""

	if slot3 ~= 0 then
		slot4 = setColorStr((slot3 > 0 and "+" or "") .. slot3, slot3 > 0 and "#22AFFF" or "#FF6767")
	end

	slot5 = ""
	slot6 = slot2 - slot3 - slot1

	if slot6 ~= 0 then
		slot5 = setColorStr((slot6 > 0 and "+" or "") .. slot6, slot6 > 0 and "#393A3C" or "#FF6767")
	end

	return slot5 .. slot4
end

slot0_0.UpdateAttr = function(slot0, slot1, slot2)
	local slot5, slot6, slot11, slot12, slot13, slot14
	slot4 = pg.child2_attr[slot0.attrIds[slot1 + 1]]

	LoadImageSpriteAsync("neweducateicon/" .. slot4.icon, "", slot2:Find("icon_bg/icon"))
	setScrollText(slot2:Find("name_mask/name"), slot4.name)

	slot5 = slot0.attrIds[slot1 + 1]
	slot6 = slot0.contextData.char:GetAttr(slot5)
	slot7, slot8 = NewEducateInfoPanel.GetArrtInfo(pg.child2_attr[slot5].rank, slot6)

	setText(slot2:Find("rank/Text"), slot7)
	setText(slot2:Find("value_new"), slot6)
	setImageColor(slot2:Find("gradient"), Color.NewHex(EducateConst.GRADE_2_COLOR[slot7][1]))
	setImageColor(slot2:Find("rank"), Color.NewHex(EducateConst.GRADE_2_COLOR[slot7][2]))

	slot11 = slot0.oldAttrs[slot5]
	slot11 = slot11 or slot6
	slot12 = slot6 - slot11
	slot13 = slot12 > 0 and "16CF99" or "FF6767"

	if slot12 == 0 then
		slot13 = "393A3C"
	end

	setImageColor(slot2:Find("arrow"), Color.NewHex(slot13))
	setTextColor(slot2:Find("value_new"), Color.NewHex(slot13))

	slot14 = slot0.benefit[NewEducateConst.DROP_TYPE.ATTR]

	setText(slot2:Find("value_old"), math.max(slot11, 0) .. slot0:GetExtraStr(slot11, slot6, slot14 and slot14[slot5] or 0))
	setActive(slot2:Find("VX"), slot11 ~= slot6)
end

slot0_0.UpdateRes = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3 = slot0.resIds[slot1 + 1]

	LoadImageSpriteAsync("neweducateicon/" .. pg.child2_resource[slot3].icon, "", slot2:Find("icon"))
	setText(slot2:Find("name"), pg.child2_resource[slot3].name)

	slot4 = slot0.contextData.char:GetRes(slot3)
	slot5 = slot0.oldRes[slot3]
	slot5 = slot5 or slot4
	slot6 = slot4 - slot5
	slot7 = slot6 > 0 and "16CF99" or "FF6767"

	if slot6 == 0 then
		slot7 = "393A3C"
	end

	setText(slot2:Find("value_new"), slot4)
	setImageColor(slot2:Find("arrow"), Color.NewHex(slot7))
	setTextColor(slot2:Find("value_new"), Color.NewHex(slot7))

	slot8 = slot0.benefit[NewEducateConst.DROP_TYPE.RES]

	setText(slot2:Find("value_old"), math.max(slot5, 0) .. slot0:GetExtraStr(slot5, slot4, slot8 and slot8[slot3] or 0))
end

slot0_0.UpdatePlan = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.planIds[slot1 + 1]

	setActive(slot2:Find("bg/icon"), slot3)
	setActive(slot2:Find("bg/empty"), not slot3)

	if slot3 then
		LoadImageSpriteAsync("ui/neweducatecommonui_atlas", "plan_type" .. pg.child2_plan[slot3].replace_type_show, slot2:Find("bg/icon"))
	end

	setActive(slot2:Find("dot"), slot1 + 1 ~= slot0.unlockPlanNum)
end

slot0_0._close = function(slot0)
	slot0.anim:Play("anim_educate_result_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	existCall(slot0.contextData.onExit)
	slot0.animEvent:SetEndEvent(nil)
end

return slot0_0
