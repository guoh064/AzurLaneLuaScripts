local slot0_0
slot0_0 = class("RollingCircleRect")

slot0_0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0.childs = {}
	slot0.tpl = slot1
	slot0.parent = slot2

	slot0:AddDragListener()
end

slot0_0.SetCallback = function(slot0, slot1, slot2, slot3)
	slot0.binder = slot1
	slot0.OnSelected = slot2
	slot0.OnRelease = slot3
end

slot0_0.AddItem = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot2_1
	slot2_1 = nil
	slot3 = #slot0_1.childs

	if slot3 <= 0 then
		slot2_1 = RollingCircleItem.New(slot0_1.tpl, slot3 + 1, slot1)

		slot2_1:Init()
	else
		slot2_1 = RollingCircleItem.New(Object.Instantiate(slot0_1.tpl, slot0_1.tpl.parent), slot3 + 1, slot1)
		slot5 = slot0_1.childs[#slot0_1.childs]
		slot6 = slot0_1.childs[1]

		slot2_1:SetPrev(slot5)
		slot2_1:SetNext(slot6)
		slot6:SetPrev(slot2_1)
		slot5:SetNext(slot2_1)
		slot2_1:Init()
	end

	table.insert(slot0_1.childs, slot2_1)
	onButton(slot0_1, slot2_1._tr, function ()
		slot0_1:ScrollToCenter(slot2_1)

		if slot0_1.OnRelease then
			slot0_1.OnRelease(slot0_1.binder, slot2_1)
		end
	end, SFX_PANEL)

	return slot2_1
end

slot0_0.ScrollTo = function(slot0, slot1_1)
	local slot2
	Canvas.ForceUpdateCanvases()

	slot2 = _.detect(slot0.childs, function (slot0)
		return slot0:GetID() == slot1_1
	end)

	if slot2 then
		triggerButton(slot2._tr)
	end
end

slot0_0.AddDragListener = function(slot0_1)
	slot0_0.AddVerticalDrag(slot0_1.parent, function (slot0)
		slot0_1:Step(slot0 > 0 and -1 or 1)
	end, function ()
		local slot0
		slot0 = _.detect(slot0_1.childs, function (slot0)
			return slot0:IsCenter(slot0_1:GetCenterIndex())
		end)

		if slot0_1.OnRelease then
			slot0_1.OnRelease(slot0_1.binder, slot0)
		end
	end)
end

slot0_0.GetCenterIndex = function(slot0)
	return math.min(4, math.ceil(#slot0.childs / 2))
end

slot0_0.ScrollToCenter = function(slot0, slot1)
	local slot4
	slot4 = slot0:GetCenterIndex() - slot1:GetIndex()

	if slot4 == 0 then
		return
	end

	slot0:Step(slot4)
end

slot0_0.Step = function(slot0, slot1)
	local slot3
	slot2 = slot1 > 0 and "GoForward" or "GoBack"
	slot3 = math.abs(slot1)
	slot4 = slot0:GetCenterIndex()

	for slot8 = 1, slot3 do
		for slot12, slot13 in ipairs(slot0.childs) do
			slot13:Record()
		end

		slot9 = nil

		for slot13, slot14 in ipairs(slot0.childs) do
			slot14[slot2](slot14)

			if slot14:IsCenter(slot4) then
				slot9 = slot14
			end
		end

		if slot0.OnSelected then
			slot0.OnSelected(slot0.binder, slot9)
		end
	end
end

slot0_0.AddVerticalDrag = function(slot0, slot1_1, slot2_1)
	local slot3, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot3 = GetOrAddComponent(slot0, "EventTriggerListener")
	slot4_1 = 90
	slot5_1 = nil
	slot6_1 = 0
	slot7_1 = 0
	slot8_1 = 0

	slot3:AddBeginDragFunc(function (slot0, slot1)
		slot6_1 = 0
		slot7_1 = 0
		slot5_1 = slot1.position
		slot8_1 = slot5_1.y
	end)
	slot3:AddDragFunc(function (slot0, slot1)
		local slot2, slot3
		if slot1.position.y < slot8_1 and slot7_1 ~= 0 then
			slot5_1 = slot1.position
			slot7_1 = 0
		elseif slot8_1 < slot1.position.y and slot6_1 ~= 0 then
			slot5_1 = slot1.position
			slot6_1 = 0
		end

		slot2 = slot1.position.y - slot5_1.y
		slot3 = math.abs(math.floor(slot2 / slot4_1))

		if slot1_1 and slot6_1 < slot3 then
			slot6_1 = slot3

			slot1_1(slot2)
		end

		if slot1_1 and slot3 < slot7_1 then
			slot7_1 = slot3

			slot1_1(slot2)
		end

		slot8_1 = slot5_1.y
	end)
	slot3:AddDragEndFunc(function (slot0, slot1)
		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	for slot4, slot5 in ipairs(slot0.childs) do
		slot5:Dispose()
	end

	ClearEventTrigger(GetOrAddComponent(slot0.parent, "EventTriggerListener"))

	slot0.binder = nil
	slot0.OnSelected = nil
	slot0.OnRelease = nil
	slot0.childs = nil
end

return slot0_0
