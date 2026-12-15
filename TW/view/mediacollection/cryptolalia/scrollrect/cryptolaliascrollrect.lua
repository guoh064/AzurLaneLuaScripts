local slot0, slot1_0, slot2_0
slot0 = class("CryptolaliaScrollRect")
slot1_0 = 150

slot0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0.tpl = slot1.gameObject
	slot0.tpls = {
		slot0.tpl
	}
	slot0.startPosition = slot1.localPosition
	slot0.eventTriggerListener = slot1.parent:GetComponent(typeof(EventTriggerListener))
	slot0.animation = slot2
	slot0.items = {}
end

slot2_0 = function(slot0)
	if #slot0.tpls > 0 then
		return table.remove(slot0.tpls, 1)
	else
		return Object.Instantiate(slot0.tpl, slot0.tpl.transform.parent)
	end
end

NewTpl = function(slot0, slot1)
	return Object.Instantiate(slot1, slot0.tpl.transform.parent)
end

slot0.Make = function(slot0, slot1, slot2)
	slot0.OnItemInit = slot1
	slot0.OnSelect = slot2
end

slot0.Align = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1.totalCnt = math.max(5, slot1)
	slot0_1.midIndex = math.ceil(slot0_1.totalCnt / 2)
	slot3 = {}

	for slot7_1 = 1, slot0_1.totalCnt do
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = CryptolaliaScrollRectItem.New(slot2_0(slot0_1), slot0_1.midIndex, slot7_1)

			if slot0_1.OnItemInit then
				slot0_1.OnItemInit(slot1)
			end

			if slot1:IsMidIndex() and slot0_1.OnSelect then
				slot0_1.OnSelect(slot1)
			end

			table.insert(slot0_1.items, slot1)

			if slot7_1 % 3 == 0 then
				onNextTick(slot0)
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot3, slot2)
end

slot0.SetUp = function(slot0_1)
	for slot4, slot5_1 in ipairs(slot0_1.items) do
		onButton(slot0_1, slot5_1._go, function ()
			if slot0_1.inAnimation then
				return
			end

			slot0_1:JumpToMid(slot5_1:GetIndex())
		end, SFX_PANEL)
	end

	slot0_1:AddDrag()
end

slot0.AddDrag = function(slot0_1)
	local slot1
	slot1 = slot0_1.eventTriggerListener

	slot1:AddBeginDragFunc(function (slot0, slot1)
		slot0_1.position = slot1.position
	end)

	slot1 = slot0_1.eventTriggerListener

	slot1:AddDragEndFunc(function (slot0, slot1)
		local slot3
		if not slot0_1.position then
			return
		end

		slot3 = slot1.position - slot0_1.position

		if slot1_0 < math.abs(slot3.x) and slot1_0 < math.abs(slot3.y) then
			if slot3.x >= 0 then
				slot0_1:OnListUp()
			end

			if slot3.x < 0 then
				slot0_1:OnListDown()
			end
		end

		slot0_1.position = nil
	end)
end

slot0.OnListUp = function(slot0)
	slot0:trigger(slot0.midIndex + 1)
end

slot0.OnListDown = function(slot0)
	slot0:trigger(slot0.midIndex - 1)
end

slot0.trigger = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in ipairs(slot0.items) do
		if slot7:GetIndex() == slot1 then
			slot2 = slot7

			break
		end
	end

	if slot2 and slot2:CanInteractable() then
		slot0:JumpToMid(slot2:GetIndex())
	end
end

slot0.JumpToMid = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = math.abs(slot0_1.midIndex - slot1)
	slot3_1 = slot0_1.midIndex - slot1 <= 0
	slot4 = {}

	for slot8_1 = 1, slot2_1 do
		table.insert(slot4, function (slot0)
			local slot1
			slot1 = slot3_1 and slot0_1.midIndex + 1
			slot1 = slot1 or slot0_1.midIndex - 1

			if slot8_1 == slot2_1 then
				slot0_1:Step(slot0_1.midIndex - slot1, slot0)
			else
				slot0_1:Step(slot0_1.midIndex - slot1, onNextTick(slot0))
			end
		end)
	end

	seriesAsync(slot4)
end

slot0.Step1 = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	if slot0_1.inAnimation then
		slot0_1:ClearAnimation()
	end

	slot3 = {}
	slot4_1 = nil

	for slot8, slot9_1 in ipairs(slot0_1.items) do
		local slot10_1, slot11_1
		slot10_1 = slot9_1:GetIndex() + slot1_1
		slot11_1 = slot10_1

		if slot0_1.totalCnt < slot11_1 then
			slot11_1 = slot11_1 - slot0_1.totalCnt
			slot0_1.sinker = CryptolaliaScrollRectItem.New(NewTpl(slot0_1, slot9_1._go), slot0_1.midIndex, 0)
		elseif slot11_1 <= 0 then
			slot11_1 = slot0_1.totalCnt - math.abs(slot11_1)
			slot0_1.sinker = CryptolaliaScrollRectItem.New(NewTpl(slot0_1, slot9_1._go), slot0_1.midIndex, slot0_1.totalCnt + 1)
		end

		if slot11_1 == slot0_1.midIndex then
			slot4_1 = slot9_1
		end

		table.insert(slot3, function (slot0)
			slot9_1:UpdateIndexWithAnim(slot11_1, slot10_1, slot0)
		end)
	end

	if slot0_1.sinker then
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = slot0_1.sinker:GetIndex() + slot1_1

			slot0_1.sinker:UpdateIndexWithAnim(slot1, slot1, slot0)
		end)
	end

	table.insert(slot3, function (slot0)
		local slot1
		slot1 = slot0_1.animation
		slot1 = slot1:Play(slot1_1)
		slot1 = slot1:OnComplete(slot0)

		slot1:OnTrigger(function ()
			if slot0_1.OnSelect then
				slot0_1.OnSelect(slot4_1)
			end
		end)
	end)

	slot0_1.inAnimation = true

	parallelAsync(slot3, function ()
		slot0_1:ClearAnimation()
		slot2_1()
	end)
end

slot0.Step = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot13, slot4_1, slot5_1, slot6_1
	if slot0_1.inAnimation then
		slot0_1:ClearAnimation()
	end

	slot3 = {}
	slot4_1 = nil
	slot5_1 = {}
	slot6_1 = nil

	for slot10, slot11 in ipairs(slot0_1.items) do
		slot13 = slot11:GetIndex() + slot1_1

		if slot0_1.totalCnt < slot13 then
			slot13 = slot13 - slot0_1.totalCnt
			slot0_1.sinker = CryptolaliaScrollRectItem.New(NewTpl(slot0_1, slot11._go), slot0_1.midIndex, 0)
			slot6_1 = slot0_1.sinker:GetPosition()
		elseif slot13 <= 0 then
			slot13 = slot0_1.totalCnt - math.abs(slot13)
			slot0_1.sinker = CryptolaliaScrollRectItem.New(NewTpl(slot0_1, slot11._go), slot0_1.midIndex, slot0_1.totalCnt + 1)
			slot6_1 = slot0_1.sinker:GetPosition()
		end

		if slot13 == slot0_1.midIndex then
			slot4_1 = slot11
		end

		slot11:UpdateIndexSilence(slot13)
		table.insert(slot5_1, slot11:GetPosition())
	end

	table.insert(slot3, function (slot0)
		local slot1
		slot1 = slot0_1.animation
		slot1 = slot1:Play(slot1_1)
		slot1 = slot1:OnComplete(slot0)
		slot1 = slot1:OnUpdate(function (slot0)
			for slot4, slot5 in ipairs(slot0_1.items) do
				slot5:SetPosition(slot5_1[slot4] + slot0)
			end

			if slot0_1.sinker then
				slot0_1.sinker:SetPosition(slot6_1 + slot0)
			end
		end)
		slot1 = slot1:OnLastUpdate(function ()
			for slot3, slot4 in ipairs(slot0_1.items) do
				slot4:Refresh()
			end
		end)

		slot1:OnTrigger(function ()
			if slot0_1.OnSelect then
				slot0_1.OnSelect(slot4_1)
			end
		end)
	end)

	slot0_1.inAnimation = true

	parallelAsync(slot3, function ()
		slot0_1:ClearAnimation()
		slot2_1()
	end)
end

slot0.ClearAnimation = function(slot0)
	if slot0.inAnimation then
		slot0.animation:Stop()

		for slot4, slot5 in ipairs(slot0.items) do
			slot5:ClearAnimation()
		end

		if slot0.sinker then
			Object.Destroy(slot0.sinker._go)

			slot0.sinker = nil
		end

		slot0.inAnimation = false
	end
end

slot0.Dispose = function(slot0)
	for slot4, slot5 in ipairs(slot0.items) do
		slot5:Dispose()
	end

	slot0:ClearAnimation()

	slot0.items = nil
	slot0.OnItemInit = nil
	slot0.OnSelect = nil

	pg.DelegateInfo.Dispose(slot0)
	slot0.eventTriggerListener:AddBeginDragFunc(nil)
	slot0.eventTriggerListener:AddDragEndFunc(nil)

	slot0.eventTriggerListener = nil
end

return slot0
