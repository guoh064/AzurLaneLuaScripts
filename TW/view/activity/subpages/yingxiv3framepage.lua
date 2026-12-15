local slot0_0
slot0_0 = class("YingxiV3FramePage", import(".TemplatePage.NewFrameTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.gotTag = slot0._tf:Find("AD/switcher/phase2/got")
end

slot0_0.Switch = function(slot0, slot1)
	local slot5, slot6, slot8, slot2_1, slot3_1, slot4_1, slot7_1
	slot0.isSwitching = true
	slot2_1, slot3_1 = nil

	if slot1 then
		slot3_1 = slot0.phases[2]
		slot2_1 = slot0.phases[1]
	else
		slot3_1 = slot0.phases[1]
		slot2_1 = slot0.phases[2]
	end

	slot4_1 = GetOrAddComponent(slot2_1, typeof(CanvasGroup))
	slot5 = slot2_1.localPosition
	slot6 = slot3_1.localPosition

	slot3_1:SetAsLastSibling()
	setActive(slot2_1:Find("Image"), false)

	slot7_1 = LeanTween.value(go(slot2_1), 0, 1, 0.4)

	slot7_1:setOnUpdate(System.Action_float(function (slot0)
		slot4_1.alpha = slot0

		setActive(slot2_1:Find("label"), true)
	end))
	setActive(slot3_1:Find("Image"), true)

	slot7_1 = GetOrAddComponent(slot3_1, typeof(CanvasGroup))
	slot8 = LeanTween.value(go(slot3_1), 0, 1, 0.4)

	slot8:setOnUpdate(System.Action_float(function (slot0)
		slot7_1.alpha = slot0

		setActive(slot3_1:Find("label"), false)
	end))

	slot0.isSwitching = nil
end

return slot0_0
