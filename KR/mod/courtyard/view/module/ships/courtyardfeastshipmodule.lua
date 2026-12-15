local slot0_0, slot1_0
slot0_0 = class("CourtYardFeastShipModule", import(".CourtYardShipModule"))

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot1 = slot0._tf
	slot0.feastAttachments = slot1:Find("feastAttachments")
	slot0.bubbles = {
		slot0._tf:Find("feastAttachments/greet"),
		slot0._tf:Find("feastAttachments/drink"),
		slot0._tf:Find("feastAttachments/eat"),
		slot0._tf:Find("feastAttachments/dance"),
		slot0._tf:Find("feastAttachments/sleep")
	}
	slot0.expressList = {
		slot0._tf:Find("feastAttachments/express/1"),
		slot0._tf:Find("feastAttachments/express/2"),
		slot0._tf:Find("feastAttachments/express/3"),
		slot0._tf:Find("feastAttachments/express/4")
	}
	slot0.chatBubble = slot0._tf:Find("feastAttachments/chat")
	slot0.chatBubbleTxt = slot0._tf:Find("feastAttachments/chat/Text"):GetComponent(typeof(Text))
	slot0.specialMark = slot0._tf:Find("feastAttachments/specialmark")

	setActive(slot0.chatBubble, false)
	setParent(slot0.specialMark, slot0._tf)
	slot0.specialMark:SetAsFirstSibling()

	slot0.specialMark.localScale = Vector3(2, 2, 1)

	slot0:InitMark()

	slot0.timers = {}
end

slot0_0.InitMark = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1.data

	setActive(slot0_1.specialMark, slot3:IsSpecial())
	slot0_1:OnFeastBubbleChange(slot0_1.data.bubble)

	slot1 = slot0_1.bubbles[1]
	slot1:GetComponent(typeof(Image)).raycastTarget = true

	onButton(slot0_1, slot0_1.bubbles[1], function ()
		triggerButton(slot0_1.clickTF)
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0_0.super.AddListeners(slot0)
	slot0:AddListener(CourtYardEvent.FEAST_SHIP_BUBBLE_CHANGE, slot0.OnFeastBubbleChange)
	slot0:AddListener(CourtYardEvent.FEAST_SHIP_CHAT_CHANGE, slot0.OnFeastChatChange)
	slot0:AddListener(CourtYardEvent.FEAST_SHIP_BUBBLE_INTERACTION, slot0.OnFeastShipBubbleInterAction)
	slot0:AddListener(CourtYardEvent.FEAST_SHIP_SHOW_EXPRESS, slot0.OnFeastShipShowExpress)
end

slot0_0.RemoveListeners = function(slot0)
	slot0_0.super.RemoveListeners(slot0)
	slot0:RemoveListener(CourtYardEvent.FEAST_SHIP_BUBBLE_CHANGE, slot0.OnFeastBubbleChange)
	slot0:RemoveListener(CourtYardEvent.FEAST_SHIP_CHAT_CHANGE, slot0.OnFeastChatChange)
	slot0:RemoveListener(CourtYardEvent.FEAST_SHIP_BUBBLE_INTERACTION, slot0.OnFeastShipBubbleInterAction)
	slot0:RemoveListener(CourtYardEvent.FEAST_SHIP_SHOW_EXPRESS, slot0.OnFeastShipShowExpress)
end

slot0_0.OnFeastShipShowExpress = function(slot0, slot1)
	local slot2
	slot2 = slot0.expressList[slot1]

	if slot2 then
		slot0:ClearChatAnimation()
		slot0:PlayExpressAnim(slot2)
	end
end

slot0_0.PlayExpressAnim = function(slot0_1, slot1_1, slot2, slot3)
	local slot4
	slot4 = LeanTween.scale(go(slot1_1), defaultValue(slot2, Vector3(1, 1, 1)), 0.5)
	slot4 = slot4:setEase(LeanTweenType.easeOutBack)
	slot4 = slot4:setDelay(defaultValue(slot3, 0))

	slot4:setOnComplete(System.Action(function ()
		slot0_1:PlayExpressAnim(slot1_1, Vector3(0, 0, 0), 2)
	end))
end

slot0_0.ClearChatAnimation = function(slot0)
	local slot1, slot2
	slot0_0.super.ClearChatAnimation(slot0)

	slot1 = ipairs
	slot2 = slot0.expressList or {}

	for slot4, slot5 in slot1(slot2) do
		if LeanTween.isTweening(slot5.gameObject) then
			LeanTween.cancel(slot5.gameObject)
		end

		slot5.localScale = Vector3.zero
	end
end

slot0_0.OnFeastBubbleChange = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.bubbles) do
		setActive(slot6, slot5 == slot1)
	end
end

slot0_0.OnFeastChatChange = function(slot0, slot1)
	slot2 = slot1 ~= ""

	setActive(slot0.chatBubble, slot2)

	slot0.chatBubbleTxt.text = slot1

	slot0:RemoveDisappearTimer()

	if slot2 then
		slot0:DisappearTimer()
	end
end

slot1_0 = {
	"AiXin",
	"XinXin",
	"XinXin",
	"YinFu",
	"Zzz"
}

slot0_0.OnFeastShipBubbleInterAction = function(slot0_1, slot1)
	local slot2, slot5, slot6_1, slot7_1
	slot2 = slot0_1:GetView().poolMgr
	slot5 = slot2["Get" .. (slot1_0[slot1] or slot1_0[1]) .. "Pool"](slot2):Dequeue()

	slot5.transform:SetParent(slot0_1._tf, false)

	tf(slot5).localPosition = Vector3(0, 100, -100)
	tf(slot5).localScale = Vector3(3, 3, 3)
	slot6_1 = #slot0_1.timers + 1
	slot7_1 = nil
	slot0_1.cg.blocksRaycasts = false
	slot7_1 = Timer.New(function ()
		slot7_1:Stop()
		table.remove(slot0_1.timers, slot6_1)
		slot0_1:Emit("ShipBubbleInterActionFinish", slot0_1.data.id)

		slot0_1.cg.blocksRaycasts = true
	end, 0.01, 1)

	slot7_1:Start()
	table.insert(slot0_1.timers, slot7_1)
end

slot0_0.DisappearTimer = function(slot0_1)
	slot0_1.disappearTimer = Timer.New(function ()
		setActive(slot0_1.chatBubble, false)
	end, CourtYardConst.FEAST_CHAT_TIME, 1)

	slot0_1.disappearTimer:Start()
end

slot0_0.RemoveDisappearTimer = function(slot0)
	if slot0.disappearTimer then
		slot0.disappearTimer:Stop()

		slot0.disappearTimer = nil
	end
end

slot0_0.OnStateChange = function(slot0, slot1, slot2)
	local slot3
	slot0_0.super.OnStateChange(slot0, slot1, slot2)

	slot3 = false

	if slot0.data:IsSpecial() and (slot1 == CourtYardShip.STATE_IDLE or slot1 == CourtYardShip.STATE_MOVE or slot1 == CourtYardShip.STATE_MOVING_ZERO or slot1 == CourtYardShip.STATE_MOVING_HALF or slot1 == CourtYardShip.STATE_MOVING_ONE or slot1 == CourtYardShip.STATE_TOUCH or slot1 == CourtYardShip.STATE_GETAWARD) then
		slot3 = true
	end

	setActive(slot0.specialMark, slot3)

	slot0.feastAttachments.localPosition = slot1 == CourtYardShip.STATE_INTERACT and Vector3(0, -85, 0) or Vector3.zero
end

slot0_0.OnDestroy = function(slot0)
	local slot1, slot2
	slot0.cg.blocksRaycasts = true
	slot1 = ipairs
	slot2 = slot0.timers or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Stop()
	end

	slot0.timers = nil

	slot0:RemoveDisappearTimer()

	if slot0.feastAttachments then
		setParent(slot0.specialMark, slot0.feastAttachments)

		slot0.specialMark.localScale = Vector3.one

		Object.Destroy(slot0.feastAttachments.gameObject)

		slot0.feastAttachments = nil
	end

	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
