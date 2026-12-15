local slot0_0, slot1_0
slot0_0 = class("CatteryAnimCard", import("..CatterySettlementCard"))
slot1_0 = 1

slot0_0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
	slot0.emptyTF = findTF(slot0._tf, "empty")
	slot0.commanderTF = findTF(slot0._tf, "commander")
	slot0.char = slot0.commanderTF:Find("mask/char")
	slot0.slider = slot0.commanderTF:Find("slider"):GetComponent(typeof(Slider))
	slot0.nameTxt = slot0.commanderTF:Find("name/Text"):GetComponent(typeof(Text))
	slot0.levelTxt = slot0.commanderTF:Find("name/level"):GetComponent(typeof(Text))
	slot0.expTxt = slot0.commanderTF:Find("exp"):GetComponent(typeof(Text))
	slot0.addition = slot0.commanderTF:Find("addition")
	slot0.additionTxt = slot0.addition:Find("Text"):GetComponent(typeof(Text))
	slot0.additionY = slot0.addition.localPosition.y
end

slot0_0.UpdateCommander = function(slot0)
	slot0_0.super.UpdateCommander(slot0)

	slot0.additionTxt.text = slot0.exp .. "<size=40>EXP</size>"
end

slot0_0.Action = function(slot0_1, slot1)
	local slot2
	setActive(slot0_1.addition, false)

	if not slot0_1.commander or slot0_1.exp <= 0 then
		slot1()

		return
	end

	slot2 = {}

	slot0_1:InitAnim(slot2)
	table.insert(slot2, function (slot0)
		slot0_1:AdditionAnim(slot1_0, slot0)
	end)
	parallelAsync(slot2, slot1)
end

slot0_0.Clear = function(slot0)
	slot0_0.super.Clear(slot0)

	if LeanTween.isTweening(go(slot0.addition)) then
		LeanTween.cancel(go(slot0.addition))
	end
end

slot0_0.LoadCommander = function(slot0, slot1)
	local slot2
	slot0:ReturnCommander()

	slot0.painting = slot1:getPainting()
	slot2 = slot0:GetLoader()

	slot2:GetPaintingPrefab({
		slot0.char,
		slot0.painting,
		"result1",
		nil,
		"commanderpainting/"
	}, false, nil)
end

slot0_0.AdditionAnim = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	setActive(slot0_1.addition, true)

	slot3_1 = slot0_1.additionY
	slot4 = LeanTween.value(go(slot0_1.addition), slot3_1, slot3_1 + 25, slot1)
	slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.addition.localPosition = Vector3(slot0_1.addition.localPosition.x, slot0, 0)
	end))

	slot4:setOnComplete(System.Action(function ()
		setActive(slot0_1.addition, false)
		slot2_1()

		slot0_1.addition.localPosition = Vector3(slot0_1.addition.localPosition.x, slot3_1, 0)
	end))
end

slot0_0.GetColor = function(slot0)
	return "#ffffff"
end

return slot0_0
