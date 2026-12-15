local slot0_0, slot1_0
slot0_0 = class("CourtYardShipModule", import("..CourtYardPlaceableModule"))
slot1_0 = 1

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot1_0 = CourtYardConst.SHIP_SCALE

	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0._role = slot3
end

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)
	pg.ViewUtils.SetLayer(slot0._tf, Layer.UI)
	slot0._tf:SetParent(slot0.floor)
	slot0._role:SetLocalPosition(Vector3(0, 25, 0))

	slot0.shadow = slot0._tf:Find("shadow")
	slot0.shadow.localPosition = Vector3(0, 25, 0)

	slot0.shadow:SetAsFirstSibling()

	slot0.spineAnimUI = slot0._role:GetSpineAnimUI()
	slot0.clickTF = slot0._tf:Find("click")
	slot0.chatTF = slot0._tf:Find("chat")
	slot0.chatTF.localScale = Vector3.zero
	slot1 = slot0._tf
	slot0.additionTF = slot1:Find("addition")
	slot0.additionTFs = {
		findTF(slot0.additionTF, "money"),
		findTF(slot0.additionTF, "intimacy"),
		findTF(slot0.additionTF, "exp")
	}
	slot0.additionTFPos = Vector3(0, 250, 0)
	slot0.inimacyBubble = slot0._tf:Find("intimacy")
	slot0.moneyBubble = slot0._tf:Find("money")
	slot0.animator = CourtYardShipAnimatorAgent.New(slot0)
	slot0._tf.localScale = Vector3(slot1_0, slot1_0, 1)
	slot0._tf:Find("grids").localScale = Vector3(1 / slot1_0, 1 / slot1_0, 1)

	slot0.animator:SetState(slot0.data:GetState())
	slot0:UpdateBubble(slot0.inimacyBubble, slot0.data.inimacy)
	slot0:UpdateBubble(slot0.moneyBubble, slot0.data.coin)
	slot0:InitAttachment()
	setActive(slot0.shadow, true)
end

slot0_0.AdjustYForInteraction = function(slot0)
	slot0._role:SetLocalPosition(Vector3(0, 0, 0))
end

slot0_0.ResetYForInteraction = function(slot0)
	slot0._role:SetLocalPosition(Vector3(0, 25, 0))
end

slot0_0.GetSpine = function(slot0)
	return slot0._role:GetRoleModel()
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(CourtYardEvent.SHIP_STATE_CHANGE, slot0.OnStateChange)
	slot0:AddListener(CourtYardEvent.SHIP_MOVE, slot0.OnMove)
	slot0:AddListener(CourtYardEvent.SHIP_POSITION_CHANGE, slot0.OnUpdatePosition)
	slot0:AddListener(CourtYardEvent.SHIP_GET_AWARD, slot0.OnAddAward)
	slot0:AddListener(CourtYardEvent.SHIP_INIMACY_CHANGE, slot0.OnInimacyChange)
	slot0:AddListener(CourtYardEvent.SHIP_COIN_CHANGE, slot0.OnCoinChange)
	slot0:AddListener(CourtYardEvent.SHIP_UPDATE_INTERACTION, slot0.OnUpdateInteraction)
	slot0:AddListener(CourtYardEvent.SHIP_WILL_INTERACTION, slot0.WillInterAction)
	slot0:AddListener(CourtYardEvent.SHIP_START_INTERACTION, slot0.StartInterAction)
	slot0:AddListener(CourtYardEvent.SHIP_STOP_INTERACTION, slot0.StopInterAction)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(CourtYardEvent.SHIP_STATE_CHANGE, slot0.OnStateChange)
	slot0:RemoveListener(CourtYardEvent.SHIP_MOVE, slot0.OnMove)
	slot0:RemoveListener(CourtYardEvent.SHIP_POSITION_CHANGE, slot0.OnUpdatePosition)
	slot0:RemoveListener(CourtYardEvent.SHIP_GET_AWARD, slot0.OnAddAward)
	slot0:RemoveListener(CourtYardEvent.SHIP_INIMACY_CHANGE, slot0.OnInimacyChange)
	slot0:RemoveListener(CourtYardEvent.SHIP_COIN_CHANGE, slot0.OnCoinChange)
	slot0:RemoveListener(CourtYardEvent.SHIP_UPDATE_INTERACTION, slot0.OnUpdateInteraction)
	slot0:RemoveListener(CourtYardEvent.SHIP_WILL_INTERACTION, slot0.WillInterAction)
	slot0:RemoveListener(CourtYardEvent.SHIP_START_INTERACTION, slot0.StartInterAction)
	slot0:RemoveListener(CourtYardEvent.SHIP_STOP_INTERACTION, slot0.StopInterAction)
end

slot0_0.InitAttachment = function(slot0_1)
	onButton(slot0_1, slot0_1.clickTF, function ()
		slot0_1:Emit("TouchShip", slot0_1.data.id)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BOAT_CLICK)
	end)
	onButton(slot0_1, slot0_1.inimacyBubble, function ()
		slot0_1:Emit("GetShipInimacy", slot0_1.data.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.moneyBubble, function ()
		slot0_1:Emit("GetShipCoin", slot0_1.data.id)
	end, SFX_PANEL)
end

slot0_0.OnBeginDrag = function(slot0)
	if not slot0:GetView():GetCurrStorey():AllModulesAreCompletion() then
		return
	end

	slot0:Emit("DragShip", slot0.data.id)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BOAT_DRAG)
end

slot0_0.OnDragging = function(slot0, slot1)
	slot0:Emit("DragingShip", slot0.data.id, slot1)
end

slot0_0.OnDragEnd = function(slot0, slot1)
	slot0:Emit("DragShipEnd", slot0.data.id, slot1)
end

slot0_0.OnUpdatePosition = function(slot0, slot1, slot2)
	slot0:UpdatePosition(slot1, slot2)
end

slot0_0.OnStateChange = function(slot0, slot1, slot2)
	if slot1 ~= CourtYardShip.STATE_MOVING_ZERO and slot1 ~= CourtYardShip.STATE_MOVING_HALF and slot1 ~= CourtYardShip.STATE_MOVING_ONE then
		slot0:ClearMove()
	end

	slot0.animator:SetState(slot1)

	if slot1 == CourtYardShip.STATE_TOUCH then
		slot0:ClearChatAnimation()
		slot0:PlayChatAnim()
	end
end

slot0_0.PlayChatAnim = function(slot0_1, slot1, slot2, slot3)
	local slot4
	slot4 = LeanTween.scale(go(slot0_1.chatTF), defaultValue(slot1, Vector3(2, 2, 2)), 0.5):setEase(LeanTweenType.easeOutBack):setDelay(defaultValue(slot2, 0))

	if not defaultValue(slot3, true) then
		return
	end

	slot4:setOnComplete(System.Action(function ()
		slot0_1:PlayChatAnim(Vector3(0, 0, 0), 2, false)
	end))
end

slot0_0.ClearChatAnimation = function(slot0)
	if LeanTween.isTweening(go(slot0.chatTF)) then
		LeanTween.cancel(go(slot0.chatTF))
	end

	slot0.chatTF.localScale = Vector3.zero
end

slot0_0.OnUpdateInteraction = function(slot0, slot1)
	slot0.animator:PlayInteractioAnim(slot1.action)
end

slot0_0.OnAnimtionFinish = function(slot0, slot1)
	slot0:Emit("ShipAnimtionFinish", slot0.data.id, slot1)
end

slot0_0.OnMove = function(slot0, slot1, slot2)
	local slot3, slot5
	slot0:ClearMove()

	slot3 = slot0.data:GetPosition()
	slot4 = CourtYardCalcUtil.Map2Local(slot1)
	slot5 = slot0.data:GetMoveTime()

	slot0._role:SetLocalScale(Vector3((slot1.x < slot3.x and slot1.y == slot3.y or slot1.x == slot3.x and slot3.y < slot1.y) == false and 1 or -1, 1, 1))
	LeanTween.moveLocal(slot0._go, CourtYardCalcUtil.TrPosition2LocalPos(slot0:GetParentTF(), slot0._tf.parent, Vector3(slot4.x, slot4.y, 0) + slot2), slot5)

	for slot12 = 1, slot0.interactionTF.childCount do
		slot13 = slot0.interactionTF:GetChild(slot12 - 1)
		slot13.localScale = Vector3(math.abs(slot13.localScale.x), slot13.localScale.y, slot13.localScale.z)
	end

	slot0.interactionTF.localScale = slot0._role:GetLocalScale()
end

slot0_0.OnAddAward = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot3_1, slot4_1
	if slot2 == 3 and slot1 <= 0 then
		return
	end

	for slot6, slot7 in pairs(slot0_1.additionTFs) do
		setActive(slot7, slot2 == slot6)
	end

	slot3_1 = slot0_1.additionTFs[slot2]

	if slot2 ~= 1 then
		slot1 = ""
	end

	slot6 = slot3_1

	setText(slot3_1.Find(slot6, "Text"), slot1 or "")

	if slot2 == 2 and slot0_1:GetView().poolMgr:GetHeartPool() then
		slot4_1 = slot0_1:GetView().poolMgr:GetHeartPool():Dequeue()

		slot4_1.transform:SetParent(slot0_1._tf, false)

		tf(slot4_1).localPosition = Vector3(0, 200, -100)
		tf(slot4_1).localScale = Vector3(100, 100, 100)
	end

	slot4_1 = 1 / slot1_0

	if CourtYardCalcUtil.GetTransformSign(slot0_1._tf, slot0_1.rect) < 0 then
		slot0_1.additionTF.localScale = Vector3(-slot4_1, slot4_1, slot4_1)
	end

	LeanTween.cancel(slot0_1.additionTF.gameObject)

	slot0_1.additionTF.transform.localPosition = slot0_1.additionTFPos
	slot5 = LeanTween.moveY(rtf(slot0_1.additionTF), slot0_1.additionTFPos.y + 110, 1.2)

	slot5:setOnComplete(System.Action(function ()
		slot0_1.additionTF.localScale = Vector3(slot4_1, slot4_1, slot4_1)

		setActive(slot3_1, false)
	end))
end

slot0_0.UpdateBubble = function(slot0, slot1, slot2)
	setActive(slot1, slot2 ~= 0)

	if LeanTween.isTweening(slot1.gameObject) then
		LeanTween.cancel(slot1.gameObject)
	end

	if slot2 ~= 0 then
		slot1.localScale = Vector3(2, 2, 0)
	end

	if slot2 ~= 0 then
		floatAni(slot1, 20, 1)
	end
end

slot0_0.OnInimacyChange = function(slot0, slot1)
	slot0:UpdateBubble(slot0.inimacyBubble, slot1)
end

slot0_0.OnCoinChange = function(slot0, slot1)
	slot0:UpdateBubble(slot0.moneyBubble, slot1)
end

slot0_0.ClearMove = function(slot0)
	LeanTween.cancel(slot0._go)
end

slot0_0.WillInterAction = function(slot0, slot1)
end

slot0_0.StartInterAction = function(slot0, slot1)
	setActive(slot0.shadow, false)
	setAnchoredPosition(slot0._tf, slot1:GetOffset())

	slot5 = slot1:GetScale()

	slot0._role:SetLocalScale(Vector3(slot1:GetOwner():GetNormalDirection() * slot5.x, slot5.y, slot5.z))
	slot0:AdjustYForInteraction()
end

slot0_0.StopInterAction = function(slot0)
	setActive(slot0.shadow, true)
	slot0:ResetTransform()
	slot0:ResetYForInteraction()
end

slot0_0.ResetTransform = function(slot0)
	slot0._tf.localScale = Vector3(slot1_0, slot1_0, 1)
	slot0._tf.localEulerAngles = Vector3.zero
end

slot0_0.HideAttachment = function(slot0, slot1)
	if slot0._role then
		slot0._role:SetOrbitVisible(not slot1)
	end
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)
	slot0:ClearChatAnimation()
	slot0:ResetTransform()

	if slot0.animator then
		slot0.animator:Dispose()

		slot0.animator = nil
	end

	if slot0.spineAnimUI then
		slot0.spineAnimUI:SetActionCallBack(nil)

		slot0.spineAnimUI = nil
	end

	slot0:ClearMove()

	if slot0._role then
		slot0._role:Dispose()

		slot0._role = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:GetView().poolMgr:GetShipPool():Enqueue(slot0._go)
end

return slot0_0
