local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("PipeRectControll")
slot1_0 = nil
slot2_0 = 140
slot3_0 = 4
slot4_0 = Vector2(0, 90)

slot5_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		ctor = function (slot0_2)
			slot0_2._rectItem = slot0_1
			slot0_2._dragContent = slot1_1
			slot0_2._rectImg = findTF(slot0_2._rectItem, "img")
			slot0_2._rectSelect = findTF(slot0_2._rectItem, "select")
			slot0_2._rectParent = slot0_2._rectItem.parent
			slot0_2._eventCallback = slot2_1
			slot0_2._eventTrigger = GetOrAddComponent(slot0_2._rectItem, typeof(EventTriggerListener))
			slot0_2._uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
			slot0_2._dragPos = Vector2(0, 0)
			slot0_2._draging = false

			slot0_2._eventTrigger:AddBeginDragFunc(function (slot0, slot1, slot2)
				local slot4
				if slot1_0.startSettlement then
					return
				end

				if slot0_2._index == 1 and not slot0_2:isTweening() then
					slot0_2._screenScaleRate = slot0_2:getScreentScaleRate()
					slot0_2._draging = true
					slot1_0.draging = true
					slot1_0.dragItem = slot0_2._itemData
					slot1_0.dragScreenPos = slot1.position
					slot0_2._startDragPos = slot1.position
					slot0_2._startTfPos = slot0_2._rectImg.anchoredPosition
					slot4 = slot0_2._rectImg:InverseTransformPoint(slot0_2._uiCamera:ScreenToWorldPoint(slot1.position))
					slot4.x = slot4.x - slot2_0 / 2
					slot4.y = slot4.y + slot4_0.y
					slot0_2._startOffsetPos = slot4

					setParent(slot0_2._rectImg, slot0_2._dragContent, false)
				end
			end)
			slot0_2._eventTrigger:AddDragFunc(function (slot0, slot1, slot2)
				if not slot0_2._draging then
					return
				end

				if slot1_0.startSettlement then
					slot0_2:stopDrag()

					return
				end

				slot1_0.dragScreenPos = Vector2(slot1.position.x, slot1.position.y + slot4_0.y)
				slot0_2._dragPos.x = slot0_2._startOffsetPos.x + (slot1.position.x - slot0_2._startDragPos.x) * slot0_2._screenScaleRate.x
				slot0_2._dragPos.y = slot0_2._startOffsetPos.y + (slot1.position.y - slot0_2._startDragPos.y) * slot0_2._screenScaleRate.y
				slot0_2._rectImg.anchoredPosition = slot0_2._dragPos
			end)
			slot0_2._eventTrigger:AddDragEndFunc(function (slot0, slot1, slot2)
				if slot1_0.startSettlement then
					return
				end

				if slot0_2._index == 1 then
					slot0_2:stopDrag()
				end
			end)
			slot0_2:setActive(false)
		end,
		stopDrag = function (slot0)
			if slot0._draging then
				slot0._draging = false
				slot1_0.draging = false
				slot1_0.dragItem = nil
				slot1_0.dragScreenPos = nil

				SetParent(slot0._rectImg, slot0._rectItem, false)

				if slot0._startTfPos then
					slot0._rectImg.anchoredPosition = Vector2(0, 0)
				end
			end
		end,
		getScreentScaleRate = function (slot0)
			slot3 = tf(GameObject.Find("UICamera/Canvas"))

			return Vector2(slot3.sizeDelta.x / UnityEngine.Screen.width, slot3.sizeDelta.y / UnityEngine.Screen.height)
		end,
		setItem = function (slot0, slot1)
			slot0._itemData = slot1

			if slot0._itemData then
				slot0:setImg(slot0._itemData.img)
				slot0:setActive(true)
			else
				slot0:setActive(false)
			end
		end,
		isTweening = function (slot0)
			return LeanTween.isTweening(go(slot0._rectItem))
		end,
		getItem = function (slot0)
			return slot0._itemData
		end,
		setActive = function (slot0, slot1)
			setActive(slot0._rectItem, slot1)
		end,
		setIndex = function (slot0, slot1, slot2)
			if not slot2 then
				slot0:setPostionByIndex(slot1)
			else
				slot0:fadeTo(slot1)
			end

			slot0._index = slot1

			setActive(slot0._rectSelect, slot1 == 1)
		end,
		setImg = function (slot0, slot1)
			setImageSprite(slot0._rectImg, slot1_0.GetSprite(slot1))
		end,
		fadeTo = function (slot0_2, slot1)
			local slot4_2
			slot0_2:clearTween()

			slot4_2 = Vector2(0, slot0_2._rectItem.anchoredPosition.y)

			LeanTween.value(go(slot0_2._rectItem), slot0_2._rectItem.anchoredPosition.x, slot0_2:getIndexPosition(slot1).x, 0.1):setOnUpdate(System.Action_float(function (slot0)
				slot4_2.x = slot0
				slot0_2._rectItem.anchoredPosition = slot4_2
			end)):setOnComplete(System.Action(function ()
			end))
		end,
		getIndexPosition = function (slot0, slot1)
			return Vector2(-(slot1 - 1) * slot2_0, 0)
		end,
		setPostionByIndex = function (slot0, slot1)
			slot0._rectItem.anchoredPosition = slot0:getIndexPosition(slot1)
		end,
		getIndex = function (slot0)
			return slot0._index
		end,
		isDraging = function (slot0)
			return slot0._draging
		end,
		getDragScreenPos = function (slot0)
			return slot0._dragScreenPos
		end,
		clearTween = function (slot0)
			if LeanTween.isTweening(go(slot0._rectItem)) then
				LeanTween.cancel(go(slot0._rectItem))
			end
		end,
		setVisible = function (slot0, slot1)
			setActive(slot0._rectItem, slot1)
		end,
		clear = function (slot0)
			slot0._index = nil
			slot0._itemData = nil

			slot0:clearTween()
			slot0:setVisible(false)
		end,
		dispose = function (slot0)
			ClearEventTrigger(slot0._eventTrigger)
		end
	}

	slot3:ctor()

	return slot3
end

slot0.Ctor = function(slot0_1, slot1, slot2, slot3)
	local slot4
	slot1_0 = PipeGameVo
	slot0_1._rectTf = slot1
	slot0_1._dragPos = slot2
	slot0_1._content = findTF(slot0_1._rectTf, "pos")
	slot0_1._event = slot3
	slot0_1.rectItems = {}

	slot4 = function()
		slot0_1:onRectEventCall()
	end

	for slot8 = 1, slot3_0 do
		table.insert(slot0_1.rectItems, slot5_0(PipeGameVo.GetTplItemFromPool(PipeGameConst.tpl_rect_item, slot0_1._content), slot0_1._dragPos, slot4))
	end
end

slot0.start = function(slot0)
	slot0.rectDatas = slot0:getRandomRectDatas()

	slot0:fillRectItem()
end

slot0.step = function(slot0, slot1)
end

slot0.stop = function(slot0)
end

slot0.clear = function(slot0)
	slot0.rectDatas = {}

	for slot4 = 1, #slot0.rectItems do
		slot0.rectItems[slot4]:clear()
	end

	slot0._draging = false
end

slot0.fillRectItem = function(slot0)
	local slot5
	if #slot0.rectDatas >= 0 then
		for slot4 = 1, #slot0.rectItems do
			slot5 = slot0.rectItems[slot4]

			slot5:setIndex(slot4)

			if slot5:getItem() == nil then
				slot5:setItem(PipeGameConst.map_item_data[table.remove(slot0.rectDatas, 1)])
			end
		end
	end
end

slot0.onRectEventCall = function(slot0, slot1, slot2)
end

slot0.stopTopDrag = function(slot0)
	slot0.rectItems[1]:stopDrag()
end

slot0.getTopData = function(slot0)
	return slot0.rectItems[1]:getItem()
end

slot0.removeTopRectData = function(slot0)
	local slot1
	slot1 = table.remove(slot0.rectItems, 1)

	table.insert(slot0.rectItems, slot1)
	slot1:setPostionByIndex(slot3_0 + 1, false)
	slot1:setItem(PipeGameConst.map_item_data[table.remove(slot0.rectDatas, 1)])

	for slot6 = 1, #slot0.rectItems do
		slot0.rectItems[slot6]:setIndex(slot6, true)
	end
end

slot0.getRandomRectDatas = function(slot0)
	local slot1, slot3, slot4, slot8, slot10, slot11
	slot1 = {}
	slot3 = nil
	slot4 = PipeGameConst.map_rect_data[slot1_0.GetRoundData().id].list
	slot8 = #slot4

	for slot8, slot9 in ipairs(PipeGameConst.map_rect_list[slot4[math.random(1, slot8)]]) do
		slot10 = slot9[1]
		slot11 = slot9[2]

		for slot15 = 1, slot11 do
			table.insert(slot1, slot10)
		end
	end

	return slot0:shuffleArray(slot1)
end

slot0.shuffleArray = function(slot0, slot1)
	local slot7
	for slot5 = #slot1, 2, -1 do
		slot6 = math.random(slot5)
		slot7 = slot1[slot6]
		slot1[slot6] = slot1[slot5]
		slot1[slot5] = slot7
	end

	return slot1
end

slot0.dispose = function(slot0)
	for slot4 = 1, #slot0.rectItems do
		slot0.rectItems[slot4]:dispose()
	end
end

return slot0
