local slot0, slot1_0
slot0 = class("ShipDetailCard")
slot1_0 = 0.5

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.go = slot1
	slot0.tr = slot1.transform
	slot0.tagFlags = slot2 or {}
	slot0.toggle = GetOrAddComponent(slot0.tr, typeof(Toggle))
	slot0.content = findTF(slot0.tr, "content").gameObject
	slot0.quit = findTF(slot0.tr, "quit_button").gameObject
	slot0.detail = findTF(slot0.tr, "content/dockyard/detail").gameObject
	slot0.detailLayoutTr = findTF(slot0.detail, "layout")
	slot0.imageQuit = slot0.quit:GetComponent("Image")
	slot0.imageFrame = findTF(slot0.tr, "content/front/frame"):GetComponent("Image")
	slot0.labelName = findTF(slot0.tr, "content/info/name_mask/name")
	slot0.npc = findTF(slot0.tr, "content/dockyard/npc")

	setActive(slot0.npc, false)

	slot0.lock = findTF(slot0.tr, "content/dockyard/container/lock")
	slot0.maskStatusOb = findTF(slot0.tr, "content/front/status_mask")
	slot0.iconStatus = findTF(slot0.tr, "content/dockyard/status")
	slot0.iconStatusTxt = findTF(slot0.tr, "content/dockyard/status/Text"):GetComponent("Text")
	slot0.selectedGo = findTF(slot0.tr, "content/front/selected").gameObject
	slot0.energyTF = findTF(slot0.tr, "content/dockyard/container/energy")
	slot0.proposeTF = findTF(slot0.tr, "content/dockyard/propose")

	slot0.selectedGo:SetActive(false)

	slot0.hpBar = findTF(slot0.tr, "content/dockyard/blood")
end

slot0.update = function(slot0, slot1)
	if slot0.shipVO ~= slot1 then
		slot0.shipVO = slot1

		slot0:flush()
	end
end

slot0.updateSelected = function(slot0, slot1)
	slot0.selected = slot1

	slot0.selectedGo:SetActive(slot0.selected)

	if slot0.selected then
		if not slot0.selectedTw then
			slot0.selectedTw = LeanTween.alpha(slot0.selectedGo.transform, 1, slot1_0):setFrom(0):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()
		end
	elseif slot0.selectedTw then
		LeanTween.cancel(slot0.selectedTw.uniqueId)

		slot0.selectedTw = nil
	end
end

slot0.flush = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot7, slot8
	slot1 = slot0_1.shipVO
	slot2 = tobool(slot1)

	if slot2 then
		local slot6_1
		if not slot1:getConfigTable() then
			return
		end

		flushShipCard(slot0_1.tr, slot1)

		slot4 = slot1:isActivityNpc()

		UpdateNpcTag(slot0_1.npc, slot1)

		if slot0_1.lock then
			slot0_1.lock.gameObject:SetActive(slot1:GetLockState() == Ship.LOCK_STATE_LOCK)
		end

		slot5 = slot1.energy <= Ship.ENERGY_MID

		if slot5 then
			slot6_1 = GetSpriteFromAtlas("energy", slot1:getEnergyPrint())

			if not slot6_1 then
				warning("找不到疲劳")
			end

			setImageSprite(slot0_1.energyTF, slot6_1)
		end

		setActive(slot0_1.energyTF, slot5)
		setScrollText(slot0_1.labelName, slot1:getName())

		slot6_1 = ShipStatus.ShipStatusToTag(slot1, slot0_1.tagFlags)

		if slot6_1 then
			slot0_1.iconStatusTxt.text = slot6_1[3]

			GetSpriteFromAtlasAsync(slot6_1[1], slot6_1[2], function (slot0)
				setImageSprite(slot0_1.iconStatus, slot0, true)
				setActive(slot0_1.iconStatus, true)

				if slot6_1[1] == "shipstatus" then
					slot0_1.iconStatus.sizeDelta = Vector2(195, 36)
					slot0_1.iconStatusTxt.fontSize = 30
				end
			end)
		else
			setActive(slot0_1.iconStatus, false)
		end

		slot7, slot8 = slot1:getIntimacyIcon()

		setActive(slot0_1.proposeTF, tobool(slot8 and not slot4))
	end

	slot0_1.content:SetActive(slot2)
end

slot0.clear = function(slot0)
	if slot0.selectedTw then
		LeanTween.cancel(slot0.selectedTw.uniqueId)

		slot0.selectedTw = nil
	end
end

return slot0
