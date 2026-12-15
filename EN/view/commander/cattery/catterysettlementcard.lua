local slot0, slot1_0
slot0 = class("CatterySettlementCard")

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot1_0 = 1

slot0.Ctor = function(slot0, slot1)
	slot0.tr = slot1
	slot0.go = slot1.gameObject
	slot0.emptyTF = findTF(slot0.tr, "empty")
	slot0.commanderTF = findTF(slot0.tr, "commander")
	slot0.nameTxt = findTF(slot0.commanderTF, "name"):GetComponent(typeof(Text))
	slot0.char = findTF(slot0.commanderTF, "mask/char")
	slot0.expTxt = findTF(slot0.commanderTF, "exp/Text"):GetComponent(typeof(Text))
	slot0.slider = findTF(slot0.commanderTF, "exp_bar"):GetComponent(typeof(Slider))
	slot0.levelTxt = findTF(slot0.commanderTF, "level"):GetComponent(typeof(Text))
end

slot0.Update = function(slot0, slot1, slot2)
	local slot3
	slot0.cattery = slot1
	slot0.exp = slot2
	slot3 = slot1:ExistCommander()

	if slot3 then
		slot0:UpdateCommander()
	end

	setActive(slot0.emptyTF, not slot3)
	setActive(slot0.commanderTF, slot3)
end

slot0.UpdateCommander = function(slot0)
	slot3 = slot0.cattery:GetCommander()
	slot4 = slot0:GetOldCommander(slot3, slot0.exp)
	slot0.oldCommander = slot4
	slot0.commander = slot3

	slot0:LoadCommander(slot3)

	slot0.slider.value = slot4.exp / slot4:getNextLevelExp()
	slot0.levelTxt.text = "LV." .. slot4:getLevel()
	slot0.expTxt.text = slot4.exp .. "/" .. slot4:getNextLevelExp()
	slot0.nameTxt.text = slot4:getName()
end

slot0.InitAnim = function(slot0_1, slot1)
	local slot4_1, slot5_1
	slot4_1 = slot0_1.commander:getNextLevelExp()
	slot5_1 = slot0_1.commander.exp / slot4_1

	if slot0_1.oldCommander:getLevel() < slot0_1.commander:getLevel() then
		table.insert(slot1, function (slot0)
			slot0_1:DoUpgradeAnim(slot0)
		end)
	else
		table.insert(slot1, function (slot0)
			slot0_1:AddExpAnim(slot0_1.slider.value, slot5_1, slot0_1.oldCommander.exp, slot0_1.commander.exp, slot4_1, slot0)
		end)
	end
end

slot0.Action = function(slot0, slot1)
	if not slot0.commander then
		slot1()

		return
	end

	slot2 = {}

	slot0:InitAnim(slot2)
	parallelAsync(slot2, slot1)
end

slot0.DoUpgradeAnim = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot0_1.commander
	slot2 = slot2:getLevel()
	slot3 = slot0_1.oldCommander
	slot3 = slot3:getLevel()
	slot4_1 = slot3
	slot5_1 = slot0_1.commander
	slot5_1 = slot5_1:getNextLevelExp()
	slot6_1 = slot0_1.commander.exp / slot5_1

	slot7_1 = function()
		slot4_1 = slot4_1 + 1
		slot0_1.levelTxt.text = "LV." .. slot4_1
	end

	slot8 = {}
	slot3 = slot3 + 1

	table.insert(slot8, function (slot0_2)
		local slot1, slot3
		slot1 = slot0_1.oldCommander
		slot1 = slot1:getNextLevelExp()
		slot3 = slot0_1

		slot3:AddExpAnim(slot0_1.slider.value, 1, slot0_1.oldCommander.exp, slot1, slot1, function ()
			slot7_1()
			slot0_2()
		end)
	end)

	while slot3 ~= slot2 do
		slot3 = slot3 + 1

		table.insert(slot8, function (slot0_2)
			local slot1, slot2
			slot1 = slot0_1.oldCommander
			slot1 = slot1:getConfigExp(slot4_1)
			slot2 = slot0_1

			slot2:AddExpAnim(0, 1, 0, slot1, slot1, function ()
				slot7_1()
				slot0_2()
			end)
		end)
	end

	table.insert(slot8, function (slot0)
		slot0_1:AddExpAnim(0, slot6_1, 0, slot0_1.commander.exp, slot5_1, slot0)
	end)
	seriesAsync(slot8, slot1)
end

slot0.LoadCommander = function(slot0, slot1)
	local slot2
	slot0:ReturnCommander()

	slot0.painting = slot1:getPainting()
	slot2 = slot0:GetLoader()

	slot2:GetPaintingPrefab({
		slot0.char,
		slot0.painting,
		"result",
		nil,
		"commanderpainting/"
	}, false, nil)
end

slot0.ReturnCommander = function(slot0)
	if slot0.painting then
		slot0:GetLoader():RemoveInst(slot0.char)

		slot0.painting = nil
	end
end

slot0.Clear = function(slot0)
	if LeanTween.isTweening(go(slot0.slider)) then
		LeanTween.cancel(go(slot0.slider))
	end

	if LeanTween.isTweening(go(slot0.expTxt)) then
		LeanTween.cancel(go(slot0.expTxt))
	end
end

slot0.Dispose = function(slot0)
	slot0:Clear()
	slot0:ReturnCommander()
end

slot0.GetOldCommander = function(slot0, slot1, slot2)
	slot3 = Clone(slot1)

	slot3:ReduceExp(slot2)

	return slot3
end

slot0.AddExpAnim = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	parallelAsync({
		function (slot0)
			LeanTween.value(go(slot0_1.slider), slot1_1, slot2_1, slot1_0):setOnUpdate(System.Action_float(function (slot0)
				slot0_1.slider.value = slot0
			end)):setOnComplete(System.Action(slot0))
		end,
		function (slot0)
			LeanTween.value(go(slot0_1.expTxt), slot3_1, slot4_1, slot1_0):setOnUpdate(System.Action_float(function (slot0)
				slot0_1.expTxt.text = "<color=#94d53eFF>" .. math.ceil(slot0) .. "/</color>" .. "<color=" .. slot0_1:GetColor() .. ">" .. slot5_1 .. "</color>"
			end)):setOnComplete(System.Action(slot0))
		end
	}, function ()
		if slot6_1 then
			slot6_1()
		end
	end)
end

slot0.GetColor = function(slot0)
	return "#9f9999"
end

return slot0
