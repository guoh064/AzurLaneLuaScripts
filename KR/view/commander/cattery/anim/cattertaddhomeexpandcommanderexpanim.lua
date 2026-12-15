local slot0_0
slot0_0 = class("CattertAddHomeExpAndCommanderExpAnim", import(".CatteryAddHomeExpAnim"))

slot0_0.Ctor = function(slot0_1, slot1)
	local slot2
	slot0_1._tf = slot1
	slot2 = findTF(slot0_1._tf, "home/slider")
	slot0_1.expSlider = slot2:GetComponent(typeof(Slider))
	slot2 = findTF(slot0_1._tf, "home/level")
	slot0_1.levelTxt = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0_1._tf, "home/exp")
	slot0_1.expTxt = slot2:GetComponent(typeof(Text))
	slot0_1.addition = findTF(slot0_1._tf, "home/addition")
	slot2 = slot0_1.addition
	slot2 = slot2:Find("Text")
	slot0_1.additionExpTxt = slot2:GetComponent(typeof(Text))
	slot0_1.uilist = UIItemList.New(findTF(slot0_1._tf, "commanders"), findTF(slot0_1._tf, "commanders/tpl"))
	slot0_1.cards = {}
	slot2 = slot0_1.uilist

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCommander(slot2, slot0_1.displays[slot1 + 1])
		end
	end)

	slot0_1.animRiseH = slot0_1.addition.localPosition.y

	setActive(slot0_1._tf, false)
end

slot0_0.RefreshAward = function(slot0)
end

slot0_0.Action = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5)
	slot0_1.commanderExps = slot1_1

	parallelAsync({
		function (slot0)
			slot0_0.super.Action(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot0)
		end,
		function (slot0)
			slot0_1:InitCommanders()
			slot0_1:DoCommandersAnim(slot0)
		end
	}, slot5)
end

slot0_0.HideOrShowAddition = function(slot0, slot1)
	setActive(slot0.addition, slot1 > 0)
end

slot0_0.GetAwardOffset = function(slot0)
	return 473
end

slot0_0.InitCommanders = function(slot0)
	local slot2
	slot2 = getProxy(CommanderProxy):GetCommanderHome():GetCatteries()
	slot0.displays = {}

	for slot6, slot7 in pairs(slot2) do
		table.insert(slot0.displays, slot7)
	end

	table.sort(slot0.displays, function (slot0, slot1)
		return slot1:GetCommanderId() < slot0:GetCommanderId()
	end)
	slot0.uilist:align(#slot0.displays)
end

slot0_0.DoCommandersAnim = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in pairs(slot0.cards) do
		table.insert(slot2, function (slot0)
			slot7_1:Action(slot0)
		end)
	end

	parallelAsync(slot2, slot1)
end

slot0_0.UpdateCommander = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5
	slot3 = slot0.cards[slot1]

	if not slot3 then
		slot3 = CatteryAnimCard.New(slot1)
		slot0.cards[slot1] = slot3
	end

	slot4 = 0
	slot5 = _.detect(slot0.commanderExps, function (slot0)
		return slot0.id == slot2_1.id
	end)

	if slot5 then
		slot4 = slot5.value
	end

	slot3:Update(slot2_1, slot4)
end

slot0_0.Clear = function(slot0)
	slot0_0.super.Clear(slot0)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Clear()
	end
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

return slot0_0
