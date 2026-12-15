local slot1, slot0_0, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleCardPuzzleConfig
slot3_0 = slot0_0.Battle.BattleCardPuzzleEvent
slot0_0.Battle.CardPuzzleHandBoard = class("CardPuzzleHandBoard")
slot4_0 = slot0_0.Battle.CardPuzzleHandBoard
slot4_0.__name = "CardPuzzleHandBoard"
slot4_0.BASE_GAP = 166
slot4_0.BASE_SIBLING = 4

slot4_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1
	slot0._areaGO = slot2

	slot0:init()
end

slot4_0.SetCardPuzzleComponent = function(slot0, slot1)
	slot0._cardPuzzleInfo = slot1
	slot0._hand = slot0._cardPuzzleInfo:GetHand()

	slot0._hand:RegisterEventListener(slot0, slot3_0.UPDATE_CARDS, slot0.onUpdateCards)
	slot0._cardPuzzleInfo:RegisterEventListener(slot0, slot3_0.UPDATE_FLEET_ATTR, slot0.onUpdateFleetAttr)
	slot0:onUpdateCards()
end

slot4_0.Update = function(slot0)
	for slot4, slot5 in ipairs(slot0._activeCardList) do
		slot5:Update()
	end

	for slot4, slot5 in ipairs(slot0._freeCardList) do
		slot5:Update()
	end
end

slot4_0.onUpdateCards = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot9
	slot2 = slot0._hand:GetCardList()
	slot3 = #slot0._activeCardList

	while slot3 > 0 do
		slot4 = slot0._activeCardList[slot3]
		slot5 = slot4:GetCardInfo()

		if not table.contains(slot2, slot5) then
			if slot5:GetCurrentPile() == slot0._cardPuzzleInfo.CARD_PILE_INDEX_DECK then
				slot0:delayRecyleCard(slot4)
			else
				slot0:recyleCard(slot4)
			end
		end

		slot3 = slot3 - 1
	end

	for slot7, slot8 in ipairs(slot2) do
		slot9 = nil

		for slot13, slot14 in ipairs(slot0._activeCardList) do
			if slot14:GetCardInfo() == slot8 then
				slot9 = slot14

				break
			end
		end

		if not slot9 then
			slot9 = slot0:getCard()

			slot9:SetCardInfo(slot8)
			slot9:UpdateView()
			slot9:DrawAnima(slot8:GetFromPile() == slot0._cardPuzzleInfo.CARD_PILE_INDEX_DECK and slot0._drawPos or slot0._generatePos)
			slot9:SetMoveLerp(0.1)
			slot9:ChangeState(slot9.STATE_FREE)
			table.insert(slot0._activeCardList, slot9)
		end
	end

	slot0:updateCardReferenceInHand()
end

slot4_0.getCard = function(slot0_1)
	local slot1_1, slot3_1
	slot1_1 = nil

	if #slot0_1._idleCardList > 0 then
		slot1_1 = table.remove(slot0_1._idleCardList, 1)
	else
		slot3_1 = slot0_1._resManager:InstCardPuzzleCard().transform

		slot3_1:SetParent(slot0_1._cardContainer)

		slot3_1.localScale = Vector3(0.57, 0.57, 0)
		slot3_1.localPosition = Vector3.zero
		slot1_1 = slot0_0.Battle.CardPuzzleCombatCard.New(slot3_1)
	end

	slot3_1 = function()
		slot1_1:ChangeState(slot1_1.STATE_FREE)
		slot0_1._cardPuzzleInfo:LongPressCard(slot1_1, false)
	end

	slot1_1:ConfigOP(function ()
	end, function ()
		if slot1_1:GetState() == slot1_1.STATE_LONG_PRESS then
			slot3_1()
		end

		if slot1_1:GetState() ~= slot1_1.STATE_LOCK then
			slot0_1:LockCardInHand()
			slot0_1:UnlockCardInHand(slot1_1)
			slot0_1:setDragingCard(slot1_1)

			slot0_1._holdingCard = slot1_1

			slot0_1:activeHighlight(true)
			slot0_1._cardPuzzleInfo:BlockComponentByCard(true)
			slot0_1:SetAllCardBlockRayCast(false)
			slot1_1:SetSibling(#slot0_1._activeCardList + slot4_0.BASE_SIBLING)
			slot1_1:SetMoveLerp(0.5)
			slot1_1:ChangeState(slot1_1.STATE_DRAG)
		end
	end, function (slot0)
		slot1_1:UpdateDragPosition(slot0)
	end, function ()
		local slot0
		slot0 = true

		slot0_1:setDragingCard()

		if not ((not slot0_1._cardEnterDeck or slot0_1:TryPlayReturnCard(slot1_1)) and (slot0_1._cardEnterHand ~= true or false) and slot0_1:TryPlayCard(slot1_1)) then
			slot1_1:SetMoveLerp()
			slot0_1:updateCardReferenceInHand()
		end

		slot0_1._cardEnterHand = nil
		slot0_1._cardEnterDeck = nil

		slot0_1:UnlockCardInHand()
		slot0_1:activeHighlight(false)
		slot0_1:SetAllCardBlockRayCast(true)
		onDelayTick(function ()
			slot0_1._cardPuzzleInfo:BlockComponentByCard(false)
		end, 0.06)
	end, function ()
		slot1_1:ChangeState(slot1_1.STATE_LONG_PRESS)
		slot0_1._cardPuzzleInfo:LongPressCard(slot1_1, true)
	end, slot3_1)

	return slot1_1
end

slot4_0.recyleCard = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._activeCardList) do
		if slot6 == slot1 then
			slot1:SetToObjPoolRecylePos()
			table.remove(slot0._activeCardList, slot5)

			break
		end
	end

	table.insert(slot0._idleCardList, slot1)
end

slot4_0.delayRecyleCard = function(slot0_1, slot1_1)
	slot1_1:ChangeState(slot1_1.STATE_LOCK)

	for slot5, slot6 in ipairs(slot0_1._activeCardList) do
		if slot6 == slot1_1 then
			table.remove(slot0_1._activeCardList, slot5)

			break
		end
	end

	table.insert(slot0_1._freeCardList, slot1_1)
	slot1_1:MoveToDeck(function ()
		for slot3, slot4 in ipairs(slot0_1._freeCardList) do
			if slot4 == slot1_1 then
				slot1_1:SetToObjPoolRecylePos()
				table.remove(slot0_1._freeCardList, slot3)

				break
			end
		end

		table.insert(slot0_1._idleCardList, slot1_1)
	end, slot0_1._drawPos)
end

slot4_0.onUpdateFleetAttr = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._activeCardList) do
		slot6:UpdateTotalCost()
		slot6:UpdateBoostHint()

		slot7 = slot6:GetCardInfo()
	end
end

slot4_0.init = function(slot0)
	slot0_0.EventListener.AttachEventListener(slot0)

	slot0._cardContainer = slot0._go.transform
	slot0._resManager = slot0_0.Battle.BattleResourceManager.GetInstance()
	slot0._activeCardList = {}
	slot0._idleCardList = {}
	slot0._freeCardList = {}
	slot0._startPos = slot0._cardContainer:Find("handStart").localPosition
	slot0._generatePos = slot0._cardContainer:Find("generateStart").localPosition
	slot0._drawPos = slot0._cardContainer:Find("drawStart").localPosition
	slot0._cancelArea = slot0._cardContainer:Find("cancel_area")
	slot0._returnArea = slot0._cardContainer:Find("return_area")
	slot0._handDelegate = GetOrAddComponent(slot0._cancelArea, "EventTriggerListener")
	slot0._deckDelegate = GetOrAddComponent(slot0._returnArea, "EventTriggerListener")
	slot0._area = slot0._areaGO.transform
	slot0._cancelHint = slot0._area:Find("hand_hint")
	slot0._returnHint = slot0._area:Find("deck_hint")
	slot0._readyHint = slot0._area:Find("cast_hint")
end

slot4_0.updateCardReferenceInHand = function(slot0)
	for slot4, slot5 in ipairs(slot0._activeCardList) do
		slot5:SetReferencePos(Vector3.New(slot0._startPos.x + (slot4 - 1) * slot0:getcardGap(), slot0._startPos.y, 0))
		slot5:SetSibling(slot4 + slot4_0.BASE_SIBLING)
	end
end

slot4_0.getcardGap = function(slot0)
	local slot1
	slot1 = #slot0._activeCardList

	if #slot0._activeCardList <= slot2_0.BASE_MAX_HAND then
		return slot4_0.BASE_GAP
	else
		return 830 / (slot1 - 1)
	end
end

slot4_0.setDragingCard = function(slot0, slot1)
	slot0._cardPuzzleInfo:SetDragingCard(slot1)
	slot0._cardPuzzleInfo:SendUpdateAim()
end

slot4_0.sort = function(slot0)
end

slot4_0.activeHighlight = function(slot0_1, slot1)
	if slot1 then
		slot0_1._handDelegate:AddPointEnterFunc(function ()
			slot0_1._cardEnterHand = true

			setActive(slot0_1._cancelHint, true)
			setActive(slot0_1._returnHint, false)
			setActive(slot0_1._readyHint, false)
		end)
		slot0_1._handDelegate:AddPointExitFunc(function ()
			slot0_1._cardEnterHand = false

			setActive(slot0_1._cancelHint, false)
			setActive(slot0_1._readyHint, true)
		end)
		slot0_1._deckDelegate:AddPointEnterFunc(function ()
			local slot1
			slot0_1._cardEnterDeck = true

			setActive(slot0_1._readyHint, false)

			slot1 = slot0_1._holdingCard:GetCardInfo():GetReturnCost() ~= nil

			setActive(slot0_1._cancelHint, not slot1)
			setActive(slot0_1._returnHint, slot1)
		end)
		slot0_1._deckDelegate:AddPointExitFunc(function ()
			slot0_1._cardEnterDeck = false

			setActive(slot0_1._cancelHint, false)
			setActive(slot0_1._readyHint, true)
		end)
	else
		setActive(slot0_1._cancelHint, false)
		setActive(slot0_1._returnHint, false)
		setActive(slot0_1._readyHint, false)
		slot0_1._handDelegate:RemovePointEnterFunc()
		slot0_1._handDelegate:RemovePointExitFunc()
		slot0_1._deckDelegate:RemovePointEnterFunc()
		slot0_1._deckDelegate:RemovePointExitFunc()
	end

	setActive(slot0_1._cancelArea, slot1)
	setActive(slot0_1._returnArea, slot1)
end

slot4_0.LockCardInHand = function(slot0)
	for slot4, slot5 in ipairs(slot0._activeCardList) do
		slot5:ChangeState(slot5.STATE_LOCK)
	end
end

slot4_0.SetAllCardBlockRayCast = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._activeCardList) do
		slot6:BlockRayCast(slot1)
	end
end

slot4_0.UnlockCardInHand = function(slot0, slot1)
	if slot1 then
		slot1:ChangeState(slot0_0.Battle.CardPuzzleCombatCard.STATE_FREE)
	else
		for slot5, slot6 in ipairs(slot0._activeCardList) do
			slot6:ChangeState(slot0_0.Battle.CardPuzzleCombatCard.STATE_FREE)
		end
	end
end

slot4_0.TryPlayCard = function(slot0, slot1)
	return slot0._cardPuzzleInfo:PlayCard(slot1:GetCardInfo())
end

slot4_0.TryPlayReturnCard = function(slot0, slot1)
	return slot0._cardPuzzleInfo:ReturnCard(slot1:GetCardInfo())
end

slot4_0.Dispose = function(slot0)
end
