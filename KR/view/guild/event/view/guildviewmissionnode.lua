local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("GuildViewMissionNode")
slot1_0 = 200
slot2_0 = 150
slot3_0 = 100
slot0_0.LINE_LEFT = 1
slot0_0.LINE_RIGHT = 2
slot0_0.TOP_LINK = 3
slot0_0.BOTTOM_LINK = 4
slot0_0.CENTER_LINK = 5
slot0_0.TOP_HRZ_LINK = 6
slot0_0.BOTTOM_HRZ_LINK = 7

slot0_0.Ctor = function(slot0, slot1)
	slot0._go = slot1.go
	slot0._tf = tf(slot0._go)
	slot0.slot = slot1.slot
	slot0.data = slot1.data
	slot0.parent = slot1.parent
	slot0.childs = {}
	slot0.offset = 0
	slot0.lineContainer = slot0._tf:Find("lines")
	slot0.lines = {}
	slot0.subLockBg = slot0._tf:Find("sub_lock")
	slot0.subUnlockBg = slot0._tf:Find("sub_unlock")
	slot0.unlockBg = slot0._tf:Find("unlock")
	slot0.lockBg = slot0._tf:Find("lock")
	slot0.nameTxt = slot0._tf:Find("Text"):GetComponent(typeof(Text))
	slot0.selected = slot0._tf:Find("selected")
	slot0.tip = slot0._tf:Find("tip")
end

slot0_0.Init = function(slot0)
	slot0:UpdateStyle()
	slot0:CalcOffset()
	slot0:SetPosition()
end

slot0_0.IsFinish = function(slot0)
	return slot0.data:IsFinish()
end

slot0_0.IsUnLock = function(slot0)
	if not slot0.parent then
		return true
	else
		return slot0:ParentIFinish() and slot0:IsActive()
	end
end

slot0_0.ParentIFinish = function(slot0)
	if not slot0.parent then
		return false
	end

	return slot0.parent:IsFinish()
end

slot0_0.ParentIsFinishByServer = function(slot0)
	if not slot0.parent then
		return false
	end

	return slot0.parent.data:IsFinishedByServer()
end

slot0_0.IsActive = function(slot0)
	return slot0.data:IsActive()
end

slot0_0.GetParentId = function(slot0)
	if not slot0.parent then
		return 0
	end

	return slot0.parent.data.id
end

slot0_0.UpdateData = function(slot0, slot1)
	slot0.data = slot1

	slot0:UpdateStyle()
	slot0:UpdateLineStyle()

	for slot5, slot6 in ipairs(slot0.childs) do
		slot6:UpdateStyle()
		slot6:UpdateLineStyle()
	end
end

slot0_0.UpdateStyle = function(slot0)
	local slot1, slot2, slot3, slot6
	slot1 = slot0:IsFinish()
	slot2 = not slot0:IsUnLock()
	slot3 = slot0:IsMain()

	setActive(slot0.subLockBg, not slot1 and not slot3 and slot2)

	slot6 = not slot1 and not slot3 and not slot2

	setActive(slot0.subUnlockBg, slot6)

	slot6 = not slot1 and slot3 and not slot2

	setActive(slot0.unlockBg, slot6)
	setActive(slot0.lockBg, not slot1 and slot3 and slot2)

	slot0.nameTxt.text = slot2 and "" or slot0.data:GetName()

	slot0:UpdateTip()
end

slot0_0.UpdateTip = function(slot0)
	setActive(slot0.tip, slot0:IsUnLock() and slot0.data:CanFormation() and not slot0:IsFinish())
end

slot4_0 = {
	"blue",
	"gray",
	"yellow"
}

slot0_0.UpdateLineStyle = function(slot0)
	local slot2, slot3, slot4, slot5, slot9, slot11, slot1_1
	slot1_1 = nil

	slot1_1 = function(slot0, slot1_2)
		if slot0.gameObject.name == "line" then
			slot0:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/guildmissionui_atlas", slot1_2 .. "_line")
		elseif slot0.gameObject.name == "head" then
			slot0:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/guildmissionui_atlas", slot1_2)
		elseif slot0.gameObject.name == "adapter" then
			eachChild(slot0, function (slot0)
				slot1_1(slot0, slot1_2)
			end)
		end
	end

	slot2 = slot0:IsFinish()

	for slot6, slot7 in ipairs(slot0.childs) do
		slot9 = slot7:IsMain()

		for slot13, slot14 in ipairs(slot0.lines[slot7]) do
			slot1_1(slot14.tf, slot2 and slot4_0[2] or slot9 and slot4_0[3] or slot4_0[1])
		end
	end

	slot3 = slot0.lines[slot0] or {}
	slot4 = slot0:IsMain()
	slot5 = true

	if slot0.parent then
		slot5 = slot0.parent:IsFinish()
	end

	for slot9, slot10 in ipairs(slot3) do
		slot11 = nil

		slot1_1(slot10.tf, slot10.type == slot0_0.LINE_LEFT and ((slot2 or slot5) and slot4_0[2] or slot4 and slot4_0[3] or slot4_0[1]) or slot2 and slot4_0[2] or slot4 and slot4_0[3] or slot4_0[1])
	end
end

slot0_0.Selected = function(slot0, slot1)
	setActive(slot0.selected, slot1)
end

slot0_0.CalcOffset = function(slot0)
	local slot1, slot3, slot4, slot5, slot6
	if not slot0.parent then
		slot0.offset = 0

		return
	end

	if #slot0.parent.childs == 2 then
		slot1 = slot0:IsMain()
		slot2 = slot0:GetParentOffset()
		slot3 = 1
		slot4 = -1
		slot5 = math.abs(slot2 + slot3)
		slot6 = math.abs(slot2 + slot4)

		if slot6 <= slot5 then
			slot0.offset = slot1 and slot4 or slot3
		elseif slot5 < slot6 then
			slot0.offset = slot1 and slot3 or slot4
		end
	elseif #slot0.parent.childs == 1 then
		slot0.offset = 0 - slot0.parent:GetFirstNodeOffset()
	end
end

slot0_0.GetLocalPosition = function(slot0)
	local slot1, slot4
	if slot0.parent then
		slot1 = slot0:GetOffset()
		slot4 = slot0:IsMain() and 0 or slot3_0

		return Vector3((slot0.slot - 1) * (slot1_0 + slot0._tf.sizeDelta.x), slot0.parent:GetLocalPosition().y + slot1 * slot2_0 + (slot1 > 0 and slot4 or -slot4), 0)
	else
		return Vector3(0, 0, 0)
	end
end

slot0_0.SetPosition = function(slot0)
	slot0._tf.anchoredPosition = slot0:GetLocalPosition()
end

slot0_0.AddChild = function(slot0, slot1)
	table.insert(slot0.childs, slot1)
end

slot0_0.GetChilds = function(slot0)
	return slot0.childs
end

slot0_0.HasParent = function(slot0)
	return slot0.parent ~= nil
end

slot0_0.HasChild = function(slot0)
	return #slot0.childs > 0
end

slot0_0.IsMain = function(slot0)
	return slot0.data:IsMain()
end

slot0_0.GetOffset = function(slot0)
	return slot0.offset
end

slot0_0.GetParentOffset = function(slot0)
	assert(slot0.parent)

	return slot0.parent:GetOffset()
end

slot0_0.GetFirstNodeOffset = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = slot0

	while slot2.parent ~= nil do
		slot1 = slot1 + slot2:GetOffset()
		slot2 = slot2.parent
	end

	return slot1
end

slot0_0.AddLine = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot1 = tf(slot1)

	SetParent(slot1, slot0.lineContainer)

	if slot2 == slot0_0.LINE_LEFT then
		if slot0:IsMain() then
			slot1.anchorMax = Vector2(0, 0.5)
			slot1.anchorMin = Vector2(0, 0.5)
			slot1.pivot = Vector2(1, 0.5)
			slot1.anchoredPosition = Vector2(0, 0)
		else
			slot1.pivot = Vector2(1, 0.5)

			if slot0:GetOffset() > 0 then
				slot1.anchorMax = Vector2(0.5, 0)
				slot1.anchorMin = Vector2(0.5, 0)
				slot1.eulerAngles = Vector3(0, 0, 90)
				slot1.anchoredPosition = Vector2(0, 0)
			else
				slot1.anchorMax = Vector2(0.5, 1)
				slot1.anchorMin = Vector2(0.5, 1)
				slot1.eulerAngles = Vector3(0, 0, -90)
				slot1.anchoredPosition = Vector2(0, 0)
			end
		end
	elseif slot2 == slot0_0.LINE_RIGHT then
		slot1.anchorMax = Vector2(1, 0.5)
		slot1.anchorMin = Vector2(1, 0.5)
		slot1.pivot = Vector2(0, 0.5)
		slot1.anchoredPosition = Vector2(0, 0)
	elseif slot2 == slot0_0.TOP_LINK then
		slot1.anchorMax = Vector2(1, 0.5)
		slot1.anchorMin = Vector2(1, 0.5)
		slot1.pivot = Vector2(1, 0.5)
		slot5 = slot0.lines[slot0][1].tf.sizeDelta.x
		slot1.anchoredPosition = Vector2(slot5, 0)
		slot1.eulerAngles = Vector3(0, 0, -90)
		slot6 = slot3:GetLocalPosition().y - slot0:GetLocalPosition().y

		if slot3:IsMain() then
			slot1.sizeDelta = Vector2(slot6, slot1.sizeDelta.y)
		else
			slot1.sizeDelta = Vector2(slot6 - slot5 - slot0._tf.sizeDelta.y / 2, slot1.sizeDelta.y)
		end
	elseif slot2 == slot0_0.BOTTOM_LINK then
		slot1.anchorMax = Vector2(1, 0.5)
		slot1.anchorMin = Vector2(1, 0.5)
		slot1.pivot = Vector2(1, 0.5)
		slot5 = slot0.lines[slot0][1].tf.sizeDelta.x
		slot1.anchoredPosition = Vector2(slot5, 0)
		slot1.eulerAngles = Vector3(0, 0, 90)
		slot6 = slot3:GetLocalPosition().y - slot0:GetLocalPosition().y

		if slot3:IsMain() then
			slot1.sizeDelta = Vector2(-slot6, slot1.sizeDelta.y)
		else
			slot1.sizeDelta = Vector2(-slot6 - slot5 - slot0._tf.sizeDelta.y / 2, slot1.sizeDelta.y)
		end
	elseif slot2 == slot0_0.TOP_HRZ_LINK then
		slot4 = slot0.lines[slot3][1].tf
		slot6 = slot0.lines[slot0][1].tf.sizeDelta.x
		slot1.anchoredPosition = Vector2(slot4.anchoredPosition.x, slot4.sizeDelta.x + slot4.anchoredPosition.y)
		slot8 = slot3:GetLocalPosition()
		slot9 = slot0:GetLocalPosition()
		slot10 = nil

		if slot3:IsMain() then
			slot10 = slot8.x - slot9.x - 2 * slot6 - slot0._tf.sizeDelta.x
		else
			nextNodeLposX = slot8.x + slot0._tf.sizeDelta.x / 2
			slot10 = nextNodeLposX - slot9.x - slot0._tf.sizeDelta.x - slot6
		end

		slot1.sizeDelta = Vector2(slot10, slot1.sizeDelta.y)
	elseif slot2 == slot0_0.BOTTOM_HRZ_LINK then
		slot4 = slot0.lines[slot3][1].tf
		slot6 = slot0.lines[slot0][1].tf.sizeDelta.x
		slot1.anchoredPosition = Vector2(slot4.anchoredPosition.x, slot4.anchoredPosition.y - slot4.sizeDelta.x)
		slot8 = slot3:GetLocalPosition()
		slot9 = slot0:GetLocalPosition()
		slot10 = nil

		if slot3:IsMain() then
			slot10 = slot8.x - slot9.x - 2 * slot6 - slot0._tf.sizeDelta.x
		else
			nextNodeLposX = slot8.x + slot0._tf.sizeDelta.x / 2
			slot10 = nextNodeLposX - slot9.x - slot0._tf.sizeDelta.x - slot6
		end

		slot1.sizeDelta = Vector2(slot10, slot1.sizeDelta.y)
	elseif slot2 == slot0_0.CENTER_LINK then
		slot7 = slot0.lines[slot0][1].tf.sizeDelta.x
		slot1.anchorMax = Vector2(1, 0.5)
		slot1.anchorMin = Vector2(1, 0.5)
		slot1.anchoredPosition = Vector2(slot7, 0)
		slot1.sizeDelta = Vector2(slot3:GetLocalPosition().x - slot0:GetLocalPosition().x - slot0._tf.sizeDelta.x - 2 * slot7, slot1.sizeDelta.y)
	end

	if not slot0.lines[slot3] then
		slot0.lines[slot3] = {}
	end

	table.insert(slot0.lines[slot3], {
		tf = slot1,
		type = slot2
	})
end

return slot0_0
