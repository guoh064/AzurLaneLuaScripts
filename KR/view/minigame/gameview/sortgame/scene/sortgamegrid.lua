local slot0, slot1_0
slot0 = class("SortGameGrid")
slot1_0 = 3

slot0.Ctor = function(slot0_1, slot1, slot2, slot3)
	local slot9, slot12
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1._ad = findTF(slot0_1._tf, "ad")
	slot0_1._gridEventTriggerList = {}
	slot0_1._index = slot3
	slot0_1._itemsTF = {}
	slot0_1._itemsAnimator = {}
	slot0_1._itemsDftEvent = {}

	for slot7 = 1, slot1_0 do
		local slot8_1
		slot8_1 = slot7
		slot9 = findTF(slot0_1._tf, "ad/" .. slot8_1)

		table.insert(slot0_1._itemsTF, slot9)
		table.insert(slot0_1._gridEventTriggerList, GetOrAddComponent(findTF(slot9, "trigger"), typeof(EventTriggerListener)))
		table.insert(slot0_1._itemsAnimator, GetOrAddComponent(slot9, typeof(Animator)))

		slot12 = GetOrAddComponent(slot9, typeof(DftAniEvent))

		slot12:SetEndEvent(function ()
			local slot0
			if slot0_1._removeDic and slot0_1._removeDic[slot8_1] then
				slot0_1._removeDic[slot8_1] = nil
				slot0 = slot0_1._itemIdDic[slot8_1][1]
				slot0_1._itemIdDic[slot8_1][1] = 0

				if not slot0_1:MoveItemToBottom() then
					slot0_1:UpdateItem(slot8_1)
				elseif slot0_1._moveBottomCallback then
					slot0_1._moveBottomCallback(slot0_1._index)
				end
			end
		end)
		table.insert(slot0_1._itemsDftEvent, slot12)
		slot0_1:SetItemSelect(slot8_1, false)
		slot0_1:SetItemLock(slot8_1, false)
	end

	slot0_1._currentInputCount = 0
	slot0_1._right = {}
	slot0_1._middle = {}
	slot0_1._left = {}
	slot0_1._itemIdDic = {
		slot0_1._left,
		slot0_1._middle,
		slot0_1._right
	}

	for slot7 = 1, SortGameConst.grid_max_layer do
		table.insert(slot0_1._left, 0)
		table.insert(slot0_1._middle, 0)
		table.insert(slot0_1._right, 0)
	end
end

slot0.SetRemoveEventCallback = function(slot0, slot1)
	slot0._itemRemoveCallback = slot1
end

slot0.SetMoveBottomCallback = function(slot0, slot1)
	slot0._moveBottomCallback = slot1
end

slot0.SetScoreCallback = function(slot0, slot1)
	slot0._scoreCallback = slot1
end

slot0.SetType = function(slot0, slot1)
	slot0._gridType = slot1

	slot0:UpdateUI()
end

slot0.GetType = function(slot0)
	return slot0._gridType
end

slot0.GetInputLayerCount = function(slot0)
	return slot0._currentInputCount
end

slot0.HasInputEmptyLayer = function(slot0)
	if slot0._gridType == SortGameConst.grid_type_empty then
		return false
	end

	return slot0:GetInputEmptyLayer() <= SortGameConst.grid_max_layer
end

slot0.GetInputEmptyLayer = function(slot0)
	local slot1, slot6
	slot1 = 1

	for slot5 = 1, SortGameConst.grid_max_layer do
		slot6 = false

		for slot10 = 1, slot1_0 do
			if slot0._itemIdDic[slot10][slot5] ~= 0 then
				slot6 = true

				break
			end
		end

		if slot6 then
			slot1 = slot5 + 1
		end
	end

	return slot1
end

slot0.UpdateUI = function(slot0)
	if slot0._gridType == SortGameConst.grid_type_empty then
		slot0:SetVisible(false)
	else
		slot0:SetVisible(true)
	end

	for slot4 = 1, slot1_0 do
		if slot0._gridType == SortGameConst.grid_type_out then
			slot0:SetItemLock(slot4, slot4 ~= 2)
		else
			slot0:SetItemLock(slot4, false)
		end
	end
end

slot0.SetItemLock = function(slot0, slot1, slot2)
	setActive(findTF(slot0._itemsTF[slot1], "lock"), slot2)
end

slot0.PassItem = function(slot0)
	slot0._removeDic = {}

	for slot4 = 1, #slot0._itemsAnimator do
		slot0._removeDic[slot4] = true

		slot0._itemsAnimator[slot4]:SetTrigger("pass")
	end

	if slot0._scoreCallback then
		slot0._scoreCallback(slot0._index, slot0._itemIdDic[1][1])
	end
end

slot0.GetPosition = function(slot0)
	return slot0._tf.position
end

slot0.SetVisible = function(slot0, slot1)
	setActive(slot0._ad, slot1)
end

slot0.GetEmptyLayerFirst = function(slot0)
	local slot1, slot6
	slot1 = 0

	for slot5 = 1, SortGameConst.grid_max_layer do
		slot6 = false

		for slot10 = 1, slot1_0 do
			if slot0._itemIdDic[slot10][slot5] ~= 0 then
				slot6 = true

				break
			end
		end

		if not slot6 then
			slot1 = slot5

			break
		end
	end

	return slot1
end

slot0.GetLayerEmptyFlag = function(slot0, slot1)
	local slot2
	if SortGameConst.grid_max_layer < slot1 then
		return true
	end

	slot2 = false

	for slot6 = 1, slot1_0 do
		if slot0._itemIdDic[slot6][slot1] ~= 0 then
			slot2 = true

			break
		end
	end

	return not slot2
end

slot0.GetBottomIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = 1, slot1_0 do
		table.insert(slot1, slot0._itemIdDic[slot5][1])
	end

	return slot1
end

slot0.GetBottomId = function(slot0, slot1)
	return slot0._itemIdDic[slot1][1]
end

slot0.GetAllIds = function(slot0)
	local slot1, slot6
	slot1 = {}

	for slot5 = 1, slot1_0 do
		slot6 = {}

		for slot10 = 1, SortGameConst.grid_max_layer do
			table.insert(slot1, slot0._itemIdDic[slot5][slot10])
		end
	end

	return slot1
end

slot0.SetOffset = function(slot0, slot1)
	slot0._offset = slot1
	slot0._ad.anchoredPosition = Vector2(slot1[1] * SortGameConst.grid_bound[1], slot1[2] * SortGameConst.grid_bound[2])
end

slot0.checkItemPass = function(slot0)
	local slot1, slot2, slot3
	if slot0._gridType == SortGameConst.grid_type_empty or slot0._gridType == SortGameConst.grid_type_out then
		return false
	end

	slot1 = slot0:GetItemBottomId(1)
	slot2 = slot0:GetItemBottomId(2)
	slot3 = slot0:GetItemBottomId(3)

	if slot1 and slot2 and slot3 and slot1 ~= 0 and slot2 ~= 0 and slot3 ~= 0 and slot1 == slot2 and slot2 == slot3 then
		if slot0._itemRemoveCallback then
			slot0._itemRemoveCallback(slot0._index, slot1)
			slot0._itemRemoveCallback(slot0._index, slot2)
			slot0._itemRemoveCallback(slot0._index, slot3)
		end

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SortGameConst.SFX_PASS)
		slot0:PassItem()
	end
end

slot0.InputIds = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetInputEmptyLayer()

	if slot2 <= SortGameConst.grid_max_layer then
		print("插入层数 = " .. slot2)

		for slot6 = 1, slot1_0 do
			slot0._itemIdDic[slot6][slot2] = slot1[slot6]

			slot0:UpdateItem(slot6)
		end

		setActive(slot0._ad, true)

		slot0._currentInputCount = slot0._currentInputCount + 1
	else
		warning("插入失败！数据对齐出问题，需要排查")
	end
end

slot0.ReplaceId = function(slot0, slot1, slot2)
	slot0._itemIdDic[slot1][1] = slot2

	slot0:UpdateItem(slot1)
end

slot0.UpdateItem = function(slot0, slot1)
	if slot0._itemIdDic[slot1][1] ~= 0 then
		slot0:SetItemIcon(slot1, slot0._itemIdDic[slot1][1], "top")
	end

	if slot0._itemIdDic[slot1][2] ~= 0 then
		slot0:SetItemIcon(slot1, slot0._itemIdDic[slot1][2], "bottom")
	end

	setActive(findTF(slot0._itemsTF[slot1], "top"), slot0._itemIdDic[slot1][1] ~= 0)
	setActive(findTF(slot0._itemsTF[slot1], "bottom"), slot0._itemIdDic[slot1][2] ~= 0)
end

slot0.MoveItemToBottom = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1 and slot1 + 1
	slot2 = slot2 or 1
	slot3 = slot0:GetEmptyLayerFirst()

	if slot3 >= 1 and not slot0:GetLayerEmptyFlag(slot3 + 1) then
		for slot8 = 1, slot1_0 do
			slot0._itemIdDic[slot8][slot3] = slot0._itemIdDic[slot8][slot3 + 1]
			slot0._itemIdDic[slot8][slot3 + 1] = 0
		end

		return slot0:MoveItemToBottom(slot2)
	end

	if slot2 > 1 then
		for slot7 = 1, slot1_0 do
			slot0:UpdateItem(slot7)
			slot0._itemsAnimator[slot7]:SetTrigger("show")
		end
	end

	return slot2 > 1
end

slot0.SetShowAniamtion = function(slot0)
	for slot4 = 1, slot1_0 do
		slot0._itemsAnimator[slot4]:SetTrigger("show")
	end
end

slot0.GetItemBottomId = function(slot0, slot1)
	return slot0._itemIdDic[slot1][1]
end

slot0.InSertItem = function(slot0, slot1, slot2)
	if slot0._itemIdDic and slot0._itemIdDic[slot1] then
		slot0._itemIdDic[slot1][1] = slot2

		slot0:UpdateItem(slot1)
	end

	if not slot0:checkItemPass() then
		slot0:UpdateItem(slot1)
	end
end

slot0.CheckMoveBottom = function(slot0)
	if slot0:MoveItemToBottom() and slot0._moveBottomCallback then
		slot0._moveBottomCallback(slot0._index)
	end
end

slot0.SetItemAlpha = function(slot0, slot1, slot2)
	slot3 = slot0._itemsTF[slot1]

	slot0._itemsAnimator[slot1]:SetTrigger(slot2 and "alpha" or "normal")
	print("set alpha " .. slot1 .. " " .. tostring(slot2))
end

slot0.SetItemSelect = function(slot0, slot1, slot2)
	setActive(findTF(slot0._itemsTF[slot1], "select"), slot2)
end

slot0.SetItemIcon = function(slot0, slot1, slot2, slot3)
	local slot5_1
	slot5_1 = findTF(slot0._itemsTF[slot1], slot3 .. "/icon")

	setActive(slot5_1, false)
	GetSpriteFromAtlasAsync(SortGameConst.ui_atlas, "item_" .. slot2, function (slot0)
		if slot5_1 then
			setImageSprite(slot5_1, slot0, true)
			setActive(slot5_1, true)
		end
	end)
end

slot0.AddItemEventCallback = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot10
	for slot8 = 1, slot1_0 do
		local slot9_1
		slot9_1 = slot8
		slot10 = slot0_1._gridEventTriggerList[slot9_1]

		if slot10 then
			slot10:AddDragFunc(function (slot0, slot1)
				if slot0_1._itemIdDic[slot9_1][1] == 0 then
					return
				end

				if slot1_1 then
					slot1_1(slot0_1._index, slot9_1, slot1)
				end
			end)
			slot10:AddDragEndFunc(function (slot0, slot1)
				if slot0_1._itemIdDic[slot9_1][1] == 0 then
					return
				end

				if slot2_1 then
					slot2_1(slot0_1._index, slot9_1, slot1)
				end

				setActive(slot0_1._itemsTF[slot9_1], true)
			end)
			slot10:AddPointEnterFunc(function (slot0, slot1)
				if slot0_1._gridType == SortGameConst.grid_type_out then
					return
				end

				if slot0_1._itemIdDic[slot9_1][1] ~= 0 then
					return
				end

				if slot3_1 then
					slot3_1(slot0_1._index, slot9_1, slot1)
				end
			end)
			slot10:AddPointExitFunc(function (slot0, slot1)
				if slot0_1._gridType == SortGameConst.grid_type_out then
					return
				end

				if slot0_1._itemIdDic[slot9_1][1] ~= 0 then
					return
				end

				if slot4_1 then
					slot4_1(slot0_1._index, slot9_1, slot1)
				end
			end)
		end
	end
end

slot0.ClearItems = function(slot0)
	slot0._currentInputCount = 0

	for slot4 = 1, slot1_0 do
		for slot8 = 1, SortGameConst.grid_max_layer do
			slot0._itemIdDic[slot4][slot8] = 0
		end

		slot0:UpdateItem(slot4)
	end
end

slot0.GetInputEmptyCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5 = 1, slot1_0 do
		if slot0._gridType ~= SortGameConst.grid_type_out and slot0._gridType ~= SortGameConst.grid_type_empty and slot0._itemIdDic[slot5][1] == 0 then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0.Stop = function(slot0)
	for slot4 = 1, #slot0._itemsAnimator do
		slot0._itemsAnimator[slot4].speed = 0
	end
end

slot0.Resume = function(slot0)
	for slot4 = 1, #slot0._itemsAnimator do
		slot0._itemsAnimator[slot4].speed = 1
	end
end

slot0.Clear = function(slot0)
	slot0._currentInputCount = 0

	for slot4 = 1, #slot0._itemsAnimator do
		slot0._itemsAnimator[slot4].speed = 1
	end

	for slot4 = 1, slot1_0 do
		for slot8 = 1, SortGameConst.grid_max_layer do
			slot0._itemIdDic[slot4][slot8] = 0
		end

		slot0:SetItemSelect(slot4, false)
	end

	setActive(slot0._ad, false)

	for slot4 = 1, slot1_0 do
		slot0:UpdateItem(slot4)
	end

	slot0._removeDic = {}
end

slot0.Dispose = function(slot0)
	for slot4 = 1, #slot0._gridEventTriggerList do
		ClearEventTrigger(slot0._gridEventTriggerList[slot4])
	end
end

return slot0
