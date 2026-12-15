local slot0_0
slot0_0 = class("ChongYingFramePage", import(".TemplatePage.NewFrameTemplatePage"))

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot0.bar = slot0._tf:Find("AD/switcher/phase2/barContent")
	slot0.cur = slot0._tf:Find("AD/switcher/phase2/progress/step")
	slot0.target = slot0._tf:Find("AD/switcher/phase2/progress/all")
	slot0.getTag = slot0._tf:Find("AD/switcher/phase2/get")
	slot1 = slot0._tf
	slot0.gotTag = slot1:Find("AD/switcher/phase2/got")
	slot0.titles = {
		slot0.switchBtn:Find("2"),
		slot0.switchBtn:Find("1")
	}
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot4, slot5
	slot1 = slot0.activity.data1
	slot2 = slot0.avatarConfig.target

	if slot2 < slot1 then
		slot1 = slot2 or slot1
	end

	setText(slot0.cur, slot1 / slot2 >= 1 and setColorStr(slot1, COLOR_GREEN) or slot1)
	setText(slot0.target, "/" .. slot2)
	setSlider(slot0.bar, 0, slot2, slot1)

	slot4 = slot2 <= slot1
	slot5 = slot0.activity.data2 >= 1

	setActive(slot0.battleBtn, slot0.inPhase2 and not slot4)
	setActive(slot0.getBtn, slot0.inPhase2 and not slot5 and slot4)
	setActive(slot0.gotBtn, slot0.inPhase2 and slot5)
	setActive(slot0.getTag, slot0.inPhase2 and not slot5 and slot4)
	setActive(slot0.gotTag, slot0.inPhase2 and slot5)
	setActive(slot0._tf:Find("AD/switcher/phase2/progress"), not slot5)
end

slot0_0.Switch = function(slot0_1, slot1)
	local slot2, slot8, slot9
	slot0_1.isSwitching = true

	setToggleEnabled(slot0_1.switchBtn, false)

	slot2 = {}

	for slot6, slot7 in ipairs({
		slot0_1.phases,
		slot0_1.titles
	}) do
		local slot10_1, slot11_1
		slot8, slot9 = unpack(slot7)

		if slot1 then
			slot9 = slot8
			slot8 = slot9
		end

		LeanTween.cancel(go(slot8))

		slot10_1 = GetOrAddComponent(slot8, "CanvasGroup")
		slot10_1.alpha = 0

		table.insert(slot2, function (slot0)
			LeanTween.alphaCanvas(slot10_1, 1, 0.4):setOnComplete(System.Action(slot0))
		end)
		LeanTween.cancel(go(slot9))

		slot11_1 = GetOrAddComponent(slot9, "CanvasGroup")
		slot11_1.alpha = 1

		table.insert(slot2, function (slot0)
			LeanTween.alphaCanvas(slot11_1, 0, 0.4):setOnComplete(System.Action(slot0))
		end)
	end

	parallelAsync(slot2, function ()
		slot0_1.isSwitching = nil

		setToggleEnabled(slot0_1.switchBtn, true)
	end)
end

return slot0_0
