local slot0_0
slot0_0 = class("MaoxiV4FramePage", import(".TemplatePage.NewFrameTemplatePage"))
slot0_0.COLOR = "#1895ff"

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.switchBtns = {
		slot0.switchBtn:Find("switch_btn_1"),
		slot0.switchBtn:Find("switch_btn_2")
	}
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	setActive(slot0.switchBtns[1], false)
	setActive(slot0.switchBtns[2], true)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0.activity.data1
	slot2 = slot0.avatarConfig.target

	if slot2 < slot1 then
		slot1 = slot2 or slot1
	end

	slot3 = slot1 / slot2

	setText(slot0.cur, slot3 >= 1 and setColorStr(slot1, slot0_0.COLOR) or slot1)
	setText(slot0.target, "/" .. slot2)
	setFillAmount(slot0.bar, slot3)

	slot4 = slot2 <= slot1
	slot5 = slot0.activity.data2 >= 1

	setActive(slot0.battleBtn, slot0.inPhase2 and not slot4)
	setActive(slot0.getBtn, slot0.inPhase2 and not slot5 and slot4)
	setActive(slot0.gotBtn, slot0.inPhase2 and slot5)
	setActive(slot0.gotTag, slot0.inPhase2 and slot5)
	setActive(slot0.cur, not slot5 and slot0.inPhase2)
	setActive(slot0.target, not slot5 and slot0.inPhase2)
end

slot0_0.Switch = function(slot0_1, slot1)
	local slot3, slot8, slot4_1, slot2_1, slot7_1
	slot0_1.isSwitching = true

	setToggleEnabled(slot0_1.switchBtn, false)
	setActive(slot0_1.switchBtns[1], true)
	setActive(slot0_1.switchBtns[2], false)

	slot4_1 = slot0_1.switchBtns[2]
	slot0_1.switchBtns[2] = slot0_1.switchBtns[1]
	slot0_1.switchBtns[1] = slot4_1
	slot2_1, slot3 = nil

	if slot1 then
		slot3 = slot0_1.phases[2]
		slot2_1 = slot0_1.phases[1]
	else
		slot3 = slot0_1.phases[1]
		slot2_1 = slot0_1.phases[2]
	end

	slot4_1 = GetOrAddComponent(slot2_1, typeof(CanvasGroup))

	slot3:SetAsLastSibling()
	setActive(slot2_1:Find("Image"), false)

	slot7_1 = LeanTween.moveLocal(go(slot2_1), slot3.localPosition, 0.4)

	slot7_1:setOnComplete(System.Action(function ()
		setActive(slot2_1:Find("label"), true)
	end))

	slot7_1 = LeanTween.value(go(slot2_1), 0, 1, 0.4)

	slot7_1:setOnUpdate(System.Action_float(function (slot0)
		slot4_1.alpha = slot0
	end))
	setActive(slot3:Find("Image"), true)

	slot7_1 = GetOrAddComponent(slot3, typeof(CanvasGroup))
	slot8 = LeanTween.value(go(slot3), 0, 1, 0.4)

	slot8:setOnUpdate(System.Action_float(function (slot0)
		slot7_1.alpha = slot0
	end))
	setActive(slot3:Find("label"), false)

	slot8 = LeanTween.moveLocal(go(slot3), slot2_1.localPosition, 0.4)

	slot8:setOnComplete(System.Action(function ()
		slot0_1.isSwitching = nil

		setToggleEnabled(slot0_1.switchBtn, true)
	end))
end

return slot0_0
