local slot1, slot2, slot4, slot8, slot0_0, slot3_0, slot5_0, slot6_0, slot7_0, slot9_0, slot10_0, slot11_0, slot12_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3_0 = slot0_0.Battle.BattleCardPuzzleEvent
slot4 = slot0_0.Battle.BattleFormulas
slot5_0 = slot0_0.Battle.BattleConst
slot6_0 = slot0_0.Battle.BattleConfig
slot7_0 = slot0_0.Battle.BattleCardPuzzleConfig
slot8 = slot0_0.Battle.BattleAttr
slot9_0 = slot0_0.Battle.BattleDataFunction
slot10_0 = slot0_0.Battle.CardPuzzleBoardClicker
slot11_0 = slot0_0.Battle.BattleVariable
slot12_0 = class("BattleFleetCardPuzzleComponent")
slot0_0.Battle.BattleFleetCardPuzzleComponent = slot12_0
slot12_0.__name = "BattleFleetCardPuzzleComponent"
slot12_0.CARD_PILE_INDEX_DISCARD = -1
slot12_0.CARD_PILE_INDEX_HAND = 0
slot12_0.CARD_PILE_INDEX_DECK = 1
slot12_0.CARD_PILE_INDEX_MOVE_DECK = 2

slot12_0.Ctor = function(slot0, slot1)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)
	slot0_0.EventListener.AttachEventListener(slot0)

	slot0._fleetVO = slot1

	slot0:init()
end

slot12_0.CustomConfigID = function(slot0, slot1)
	slot0._customCombatID = slot1

	slot0._energy:CustomConfig(slot0._customCombatID)
	slot0._moveDeck:CustomConfig(slot0._customCombatID)
end

slot12_0.Dispose = function(slot0)
	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
	slot0_0.EventListener.DetachEventListener(slot0)

	slot0._fleetVO = nil
end

slot12_0.GetPuzzleDungeonID = function(slot0)
	return slot0._customCombatID
end

slot12_0.GetTotalCommonHP = function(slot0)
	return slot0._maxCommonHP
end

slot12_0.GetCurrentCommonHP = function(slot0)
	return slot0._currentCommonHP
end

slot12_0.GetEnergy = function(slot0)
	return slot0._energy
end

slot12_0.EnergyUpdate = function(slot0)
	slot0._fleetAttr:SetAttr("BaseEnergy", slot0._energy:GetCurrentEnergy())
end

slot12_0.AppendUnit = function(slot0, slot1)
	local slot2
	slot1:RegisterEventListener(slot0, slot3_0.UPDATE_COMMON_HP, slot0.onUpdateCommonHP)

	slot0._maxCommonHP = slot0._maxCommonHP + slot1:GetAttrByName("maxHP")
	slot0._currentCommonHP = slot0._maxCommonHP
	slot2 = nil

	slot0._cardPuzzleAA:AppendCrewUnit(slot1)

	if slot1:IsMainFleetUnit() then
		slot0._mainUnit = slot1
		slot2 = TeamType.TeamPos.FLAG_SHIP
	else
		slot0._scoutUnit = slot1

		slot0._cardPuzzleAA:SwitchHost(slot1)

		slot2 = TeamType.TeamPos.LEADER
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot3_0.UPDATE_FLEET_SHIP, {
		teamType = slot2
	}))
end

slot12_0.InitCardPuzzleData = function(slot0, slot1)
	slot0._fleetVO:GetUnitBound():SwtichDBRGL()

	for slot6, slot7 in ipairs(slot1.relicList) do
		table.insert(slot0._relicList, slot7)

		for slot12, slot13 in ipairs(slot7:GetEffects()) do
			if slot13.type == CardPuzzleGift.EFFECT_TYPE.BATTLE_BUFF then
				for slot17, slot18 in ipairs(slot13.arg_list) do
					slot0._fleetBuff:AttachCardPuzzleBuff(slot0_0.Battle.BattleFleetBuffUnit.New(slot18))
				end
			end
		end
	end
end

slot12_0.RemoveUnit = function(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot3_0.UPDATE_COMMON_HP)
end

slot12_0.GetMainUnit = function(slot0)
	return slot0._mainUnit
end

slot12_0.GetScoutUnit = function(slot0)
	return slot0._scoutUnit
end

slot12_0.AttachMoveController = function(slot0, slot1)
	slot0._moveController = slot1
end

slot12_0.TakeoverMovecontroller = function(slot0, slot1, slot2)
	slot0._moveController:InputTargetPoint(slot1, slot2)
	slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot3_0.FLEET_MOVE_TO, {
		pos = slot1
	}))
end

slot12_0.ReturnMovecontroller = function(slot0)
	slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot3_0.FLEET_MOVE_TO, {}))
end

slot12_0.PlayCard = function(slot0_1, slot1_1)
	if slot0_1:CheckCardCastable(slot1_1) then
		slot1_1:Precast(function ()
			slot0_1._energy:ConsumeEnergy(slot1_1:GetTotalCost())
			slot0_1._hand:Remove(slot1_1)
			slot0_1._hand:EnterCoolDownByType(slot1_1:GetCardType(), slot1_1:GetCardCD())

			if slot1_1:GetMoveAfterCast() == slot12_0.CARD_PILE_INDEX_DISCARD then
				slot0_1._discard:Add(slot1_1)
			end

			slot0_1:TryDrawCard()
		end)

		return true
	else
		return false
	end
end

slot12_0.ReturnCard = function(slot0_1, slot1_1)
	if slot0_1:CheckCardReturnable(slot1_1) then
		slot1_1:Retrun(function ()
			slot0_1._energy:ConsumeEnergy(slot1_1:GetReturnCost())
			slot0_1._hand:Remove(slot1_1)
			slot0_1:TryDrawCard()
		end)

		return true
	else
		return false
	end
end

slot12_0.PlayMoveCard = function(slot0, slot1)
	slot1:SetInputPoint(slot0._clickToScenePoint)
	slot1:Precast()
	slot0._moveDeck:Remove(slot1)
end

slot12_0.CheckCardCastable = function(slot0, slot1)
	slot3 = slot1:GetCastCondition() ~= false

	if slot1:GetTotalCost() <= slot0._energy:GetCurrentEnergy() and slot3 then
		return true
	end
end

slot12_0.CheckCardReturnable = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetReturnCost()

	if slot2 and slot2 <= slot0._energy:GetCurrentEnergy() then
		return true
	end
end

slot12_0.SetDragingCard = function(slot0, slot1)
	slot0._dragingCard = slot1
end

slot12_0.GetDragingCard = function(slot0)
	return slot0._dragingCard
end

slot12_0.SendUpdateAim = function(slot0)
	slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot3_0.UPDATE_CARD_TARGET_FILTER, {
		targetFilterList = slot0._dragingCard and slot0._dragingCard:GetCardInfo():GetCardEffectTargetFilterList() or {}
	}))
end

slot12_0.Start = function(slot0)
	local slot1, slot3, slot4
	slot0._fleetBuff:Trigger(slot5_0.BuffEffectType.ON_START_GAME)

	for slot4, slot5 in pairs(slot7_0.CustomAttrInitList) do
		slot0._fleetAttr:AddBaseAttr(slot4, slot5)
	end

	if slot0._customCombatID and slot9_0.GetPuzzleDungeonTemplate(slot0._customCombatID) then
		slot1 = slot9_0.GetPuzzleDungeonTemplate(slot0._customCombatID)

		for slot6, slot7 in ipairs(slot1.deck) do
			slot0._deck:Add(slot0:GenerateCard(slot7))
		end

		slot3 = slot1.init_move
		slot4 = 0

		while slot3 > slot4 do
			slot0._moveDeck:Add(slot0:GenerateCard(slot7_0.BASE_MOVE_ID))

			slot4 = slot4 + 1
		end

		if slot1.init_shuffle ~= slot0_0.Battle.BattleFleetCardPuzzleDeck.NOT_INIT_SHUFFLE then
			slot0._deck:Shuffle()
		end
	else
		slot0._deck:Shuffle()
	end

	slot0._energy:Start()
	slot0:TryDrawCard()
	slot0:SetClickEnable(true)
end

slot12_0.Update = function(slot0, slot1)
	slot0._energy:Update(slot1)
	slot0._fleetBuff:Update(slot1)
	slot0._cardPuzzleAA:Update(slot1)
	slot0:updateMoveDeck(slot1)
	slot0._hand:Update(slot1)
end

slot12_0.UpdateClickPos = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot10_0
	slot10_0 = slot4 or slot0_0.Battle.CardPuzzleBoardClicker

	if slot3 == slot10_0.CLICK_STATE_CLICK then
		slot0._uiPoint:Set(slot1, slot2)
		slot0_0.Battle.BattleVariable.UIPosToScenePos(slot0._uiPoint, slot0._clickToScenePoint)
		slot0._fleetVO:GetUnitBound():FixCardPuzzleInput(slot0._clickToScenePoint)
		slot0._clickToScenePointCache:Copy(slot0._clickToScenePoint)
		slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot3_0.ON_BOARD_CLICK, {
			click = slot3
		}))
	elseif slot3 == slot10_0.CLICK_STATE_DRAG then
		slot0._uiPoint:Set(slot1, slot2)
		slot0_0.Battle.BattleVariable.UIPosToScenePos(slot0._uiPoint, slot0._clickToScenePoint)
		slot0._fleetVO:GetUnitBound():FixCardPuzzleInput(slot0._clickToScenePoint)

		if not slot0._clickToScenePointCache:Equals(slot0._clickToScenePoint) then
			slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot3_0.ON_BOARD_CLICK, {
				click = slot3
			}))
		end

		slot0._clickToScenePointCache:Copy(slot0._clickToScenePoint)
	elseif slot3 == slot10_0.CLICK_STATE_RELEASE then
		if slot0._clickEnable then
			slot4 = slot0._moveDeck:TryPlayTopMoveCard()

			if slot4 then
				slot0:PlayMoveCard(slot4)
			end
		end

		slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot3_0.ON_BOARD_CLICK, {
			click = slot3
		}))
	end
end

slot12_0.SetClickEnable = function(slot0, slot1)
	slot0._clickEnable = slot1
end

slot12_0.GetClickEnable = function(slot0)
	return slot0._clickEnable
end

slot12_0.BlockComponentByCard = function(slot0, slot1)
	slot1 = not slot1

	slot0:SetClickEnable(slot1)
	slot0:DispatchEvent(slot0_0.Event.New(slot3_0.COMMON_BUTTON_ENABLE, {
		flag = slot1
	}))
end

slot12_0.LongPressCard = function(slot0, slot1, slot2)
	if slot2 then
		slot0:DispatchEvent(slot0_0.Event.New(slot3_0.SHOW_CARD_DETAIL, {
			card = slot1
		}))
		slot0:DispatchBulletTime(0.1)
	else
		slot0:DispatchEvent(slot0_0.Event.New(slot3_0.SHOW_CARD_DETAIL, {}))
		slot0:DispatchBulletTime()
	end
end

slot12_0.DispatchBulletTime = function(slot0, slot1)
	if slot1 then
		slot11_0.AppendIFFFactor(slot6_0.FOE_CODE, "check_card", slot1)
		slot11_0.AppendIFFFactor(slot6_0.FRIENDLY_CODE, "check_card", slot1)
	else
		slot11_0.RemoveIFFFactor(slot6_0.FOE_CODE, "check_card")
		slot11_0.RemoveIFFFactor(slot6_0.FRIENDLY_CODE, "check_card")
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot3_0.LONG_PRESS_BULLET_TIME, {
		timeScale = slot1
	}))
end

slot12_0.dispatchClick = function(slot0, slot1)
	if slot0._clickEnable then
		slot0._fleetVO:DispatchEvent(slot0_0.Event.New(slot3_0.ON_BOARD_CLICK, {
			click = slot1
		}))
	end
end

slot12_0.GetHand = function(slot0)
	return slot0._hand
end

slot12_0.GetDeck = function(slot0)
	return slot0._deck
end

slot12_0.GetRelicList = function(slot0)
	return slot0._relicList
end

slot12_0.GetTouchScreenPoint = function(slot0)
	return slot0._clickToScenePoint
end

slot12_0.GetMoveDeck = function(slot0)
	return slot0._moveDeck
end

slot12_0.GetCardPileByIndex = function(slot0, slot1)
	return slot0._cardPileList[slot1]
end

slot12_0.GetFleetVO = function(slot0)
	return slot0._fleetVO
end

slot12_0.GetAttrManager = function(slot0)
	return slot0._fleetAttr
end

slot12_0.GetBuffManager = function(slot0)
	return slot0._fleetBuff
end

slot12_0.GetCardPuzzleAAUnit = function(slot0)
	return slot0._cardPuzzleAA
end

slot12_0.TryDrawCard = function(slot0)
	while not slot0._hand:IsFull() and slot0._deck:GetLength() > 0 do
		slot1 = slot0._deck:Pop()

		slot0._hand:Add(slot1)
		slot1:SetBaseEnergyFillDuration(slot0._energy:FillToCooldown(slot1:GetTotalCost()))
	end
end

slot12_0.FlushHandOverheat = function(slot0)
	for slot5, slot6 in ipairs(slot0._hand:GetCardList()) do
		slot6:SetBaseEnergyFillDuration(slot0._energy:FillToCooldown(slot6:GetTotalCost()))
	end
end

slot12_0.HoldForInput = function(slot0, slot1)
	slot0._holdingCard = slot1
end

slot12_0.GenerateCard = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.Battle.BattleCardPuzzleCard.New(slot0)

	slot2:SetCardTemplate(slot1)

	return slot2
end

slot12_0.UpdateAttrByBuff = function(slot0, slot1, slot2)
end

slot12_0.AddAttrBySkill = function(slot0, slot1, slot2)
	slot0._fleetAttr:AddBaseAttr(slot1, slot2)
end

slot12_0.UpdateAttrBySet = function(slot0, slot1, slot2)
	slot0._fleetAttr:SetAttr(slot1, slot2)
end

slot12_0.DispatchUpdateAttr = function(slot0, slot1)
	slot0:DispatchEvent(slot0_0.Event.New(slot3_0.UPDATE_FLEET_ATTR, {
		attrName = slot1
	}))

	if slot0._dragingCard then
		slot0:SendUpdateAim()
	end
end

slot12_0.IsAAActive = function(slot0)
	return slot0._fleetAttr:GetCurrent("CardAntiaircraft") > 0
end

slot12_0.ConsumeAACounter = function(slot0, slot1)
	slot0._fleetAttr:AddBaseAttr("CardAntiaircraft", (slot1 or 1) * -1)
end

slot12_0.init = function(slot0_1)
	slot0_1._maxCommonHP = 0
	slot0_1._currentCommonHP = 0
	slot0_1._fleetAttr = slot0_0.Battle.BattleFleetCardPuzzleAttribute.New(slot0_1)
	slot0_1._fleetBuff = slot0_0.Battle.BattleFleetCardPuzzleFleetBuffManager.New(slot0_1)
	slot0_1._energy = slot0_0.Battle.BattleFleetCardPuzzleEnergy.New(slot0_1)
	slot0_1._deck = slot0_0.Battle.BattleFleetCardPuzzleDeck.New(slot0_1, slot12_0.CARD_PILE_INDEX_DECK)
	slot0_1._hand = slot0_0.Battle.BattleFleetCardPuzzleHand.New(slot0_1, slot12_0.CARD_PILE_INDEX_HAND)
	slot0_1._discard = slot0_0.Battle.BattleFleetCardPuzzleDiscard.New(slot0_1, slot12_0.CARD_PILE_INDEX_DISCARD)
	slot0_1._moveDeck = slot0_0.Battle.BattleFleetCardPuzzleMoveDeck.New(slot0_1, slot12_0.CARD_PILE_INDEX_MOVE_DECK)
	slot0_1._cardPileList = {
		[slot12_0.CARD_PILE_INDEX_DISCARD] = slot0_1._discard,
		[slot12_0.CARD_PILE_INDEX_HAND] = slot0_1._hand,
		[slot12_0.CARD_PILE_INDEX_DECK] = slot0_1._deck,
		[slot12_0.CARD_PILE_INDEX_MOVE_DECK] = slot0_1._moveDeck
	}
	slot0_1._uiPoint = Vector2.New(0, 0)
	slot0_1._clickToScenePoint = Vector3.New(0, 0, 0)
	slot0_1._clickToScenePointCache = Vector3.New(0, 0, 0)
	slot0_1._scoutUnit = nil
	slot0_1._mainUnit = nil
	slot0_1._relicList = {}
	slot0_1._cardPuzzleAA = slot0_0.Battle.BattleFleetCardPuzzleAntiAirUnit.New(slot0_1)

	slot0_1._fleetVO.GetFleetAntiAirWeapon = function()
		return slot0_1._cardPuzzleAA
	end

	slot0_1:initEvent()
end

slot12_0.initEvent = function(slot0)
	slot0._hand:RegisterEventListener(slot0, slot3_0.UPDATE_CARDS, slot0.onUpdateHands)
	slot0._deck:RegisterEventListener(slot0, slot3_0.UPDATE_CARDS, slot0.onUpdateDeck)
end

slot12_0.onUpdateHands = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._hand:GetCardList()
	slot3 = {}

	for slot7, slot8 in ipairs(slot2) do
		for slot13, slot14 in ipairs(slot8:GetLabels()) do
			slot3[slot14] = (slot3[slot14] or 0) + 1
		end
	end

	slot0._fleetAttr:SetAttr("HandCount", #slot2)

	for slot7, slot8 in pairs(slot3) do
		slot0._fleetAttr:SetAttr(slot7 .. "LabelInHand", slot8)
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot3_0.UPDATE_FLEET_ATTR, {}))
end

slot12_0.onUpdateDeck = function(slot0, slot1)
	local slot3
	slot0._fleetAttr:SetAttr("DeckCount", #slot0._deck:GetCardList())

	slot3 = slot1.Data

	if slot3.type == slot0_0.Battle.BattleFleetCardPuzzleCardManageComponent.FUNC_NAME_ADD or slot3.type == slot0_0.Battle.BattleFleetCardPuzzleCardManageComponent.FUNC_NAME_BOTTOM then
		slot0:TryDrawCard()
	end
end

slot12_0.updateMoveDeck = function(slot0, slot1)
	slot0._moveDeck:Update(slot1)

	if slot0._moveDeck:GetGeneratePorcess() >= 1 then
		slot0._moveDeck:RestartGenrate()
		slot0._moveDeck:Add(slot0:GenerateCard(slot7_0.BASE_MOVE_ID))
	end
end

slot12_0.onUpdateCommonHP = function(slot0, slot1)
	slot0._currentCommonHP = math.clamp(slot0._currentCommonHP + slot1.Data.dHP, 0, slot0._maxCommonHP)
end
