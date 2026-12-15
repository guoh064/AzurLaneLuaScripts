local slot0_0
slot0_0 = class("StarSeaFramePage", import(".TemplatePage.NewFrameTemplatePage"))

slot0_0.OnFirstFlush = function(slot0)
	for slot4, slot5 in ipairs(slot0.phases) do
		setActive(slot5, true)

		GetOrAddComponent(slot5, typeof(CanvasGroup)).alpha = 0
	end

	slot0_0.super.OnFirstFlush(slot0)
	GetComponent(slot0._tf:Find("AD/switcher/phase2/Image"), typeof(Image)):SetNativeSize()
	GetComponent(slot0._tf:Find("AD/switcher/phase1/Image"), typeof(Image)):SetNativeSize()
end

slot0_0.Switch = function(slot0_1, slot1)
	local slot6, slot2_1, slot3_1, slot4_1, slot5_1
	slot0_1.isSwitching = true

	setToggleEnabled(slot0_1.switchBtn, false)

	slot2_1, slot3_1 = nil

	if slot1 then
		slot3_1 = slot0_1.phases[2]
		slot2_1 = slot0_1.phases[1]
	else
		slot3_1 = slot0_1.phases[1]
		slot2_1 = slot0_1.phases[2]
	end

	slot4_1 = slot2_1.localPosition
	slot5_1 = slot3_1.localPosition

	slot3_1:SetAsLastSibling()

	slot6 = {}

	table.insert(slot6, function (slot0)
		LeanTween.moveLocal(go(slot2_1), slot5_1, 0.4)
		LeanTween.alphaCanvas(GetOrAddComponent(slot2_1, typeof(CanvasGroup)), 0, 0.4)
		LeanTween.moveLocal(go(slot3_1), slot4_1, 0.4)
		LeanTween.alphaCanvas(GetOrAddComponent(slot3_1, typeof(CanvasGroup)), 1, 0.4):setOnComplete(System.Action(slot0))
	end)
	seriesAsync(slot6, function ()
		slot0_1.isSwitching = nil

		setToggleEnabled(slot0_1.switchBtn, true)
	end)
end

return slot0_0
