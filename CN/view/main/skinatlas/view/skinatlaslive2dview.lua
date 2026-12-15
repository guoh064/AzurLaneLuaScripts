local slot0, slot1_0
slot0 = class("SkinAtlasLive2dView")
slot1_0 = nil

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	pg.DelegateInfo.New(slot0)

	slot0.ship = slot1
	slot0.paintingTr = slot2.parent
	slot0.live2dContainer = slot2
	slot0.canClick = false
	slot0.inited = false
	slot1_0 = pg.AssistantInfo

	slot0:Init(slot3)
end

slot0.Init = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.ship

	setActive(slot0_1.live2dContainer, true)

	slot0_1.live2dChar = Live2DPainting.New(Live2DPainting.GenerateData({
		ship = slot2,
		position = Vector3(0, 0, -100),
		parent = slot0_1.live2dContainer,
		offset = slot2:GetSkinConfig().shop_offset
	}), function (slot0)
		slot0_1.inited = true

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.OpenClick = function(slot0_1)
	onButton(slot0_1, slot0_1.paintingTr, function ()
		if not slot0_1.inited then
			return
		end

		slot0_1:OnClick()
	end)
end

slot0.CloseClick = function(slot0)
	removeOnButton(slot0.paintingTr)
end

slot0.OnClick = function(slot0)
	local slot1, slot3
	slot1 = nil

	if slot0.live2dChar and slot0.live2dChar.state == Live2DPainting.STATE_INITED then
		if not Input.mousePosition then
			return
		end

		slot3 = slot0.live2dChar:GetTouchPart()

		if slot3 > 0 then
			slot4 = slot0:GetTouchEvent(slot3)
			slot1 = slot4[math.ceil(math.random(#slot4))]
		else
			slot4 = slot0:GetTouchEvent()
			slot1 = slot4[math.floor(math.Random(0, #slot4)) + 1]
		end
	end

	if slot1 then
		slot0:TriggerEvent(slot1)
	end
end

slot0.GetTouchEvent = function(slot0, slot1)
	return slot1_0.filterAssistantEvents(slot1_0.getAssistantTouchEvents(slot1), slot0.ship:getSkinId(), 0)
end

slot0.GetEventConfig = function(slot0, slot1)
	return pg.AssistantInfo.GetAssistantEvents(slot1)
end

slot0.TriggerEvent = function(slot0, slot1)
	local slot2, slot3
	if not slot1 then
		return
	end

	slot2 = slot0:GetEventConfig(slot1)

	slot3 = function()
	end

	slot4, slot5, slot6, slot7, slot8, slot9 = ShipWordHelper.GetCvDataForShip(slot0.ship, slot2.dialog)

	if not slot9 then
		slot0.live2dChar:TriggerAction(slot2.action)
		slot3()
	else
		slot0.live2dChar:TriggerAction(slot2.action, nil, nil, slot3)
	end
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0.live2dChar:Dispose()

	slot0.live2dChar = nil

	setActive(slot0.live2dContainer, false)
end

return slot0
