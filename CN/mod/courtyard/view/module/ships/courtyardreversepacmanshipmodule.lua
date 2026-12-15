local slot0_0
slot0_0 = class("CourtYardReversePacmanShipModule", import(".CourtYardShipModule"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.chatBubble = slot0._tf:Find("reversePacmanAttachments/chat")
	slot0.chatBubbleTxt = slot0._tf:Find("reversePacmanAttachments/chat/Text"):GetComponent(typeof(Text))

	setActive(slot0.chatBubble, false)
end

slot0_0.AddListeners = function(slot0)
	slot0_0.super.AddListeners(slot0)
	slot0:AddListener(CourtYardEvent.REVERSE_PACMAN_CHAT_BUBBLE, slot0.OnShowText)
end

slot0_0.RemoveListeners = function(slot0)
	slot0_0.super.RemoveListeners(slot0)
	slot0:RemoveListener(CourtYardEvent.REVERSE_PACMAN_CHAT_BUBBLE, slot0.OnShowText)
end

slot0_0.OnShowText = function(slot0, slot1)
	local slot2
	slot2 = pg.activity_chasing_character[slot0.data.roleID]

	if slot2.random_talk[1] == nil then
		return
	end

	setActive(slot0.chatBubble, true)
	setText(slot0.chatBubbleTxt, ShipWordHelper.GetShipWord(slot2.random_talk[1], slot2.random_talk[2][math.random(1, #slot2.random_talk[2])], {}))
	slot0:DisappearTimer()
end

slot0_0.DisappearTimer = function(slot0_1)
	slot0_1.disappearTimer = Timer.New(function ()
		setActive(slot0_1.chatBubble, false)
		slot0_1:RemoveDisappearTimer()
	end, CourtYardConst.REVERSE_PACMAN_CHAT_SHOW_TIME, 1)

	slot0_1.disappearTimer:Start()
end

slot0_0.RemoveDisappearTimer = function(slot0)
	if slot0.disappearTimer then
		slot0.disappearTimer:Stop()

		slot0.disappearTimer = nil
	end
end

slot0_0.OnDispose = function(slot0)
	slot0:RemoveDisappearTimer()
	slot0_0.super.OnDispose(slot0)
end

return slot0_0
