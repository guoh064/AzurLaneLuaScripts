local slot0, slot1_0
slot0 = class("CatteryAddHomeExpAnim")
slot1_0 = 1

slot0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
	slot0.expSlider = findTF(slot0._tf, "slider"):GetComponent(typeof(Slider))
	slot0.levelTxt = findTF(slot0._tf, "level"):GetComponent(typeof(Text))
	slot0.expTxt = findTF(slot0._tf, "exp"):GetComponent(typeof(Text))
	slot0.addition = findTF(slot0._tf, "addition")
	slot0.additionExp = findTF(slot0._tf, "addition/exp")
	slot0.additionExpTxt = slot0.additionExp:Find("Text"):GetComponent(typeof(Text))
	slot0.additionItem = findTF(slot0._tf, "addition/item")
	slot0.additionItemImg = findTF(slot0._tf, "addition/item/icon")
	slot0.animRiseH = slot0.addition.localPosition.y

	setActive(slot0._tf, false)
end

slot0.Action = function(slot0, slot1, slot2, slot3, slot4, slot5)
	setActive(slot0._tf, true)

	slot0.callback = slot5

	setAnchoredPosition(slot0.addition, {
		x = slot0:GetAwardOffset(slot3, slot4)
	})
	slot0:RefreshAward(slot3, slot4)
	slot0:RefreshHome(slot2)
end

slot0.GetAwardOffset = function(slot0, slot1, slot2)
	return (slot1 or slot2) and -82 or -15
end

slot0.RefreshAward = function(slot0, slot1, slot2)
	if slot1 then
		GetImageSpriteFromAtlasAsync("Props/20010", "", slot0.additionItemImg)
	elseif slot2 then
		GetImageSpriteFromAtlasAsync("Props/dormMoney", "", slot0.additionItemImg)
	end

	setActive(slot0.additionItem, slot1 or slot2)
end

slot0.RefreshHome = function(slot0, slot1)
	local slot2
	slot2 = getProxy(CommanderProxy):GetCommanderHome()
	slot0.additionExpTxt.text = slot1 .. "<size=40>EXP</size>"

	if slot2.exp - slot1 < 0 then
		slot0:DoUpgradeAnim(slot2, slot1)
	else
		slot0:DoAddExpAnim(slot2, slot1)
	end
end

slot0.DoUpgradeAnim = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot5, slot6, slot7_1, slot8_1
	slot0_1.levelTxt.text = "LV." .. slot1_1:GetLevel() - 1

	if slot2_1 == 0 then
		slot0_1:IfIsMaxLevel(slot1_1, slot2_1, true)

		return
	end

	slot3 = slot1_1:GetPrevLevelExp()
	slot5 = slot3 - math.abs(slot1_1.exp - slot2_1)
	slot0_1.expTxt.text = "<color=#92FC63FF>" .. slot5 .. "/</color>" .. slot3
	slot6 = slot5 / slot3
	slot0_1.expSlider.value = slot6
	slot7_1 = slot1_1:GetNextLevelExp()
	slot8_1 = slot1_1.exp / slot7_1

	slot0_1:AddExpAnim(slot6, 1, slot5, slot3, slot3, function ()
		local slot0, slot2
		slot2 = slot1_1
		slot0_1.levelTxt.text = "LV." .. slot2:GetLevel()
		slot0 = slot0_1

		slot0:AddExpAnim(0, slot8_1, 0, slot1_1.exp, slot7_1, function ()
			slot0_1:IfIsMaxLevel(slot1_1, slot2_1)
		end)
	end)
	slot0_1:AdditionAnim(slot1_0, function ()
		if slot0_1.callback then
			slot0_1.callback()
		end

		slot0_1.callback = nil
	end)
end

slot0.DoAddExpAnim = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot5
	slot0_1.levelTxt.text = "LV." .. slot1_1:GetLevel()

	if slot2_1 == 0 then
		slot0_1:IfIsMaxLevel(slot1_1, slot2_1, true)

		return
	end

	slot3 = slot1_1:GetNextLevelExp()
	slot5 = slot1_1.exp - slot2_1

	slot0_1:AddExpAnim(slot5 / slot3, slot1_1.exp / slot3, slot5, slot1_1.exp, slot3)
	slot0_1:AdditionAnim(slot1_0, function ()
		if slot0_1.callback then
			slot0_1.callback()
		end

		slot0_1.callback = nil

		slot0_1:IfIsMaxLevel(slot1_1, slot2_1)
	end)
end

slot0.IfIsMaxLevel = function(slot0_1, slot1, slot2, slot3)
	if slot1:IsMaxLevel() then
		slot0_1.expTxt.text = "MAX"
		slot0_1.expSlider.value = 1
	end

	slot0_1:HideOrShowAddition(slot2)

	if slot3 then
		if not IsNil(slot0_1.additionItem) and isActive(slot0_1.additionItem) then
			slot0_1:AdditionAnim(slot1_0, function ()
				if slot0_1.callback then
					slot0_1.callback()
				end

				slot0_1.callback = nil
			end)
		else
			Timer.New(function ()
				if slot0_1.callback then
					slot0_1.callback()
				end

				slot0_1.callback = nil
			end, slot1_0, 1):Start()
		end
	end
end

slot0.HideOrShowAddition = function(slot0, slot1)
	setActive(slot0.additionExp, slot1 > 0)
end

slot0.Clear = function(slot0)
	if not IsNil(slot0.expSlider) and LeanTween.isTweening(go(slot0.expSlider)) then
		LeanTween.cancel(go(slot0.expSlider))
	end

	if not IsNil(slot0.expTxt) and LeanTween.isTweening(go(slot0.expTxt)) then
		LeanTween.cancel(go(slot0.expTxt))
	end

	if not IsNil(slot0.addition) and LeanTween.isTweening(go(slot0.addition)) then
		LeanTween.cancel(go(slot0.addition))
	end
end

slot0.Hide = function(slot0)
	slot0.callback = nil

	slot0:Clear()
	setActive(slot0._tf, false)
end

slot0.Dispose = function(slot0)
	slot0:Hide()
end

slot0.AddExpAnim = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	parallelAsync({
		function (slot0)
			LeanTween.value(go(slot0_1.expSlider), slot1_1, slot2_1, slot1_0):setOnUpdate(System.Action_float(function (slot0)
				slot0_1.expSlider.value = slot0
			end)):setOnComplete(System.Action(slot0))
		end,
		function (slot0)
			LeanTween.value(go(slot0_1.expTxt), slot3_1, slot4_1, slot1_0):setOnUpdate(System.Action_float(function (slot0)
				slot0_1.expTxt.text = "<color=#92FC63FF>" .. math.ceil(slot0) .. "/</color>" .. slot5_1
			end)):setOnComplete(System.Action(slot0))
		end
	}, function ()
		if slot6_1 then
			slot6_1()
		end
	end)
end

slot0.AdditionAnim = function(slot0_1, slot1, slot2_1)
	local slot3
	setActive(slot0_1.addition, true)

	slot3 = LeanTween.value(go(slot0_1.addition), slot0_1.animRiseH, slot0_1.animRiseH + 25, slot1)
	slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.addition.localPosition = Vector3(slot0_1.addition.localPosition.x, slot0, 0)
	end))

	slot3:setOnComplete(System.Action(function ()
		setActive(slot0_1.addition, false)
		slot2_1()

		slot0_1.addition.localPosition = Vector3(slot0_1.addition.localPosition.x, 0, 0)
	end))
end

return slot0
