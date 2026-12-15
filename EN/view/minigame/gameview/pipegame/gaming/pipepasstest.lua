local slot0, slot1_0
slot0 = class("PipePassTest")
slot1_0 = nil

slot0.Ctor = function(slot0_1, slot1, slot2, slot3)
	local slot4
	slot1_0 = PipeGameVo
	slot0_1._tf = slot1
	slot0_1._leftId = 1
	slot0_1._rightId = 1
	slot0_1._leftIndex = 1
	slot0_1._rightIndex = 2
	slot0_1._leftDirect = {
		0,
		0
	}
	slot0_1._rightDirect = {
		0,
		0
	}
	slot0_1._leftTrigger = GetOrAddComponent(findTF(slot0_1._tf, "left/ok"), typeof(EventTriggerListener))
	slot4 = slot0_1._leftTrigger

	slot4:AddPointClickFunc(function ()
		local slot0
		slot0_1._leftId = tonumber(GetComponent(findTF(slot0_1._tf, "left/inputId"), typeof(Text)).text)
		slot0_1._leftIndex = tonumber(GetComponent(findTF(slot0_1._tf, "left/inputIndex"), typeof(Text)).text)
		slot0 = PipeGameConst.map_item_data[slot0_1._leftId]
		slot0_1._leftDirect = slot0.direct

		setImageSprite(findTF(slot0_1._tf, "left/icon"), slot1_0.GetSprite(slot0.img), false)
	end)

	slot0_1._rightTrigger = GetOrAddComponent(findTF(slot0_1._tf, "right/ok"), typeof(EventTriggerListener))
	slot4 = slot0_1._rightTrigger

	slot4:AddPointClickFunc(function ()
		slot0_1._rightId = tonumber(GetComponent(findTF(slot0_1._tf, "right/inputId"), typeof(Text)).text)
		slot0_1._rightIndex = tonumber(GetComponent(findTF(slot0_1._tf, "right/inputIndex"), typeof(Text)).text)
		slot0_1._rightDirect = PipeGameConst.map_item_data[slot0_1._rightId].direct

		setImageSprite(findTF(slot0_1._tf, "right/icon"), slot1_0.GetSprite(PipeGameConst.map_item_data[slot0_1._rightId].img), false)
	end)

	slot0_1._passTrigger = GetOrAddComponent(findTF(slot0_1._tf, "btnPass"), typeof(EventTriggerListener))
	slot4 = slot0_1._passTrigger

	slot4:AddPointClickFunc(function ()
		if callback then
			callback(slot0_1._leftIndex, slot0_1._rightIndex, slot0_1._leftDirect, slot0_1._rightDirect)
		end
	end)
end

slot0.setPassDesc = function(slot0, slot1)
	if slot1 then
		setText(findTF(slot0._tf, "passDesc"), "检测通过")
	else
		setText(findTF(slot0._tf, "passDesc"), "检测失败")
	end
end

slot0.setVisible = function(slot0, slot1)
	setActive(slot0._tf, slot1)
end

slot0.dispose = function(slot0)
	ClearEventTrigger(slot0._leftTrigger)
	ClearEventTrigger(slot0._rightTrigger)
end

return slot0
