local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConfig
slot0.Battle.CardPuzzleCombatCard = class("CardPuzzleCombatCard", CardPuzzleCardView)
slot2_0 = slot0.Battle.CardPuzzleCombatCard
slot2_0.__name = "CardPuzzleCombatCard"
slot2_0.CARD_SCALE = Vector3(0.57, 0.57, 0)
slot2_0.DRAG_SCALE = Vector3(0.65, 0.65, 0)
slot2_0.DRAW_SCALE = Vector3(0.2, 0.2, 0)
slot2_0.SHUFFLE_SCALE = Vector3(0.1, 0.1, 0)
slot2_0.RECYLE_POS = Vector3(10000, 10000, 0)
slot2_0.STATE_LOCK = "STATE_LOCK"
slot2_0.STATE_FREE = "STATE_FREE"
slot2_0.STATE_DRAG = "STATE_DRAG"
slot2_0.STATE_LONG_PRESS = "STATE_LONG_PRESS"
slot2_0.BASE_LERP = 0.2

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)

	slot0._go = slot1.gameObject
	slot1.localScale = slot2_0.CARD_SCALE
	slot0._moveLerp = 0.2
	slot0._pos = Vector3.zero
end

slot2_0.GetRarityBG = function(slot0, slot1)
	return "battle_card_bg_" .. slot1
end

slot2_0.GetCardCost = function(slot0)
	return slot0.data:GetTotalCost()
end

slot2_0.UpdateView = function(slot0)
	slot2_0.super.UpdateView(slot0)

	slot0._coolDown = slot0._tf:Find("cooldown")
	slot0._coolDownProgress = slot0._coolDown:GetComponent(typeof(Image))
	slot0._canvaGroup = slot0._tf:GetComponent(typeof(CanvasGroup))
	slot0._boostHint = slot0._tf:Find("boost_hint")

	slot0:UpdateTotalCost()
	slot0:UpdateBoostHint()
end

slot2_0.Update = function(slot0)
	slot0:updateCoolDown()
	slot0:MoveToRefPos()
end

slot2_0.ShowGray = function(slot0, slot1)
	setGray(slot0._tf, slot1, true)
end

slot2_0.SetCardInfo = function(slot0, slot1)
	slot0._cardInfo = slot1

	slot0:SetData(slot0._cardInfo)
end

slot2_0.GetCardInfo = function(slot0)
	return slot0._cardInfo
end

slot2_0.DrawAnima = function(slot0, slot1)
	slot0:drawAlphaAndScale()

	slot0._tf.localPosition = slot1
end

slot2_0.GetUIPos = function(slot0)
	return slot0._tf.anchoredPosition
end

slot2_0.SetSibling = function(slot0, slot1)
	slot0._tf:SetSiblingIndex(slot1)
end

slot2_0.SetReferencePos = function(slot0, slot1)
	slot0._refPos = slot1
end

slot2_0.SetMoveLerp = function(slot0, slot1)
	slot0._moveLerp = slot1 or slot2_0.BASE_LERP
end

slot2_0.MoveToRefPos = function(slot0)
	if slot0._tf.localPosition:Equals(slot0._refPos) then
		if slot0._moveToPointCallback then
			slot0:_moveToPointCallback()

			slot0._moveToPointCallback = nil
		end

		return
	end

	if slot0._moveLerp == 1 then
		slot0._pos:Copy(slot0._refPos)
	else
		slot0._pos:Copy(Vector2.Lerp(slot0._tf.localPosition, slot0._refPos, slot0._moveLerp))
	end

	slot0._tf.localPosition = slot0._pos
end

slot2_0.SetToObjPoolRecylePos = function(slot0)
	slot0._tf.localPosition = slot2_0.RECYLE_POS
end

slot2_0.MoveToDeck = function(slot0, slot1, slot2)
	slot0:shuffleBackAlphaAndScale()
	slot0:SetMoveLerp(0.8)

	slot0._refPos = slot2
	slot0._moveToPointCallback = slot1
end

slot2_0.GetState = function(slot0)
	return slot0._state
end

slot2_0.ChangeState = function(slot0, slot1)
	slot0._state = slot1
end

slot2_0.ConfigOP = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	slot0_1._dragDelegate = GetOrAddComponent(slot0_1._go, "EventTriggerListener")

	slot0_1._dragDelegate:AddPointUpFunc(function (slot0, slot1)
		slot6_1()
	end)
	slot0_1._dragDelegate:AddBeginDragFunc(function (slot0, slot1)
		slot0_1:dragAlphaAndScale()
		slot2_1(slot0_1._cardInfo)
	end)
	slot0_1._dragDelegate:AddDragFunc(function (slot0, slot1)
		slot3_1(slot1.position)
	end)
	slot0_1._dragDelegate:AddDragEndFunc(function (slot0, slot1)
		slot0_1:resetAll()
		slot4_1()
	end)

	slot0_1._longPressDelegate = GetOrAddComponent(slot0_1._go, "UILongPressTrigger")
	slot0_1._longPressDelegate.longPressThreshold = 0.5

	slot0_1._longPressDelegate.onLongPressed:AddListener(function ()
		slot5_1()
	end)
end

slot2_0.updateCoolDown = function(slot0)
	if slot0._cardInfo:GetCastRemainRate() > 0 then
		setActive(slot0._coolDown, true)

		slot0._coolDownProgress.fillAmount = slot0._cardInfo:GetCastRemainRate()
	else
		setActive(slot0._coolDown, false)
	end
end

slot2_0.change2ScrPos = function(slot0, slot1)
	return LuaHelper.ScreenToLocal(slot0, slot1, pg.UIMgr.GetInstance().overlayCameraComp)
end

slot2_0.UpdateDragPosition = function(slot0, slot1)
	slot0:SetReferencePos(slot0.change2ScrPos(slot0._tf.parent, slot1))
end

slot2_0.BlockRayCast = function(slot0, slot1)
	slot0._canvaGroup.blocksRaycasts = slot1
end

slot2_0.UpdateTotalCost = function(slot0)
	if slot0._cardInfo then
		setText(slot0.costTF, slot0.data:GetTotalCost())
	end
end

slot2_0.UpdateBoostHint = function(slot0)
	if slot0._cardInfo then
		setActive(slot0._boostHint, slot0._cardInfo:IsBoost())
	end
end

slot2_0.dragAlphaAndScale = function(slot0)
	LeanTween.cancel(slot0._go)
	LeanTween.scale(slot0._go, slot2_0.DRAG_SCALE, 0.1)
	LeanTween.alphaCanvas(slot0._canvaGroup, 0.7, 0.1)
end

slot2_0.drawAlphaAndScale = function(slot0)
	LeanTween.cancel(slot0._go)

	slot0._tf.localScale = slot2_0.DRAW_SCALE
	slot0._canvaGroup.alpha = 0.2

	LeanTween.scale(slot0._go, slot2_0.CARD_SCALE, 0.2)
	LeanTween.alphaCanvas(slot0._canvaGroup, 1, 0.2)
end

slot2_0.shuffleBackAlphaAndScale = function(slot0)
	slot0:resetAll()
	LeanTween.scale(slot0._go, slot2_0.SHUFFLE_SCALE, 0.2)
	LeanTween.alphaCanvas(slot0._canvaGroup, 0, 0.2)
end

slot2_0.resetAll = function(slot0)
	LeanTween.cancel(slot0._go)

	slot0._tf.localScale = slot2_0.CARD_SCALE
	slot0._canvaGroup.alpha = 1
end
