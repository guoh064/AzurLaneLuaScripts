local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0
slot0_0 = class("PipeMapControl")
slot1_0 = nil
slot2_0 = "left"
slot3_0 = "right"
slot4_0 = "top"
slot5_0 = "bottom"
slot6_0 = 0
slot7_0 = 0
slot8_0 = 1
slot9_0 = 2
slot10_0 = 1
slot11_0 = 2
slot0_0.CLICK_MAP_ITEM = "click map item"

slot12_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		ctor = function (slot0_2)
			slot0_2._itemTf = slot0_1
			slot0_2._index = slot1_1
			slot0_2._uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
			slot0_2._canvasGroup = GetComponent(slot0_2._itemTf, typeof(CanvasGroup))
			slot0_2._animTf = findTF(slot0_2._itemTf, "anim")
			slot0_2._imgTf = findTF(slot0_2._animTf, "img")
			slot0_2._imgFullTf = findTF(slot0_2._animTf, "imgFull")
			slot0_2._animator = GetComponent(findTF(slot0_2._itemTf, "anim"), typeof(Animator))
			slot0_2._eventCallback = slot2_1
			slot0_2._freeze = false
			slot0_2._dftEvent = GetComponent(slot0_2._animTf, typeof(DftAniEvent))
			slot0_2._clickTf = findTF(slot0_2._animTf, "click")
			slot0_2._eventTriggerListener = GetOrAddComponent(slot0_2._clickTf, typeof(EventTriggerListener))

			slot0_2._eventTriggerListener:AddPointDownFunc(function ()
				if not slot0_2._data and slot0_2._eventCallback then
					slot0_2._eventCallback(slot0_0.CLICK_MAP_ITEM, slot0_2)
				end
			end)
		end,
		setData = function (slot0, slot1)
			slot0._data = slot1

			if slot0._data then
				slot0._animationFlag = false

				slot0:loadImg(slot0._data.img, slot0._data.img_full)
				slot0:setItemVisible(true)
				slot0:setAlpha(1)
			else
				slot0:setItemVisible(false)
			end
		end,
		getData = function (slot0)
			return slot0._data
		end,
		setTempData = function (slot0, slot1)
			if slot0._data then
				warning("已经存在格子数据，无需设置预览数据")

				return
			end

			slot0._tempData = slot1

			slot0:loadImg(slot0._tempData.img, slot0._tempData.img_full)
			slot0:setItemVisible(true)
			slot0:setAlpha(0.5)
		end,
		getTempData = function (slot0)
			return slot0._tempData
		end,
		loadImg = function (slot0, slot1, slot2)
			setImageSprite(slot0._imgTf, slot1_0.GetSprite(slot1))
			setImageSprite(slot0._imgFullTf, slot1_0.GetSprite(slot2))
		end,
		setItemVisible = function (slot0, slot1)
			setActive(slot0._imgTf, slot1)
			setActive(slot0._imgFullTf, slot1)
		end,
		changeTempToReal = function (slot0)
			if slot0._tempData then
				slot0:setData(slot0._tempData)

				slot0._tempData = nil
			end
		end,
		setTriggerName = function (slot0, slot1)
			if slot0._animationFlag then
				return
			end

			slot0._animationFlag = true

			if slot0.animTriggerName then
				slot0._animator:ResetTrigger(slot0.animTriggerName)
			end

			slot0.animTriggerName = slot1
		end,
		playAnim = function (slot0_2, slot1_2)
			slot0_2._success = true

			if slot0_2.animTriggerName then
				slot0_2._animator:SetTrigger(slot0_2.animTriggerName)

				if slot1_2 then
					slot0_2._dftEvent:SetEndEvent(function ()
						slot1_2()
						slot0_2._dftEvent:SetEndEvent(nil)
					end)
				end
			end
		end,
		getAnimationFlag = function (slot0)
			return slot0._animationFlag
		end,
		setVisible = function (slot0, slot1)
			setActive(slot0._itemTf, slot1)
		end,
		freeze = function (slot0, slot1)
			slot0._freeze = slot1

			slot0:setVisible(not slot0._freeze)
		end,
		getFreeze = function (slot0)
			return slot0._freeze
		end,
		getSuccess = function (slot0)
			return slot0._success
		end,
		setSelect = function (slot0, slot1)
			slot0:setTempData(slot1)
		end,
		setAlpha = function (slot0, slot1)
			slot0._canvasGroup.alpha = slot1
		end,
		setPosition = function (slot0, slot1)
			slot0._itemTf.anchoredPosition = slot1
		end,
		getIndex = function (slot0)
			return slot0._index
		end,
		clear = function (slot0)
			slot0._data = nil
			slot0._tempData = nil
			slot0._success = false

			slot0:setItemVisible(false)
			slot0:setAlpha(1)
		end,
		getScreenPos = function (slot0, slot1)
			if not slot0._screenPos then
				slot0:updateScreenPos()
			end

			return slot0._screenPos
		end,
		updateScreenPos = function (slot0)
			slot0._screenPos = slot0._uiCamera:WorldToScreenPoint(slot0._itemTf.position)
		end,
		getDirect = function (slot0)
			return slot0._data.direct
		end,
		dispose = function (slot0)
			ClearEventTrigger(slot0._eventTriggerListener)
		end
	}

	slot3:ctor()

	return slot3
end

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	slot1_0 = PipeGameVo
	slot0_1._mapTf = slot1
	slot0_1._eventCallback = slot2
	slot0_1._mapItems = {}

	slot0_1.mapItemCallback = function(slot0, slot1)
		if slot0_0.CLICK_MAP_ITEM == slot0 then
			if slot0_1._dragTempItem then
				slot0_1._dragTempItem:clear()

				slot0_1._dragTempItem = nil
			end

			slot0_1._eventCallback(PipeGameEvent.STOP_RECT_DRAG)

			if not slot0_1._clickTempItem then
				slot0_1._clickTempItem = slot1

				slot0_1._eventCallback(PipeGameEvent.SET_TOP_RECT)
			elseif slot0_1._clickTempItem ~= slot1 then
				slot0_1._clickTempItem:clear()

				slot0_1._clickTempItem = slot1

				slot0_1._eventCallback(PipeGameEvent.SET_TOP_RECT)
			elseif slot0_1._clickTempItem:getTempData() then
				slot0_1._clickTempItem:changeTempToReal()

				slot0_1._clickTempItem = nil

				slot0_1._eventCallback(PipeGameEvent.REMOVE_RECT_TOP)

				if slot0_1:checkFull() then
					slot0_1:startOverAniamtion()
				end
			end
		end
	end
end

slot0_0.setClickTempItem = function(slot0, slot1)
	if slot0._clickTempItem and not slot0._clickTempItem:getTempData() then
		slot0._clickTempItem:setTempData(slot1)
	end
end

slot0_0.start = function(slot0)
	local slot4, slot5
	slot0._overFlag = false
	slot0._clickTempItem = nil
	slot0._gameRoundData = PipeGameVo.GetRoundData()
	slot0._mapBound = slot0._gameRoundData.map_bound
	slot0._mapSpacing = slot0._gameRoundData.item_spacing
	slot0._inputIndex = slot0._gameRoundData.input_index
	slot0._randomId = slot0._gameRoundData.random_id
	slot0._randomItemData = PipeGameConst.map_random_data[slot0._randomId]
	slot4 = slot0._mapSpacing[2] * slot0._mapBound[2]
	findTF(slot0._mapTf, "bg").sizeDelta = Vector2(slot0._mapSpacing[1] * slot0._mapBound[1], slot4)
	slot0._maxItem = slot0._mapBound[1] * slot0._mapBound[2]

	for slot4 = 1, slot0._maxItem do
		slot5 = nil

		if slot4 > #slot0._mapItems then
			slot5 = slot12_0(PipeGameVo.GetTplItemFromPool(PipeGameConst.tpl_map_item, slot0._mapTf), slot4, slot0.mapItemCallback)

			slot5:setPosition(slot0:getItemPosByIndex(slot4, slot0._mapBound[1], slot0._mapSpacing))
			table.insert(slot0._mapItems, slot5)
		else
			slot5 = slot0._mapItems[slot4]
		end

		slot5:freeze(false)
		slot5:clear()
		slot5:setData(slot0:getRandomItemByIndex(slot4))
	end

	for slot4 = slot0._maxItem + 1, #slot0._mapItems do
		slot0._mapItems[slot4]:freeze(true)
	end
end

slot0_0.getRandomItemByIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._randomItemData.list) do
		if slot6[1] == slot1 then
			if type(slot6[2]) == "number" then
				return PipeGameConst.map_item_data[slot6[2]]
			elseif type(slot6[2]) == "table" then
				return PipeGameConst.map_item_data[slot6[2][math.random(1, #slot6[2])]]
			end
		end
	end

	return nil
end

slot0_0.step = function(slot0, slot1)
	local slot3
	if slot1_0.draging then
		if slot0._clickTempItem then
			slot0._clickTempItem:clear()

			slot0._clickTempItem = nil
		end

		slot3 = slot0:getItemByScreenPos(slot1_0.dragScreenPos)

		if slot3 and not slot3:getData() then
			if slot0._dragTempItem ~= slot3 then
				if slot0._dragTempItem then
					slot0._dragTempItem:clear()
				end

				slot0._dragTempItem = slot3

				slot0._dragTempItem:setTempData(slot1_0.dragItem)
			end
		else
			if slot0._dragTempItem then
				slot0._dragTempItem:clear()
			end

			slot0._dragTempItem = nil
		end

		slot0._draging = slot1_0.draging
	else
		if slot0._draging and slot0._dragTempItem then
			slot0._dragTempItem:changeTempToReal()

			slot0._dragTempItem = nil

			slot0._eventCallback(PipeGameEvent.REMOVE_RECT_TOP)

			if slot0:checkFull() then
				slot0:startOverAniamtion()
			end
		end

		slot0._draging = slot1_0.draging
	end

	if slot1_0.gameDragTime <= 0 then
		slot0:startOverAniamtion()
	end
end

slot0_0.startOverAniamtion = function(slot0_1)
	local slot1, slot2
	if slot0_1._overFlag then
		return
	end

	slot0_1._eventCallback(PipeGameEvent.START_SETTLEMENT)

	slot0_1._overFlag = true
	slot0_1._animationRound = 1
	slot1 = {}
	slot2 = slot0_1:getItemByIndex(slot0_1._inputIndex)

	if slot2:getData() and (slot2:getDirect()[2] == 0 or slot2:getDirect()[2] == 1) then
		slot2:setTriggerName(slot4_0)
		table.insert(slot1, slot2)
		slot0_1:playOverAniamtion(slot1, function ()
			slot0_1._eventCallback(PipeGameEvent.PALY_ANIMATION_COMPLETE)
		end)
	else
		slot0_1._eventCallback(PipeGameEvent.PALY_ANIMATION_COMPLETE)
	end
end

slot0_0.getSuccessCount = function(slot0)
	local slot1, slot6
	slot1 = 0

	for slot5 = 1, #slot0._mapItems do
		slot6 = slot0._mapItems[slot5]

		if slot6:getSuccess() and not slot6:getFreeze() then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.checkFull = function(slot0)
	local slot1
	slot1 = 0

	for slot5 = 1, #slot0._mapItems do
		if not slot0._mapItems[slot5]:getFreeze() and not slot0._mapItems[slot5]:getData() then
			slot1 = slot1 + 1
		end
	end

	return slot1 == 0
end

slot0_0.playOverAniamtion = function(slot0_1, slot1, slot2_1, slot3)
	local slot8, slot14, slot18, slot4_1, slot5_1, slot6_1, slot7_1
	slot4_1 = {}
	slot5_1 = 0
	slot6_1 = #slot1
	slot7_1 = slot3 and slot3 + 1 or 1

	slot8 = function()
		slot5_1 = slot5_1 + 1

		if slot5_1 == slot6_1 then
			if #slot4_1 == 0 and slot2_1 then
				slot2_1()
			else
				slot0_1:playOverAniamtion(slot4_1, slot2_1, slot7_1)
			end
		end
	end

	for slot12, slot13 in ipairs(slot1) do
		slot14 = slot0_1:getItemsByDirect(slot13, slot7_1)
		slot18 = slot14

		slot0_1:setItemsTriggerName(slot13, slot18)

		for slot18, slot19 in ipairs(slot14) do
			if not table.contains(slot4_1, slot19) then
				table.insert(slot4_1, slot19)
			end
		end

		slot13:playAnim(slot8)
	end
end

slot0_0.setItemsTriggerName = function(slot0, slot1, slot2)
	local slot8, slot9, slot10
	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot1:getIndex()
		slot9 = slot7:getIndex()
		slot10 = nil

		if slot9 < slot8 then
			if slot9 == slot8 - 1 then
				slot10 = slot3_0
			else
				slot10 = slot5_0
			end
		elseif slot8 < slot9 then
			slot10 = slot9 == slot8 + 1 and slot2_0 or slot4_0
		end

		if slot10 then
			slot7:setTriggerName(slot10)
		end
	end
end

slot0_0.getItemsByDirect = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot11, slot13
	slot3 = {}
	slot4 = slot0._mapBound[1]
	slot5 = slot1:getDirect()
	slot6 = slot1:getIndex()

	if slot5[1] == slot6_0 or slot5[1] == slot11_0 then
		table.insert(slot3, slot6 + 1)
	end

	if slot5[1] == slot6_0 or slot5[1] == slot10_0 then
		table.insert(slot3, slot6 - 1)
	end

	if slot5[2] == slot7_0 or slot5[2] == slot8_0 then
		table.insert(slot3, slot6 - slot0._mapBound[1])
	end

	if slot5[2] == slot7_0 or slot5[2] == slot9_0 then
		table.insert(slot3, slot6 + slot0._mapBound[1])
	end

	for slot10 = #slot3, 1, -1 do
		slot11 = slot0:getItemByIndex(slot3[slot10])

		if slot11 and slot11:getData() then
			if not slot0:checkItemSuccess(slot6, slot11:getIndex(), slot5, slot11:getDirect()) then
				table.remove(slot3, slot10)
			end
		else
			table.remove(slot3, slot10)
		end
	end

	slot7 = {}

	for slot11, slot12 in ipairs(slot3) do
		slot13 = slot0:getItemByIndex(slot12)

		if slot13 and not slot13:getAnimationFlag() then
			table.insert(slot7, slot13)
		end
	end

	return slot7
end

slot0_0.checkItemSuccess = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot10
	slot5 = false
	slot6 = slot0._mapBound[1]
	slot7 = slot3[1]
	slot8 = slot3[2]
	slot9 = slot4[1]
	slot10 = slot4[2]

	if slot2 - slot1 == 1 then
		if (slot7 == slot6_0 or slot7 == slot11_0) and (slot9 == slot6_0 or slot9 == slot10_0) then
			if (slot1 - 1) % slot6 == slot6 - 1 then
				slot5 = false
			else
				slot5 = true
			end
		end
	elseif slot1 - slot2 == 1 then
		if (slot7 == slot6_0 or slot7 == slot10_0) and (slot9 == slot6_0 or slot9 == slot11_0) then
			if (slot1 - 1) % slot6 == 0 then
				slot5 = false
			else
				slot5 = true
			end
		end
	elseif slot2 - slot1 == slot6 then
		if (slot8 == slot7_0 or slot8 == slot9_0) and (slot10 == slot7_0 or slot10 == slot8_0) then
			slot5 = true
		end
	elseif slot1 - slot2 == slot6 and (slot8 == slot7_0 or slot8 == slot8_0) and (slot10 == slot7_0 or slot10 == slot9_0) then
		slot5 = true
	end

	return slot5
end

slot0_0.getItemByIndex = function(slot0, slot1)
	return slot0._mapItems[slot1]
end

slot0_0.getItemByScreenPos = function(slot0, slot1)
	local slot2, slot7, slot8
	slot2 = slot0:getScreentScaleRate()

	for slot6 = 1, #slot0._mapItems do
		slot7 = slot0._mapItems[slot6]
		slot8 = slot7:getScreenPos()

		if slot8.x < slot1.x and slot1.x < slot8.x + slot0._mapSpacing[1] / slot2.x and slot1.y < slot8.y and slot1.y > slot8.y - slot0._mapSpacing[2] / slot2.y then
			return slot7
		end
	end

	return nil
end

slot0_0.getScreentScaleRate = function(slot0)
	slot3 = tf(GameObject.Find("UICamera/Canvas"))

	return Vector2(slot3.sizeDelta.x / UnityEngine.Screen.width, slot3.sizeDelta.y / UnityEngine.Screen.height)
end

slot0_0.getItemPosByIndex = function(slot0, slot1, slot2, slot3)
	return Vector2((slot1 - 1) % slot2 * slot3[1], -math.floor((slot1 - 1) / slot2) * slot3[2])
end

slot0_0.stop = function(slot0)
end

slot0_0.clear = function(slot0)
	if slot0._dragTempItem then
		slot0._dragTempItem:clear()

		slot0._dragTempItem = nil
	end
end

slot0_0.dispose = function(slot0)
end

return slot0_0
