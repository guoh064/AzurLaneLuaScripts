local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot10, slot0_0, slot5_0, slot9_0, slot11_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3 = slot0_0.Battle.BattleCardPuzzleEvent
slot4 = slot0_0.Battle.BattleFormulas
slot5_0 = slot0_0.Battle.BattleCardPuzzleFormulas
slot6 = slot0_0.Battle.BattleConst
slot7 = slot0_0.Battle.BattleConfig
slot8 = slot0_0.Battle.BattleAttr
slot9_0 = slot0_0.Battle.BattleDataFunction
slot10 = slot0_0.Battle.BattleAttr
slot11_0 = class("BattleCardPuzzleCard")
slot0_0.Battle.BattleCardPuzzleCard = slot11_0
slot11_0.__name = "BattleCardPuzzleCard"

slot11_0.GetCardEffectConfig = function(slot0)
	return pg.cardCfg["card_" .. slot0]
end

slot11_0.Ctor = function(slot0, slot1)
	slot0._client = slot1

	slot0:init()
end

slot11_0.init = function(slot0)
	slot0._timeStampList = {}
end

slot11_0.SetCardTemplate = function(slot0, slot1)
	local slot2
	slot0._cardID = slot1
	slot0._cardTemp = slot9_0.GetPuzzleCardDataTemplate(slot0._cardID)
	slot2 = slot11_0.GetCardEffectConfig(slot0._cardTemp.effect[1])
	slot0._iconID = slot0._cardTemp.icon
	slot0._cost = slot0._cardTemp.cost
	slot0._returnCost = slot2.shuffle_cost
	slot0._labelList = slot0._cardTemp.label
	slot0._effectList = slot2.effect_list
	slot0._shuffleEffectList = slot2.shuffle_effect_list

	slot0:initCardEffectList()

	slot0._extraCost = slot2.extra_cost
	slot0._castCondition = slot2.cast_condition
	slot0._boostCondition = slot2.boost_hint
end

slot11_0.GetCardTemplate = function(slot0)
	return slot0._cardTemp
end

slot11_0.GetCardID = function(slot0)
	return slot0._cardID
end

slot11_0.GetRarity = function(slot0)
	return slot0._cardTemp.rarity
end

slot11_0.GetCardType = function(slot0)
	return slot0._cardTemp.card_type
end

slot11_0.GetCardCD = function(slot0)
	return slot0._cardTemp.cooldown
end

slot11_0.GetLabels = function(slot0)
	return slot0._labelList
end

slot11_0.GetCurrentPile = function(slot0)
	return slot0._currentPile
end

slot11_0.SetCurrentPile = function(slot0, slot1)
	slot0._currentPile = slot1
end

slot11_0.GetFromPile = function(slot0)
	return slot0._fromPile
end

slot11_0.SetFromPile = function(slot0, slot1)
	slot0._fromPile = slot1
end

slot11_0.LabelContain = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		if table.contains(slot0._labelList, slot6) then
			return true
		end
	end

	return false
end

slot11_0.GetCastCondition = function(slot0)
	if not slot0._castCondition then
		return nil
	else
		return slot5_0.parseCompare(slot0._castCondition, slot0._client:GetAttrManager())
	end
end

slot11_0.GetBaseCost = function(slot0)
	return slot0._cost
end

slot11_0.GetExtraCost = function(slot0)
	if not slot0._extraCost then
		return 0
	else
		return slot5_0.parseFormula(slot0._extraCost, slot0._client:GetAttrManager())
	end
end

slot11_0.GetTotalCost = function(slot0)
	return math.max(slot0:GetBaseCost() + slot0:GetExtraCost(), 0)
end

slot11_0.GetReturnCost = function(slot0)
	return slot0._returnCost
end

slot11_0.IsBoost = function(slot0)
	if not slot0._boostCondition then
		return false
	else
		return slot5_0.parseCompare(slot0._boostCondition, slot0._client:GetAttrManager())
	end
end

slot11_0.GetIconID = function(slot0)
	return slot0._iconID
end

slot11_0.GetMoveAfterCast = function(slot0)
	return slot0._moveAfterCaster
end

slot11_0.SetBaseEnergyFillDuration = function(slot0, slot1)
	local slot2
	slot2 = pg.TimeMgr.GetInstance()
	slot0._timeStampList.energy = {
		duration = slot1,
		timeStamp = slot1 + slot2:GetCombatTime()
	}
end

slot11_0.SetOverHeatDuration = function(slot0, slot1)
	timeStamp = slot1 + pg.TimeMgr.GetInstance():GetCombatTime()
	slot0._timeStampList.overheat = {
		duration = slot1,
		timeStamp = timeStamp
	}
end

slot11_0.GetCastRemainRate = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = 0

	for slot6, slot7 in pairs(slot0._timeStampList) do
		if slot2 < slot7.timeStamp then
			slot1 = slot7.duration
			slot2 = slot7.timeStamp
		end
	end

	if slot1 ~= 0 then
		return (slot2 - pg.TimeMgr.GetInstance():GetCombatTime()) / slot1
	else
		return 0
	end
end

slot11_0.Precast = function(slot0, slot1)
	slot0._castCallback = slot1

	if slot0._holdForInputMark then
		slot0._client:HoldForInput(slot0)
	else
		slot0:Cast()
	end
end

slot11_0.Cast = function(slot0)
	slot0:checkAndStartQueue(slot0._queueList)

	if slot0._castCallback then
		slot0._castCallback()
	end
end

slot11_0.Retrun = function(slot0, slot1)
	slot0:checkAndStartQueue(slot0._returnQueueList)
	slot1()
end

slot11_0.Active = function(slot0)
	slot0:checkAndStartQueue(slot0._queueList)
end

slot11_0.SetInputPoint = function(slot0, slot1)
	slot0._inputPoint = Clone(slot1)
end

slot11_0.GetInputPoint = function(slot0)
	return slot0._inputPoint
end

slot11_0.GetClient = function(slot0)
	return slot0._client
end

slot11_0.QueueFinish = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:GetBranch()

	if slot2 then
		slot3 = {}

		for slot7, slot8 in pairs(slot2) do
			if slot5_0.parseCompare(slot8, slot0._client:GetAttrManager()) then
				slot3[slot7] = true
			end
		end

		slot4 = nil
		slot4 = (slot1:GetQueueType() ~= slot0_0.Battle.BattleCardPuzzleCardEffectQueue.QUEUE_TYPE_RETURN or slot0._returnBranchQueueList) and slot0._branchQueueList

		for slot8, slot9 in pairs(slot3) do
			slot0._branchQueueList[slot8]:Start()
		end
	end
end

slot11_0.initCardEffectList = function(slot0)
	local slot6
	slot0._holdForInputMark = false
	slot0._moveAfterCaster = slot0_0.Battle.BattleFleetCardPuzzleComponent.CARD_PILE_INDEX_DISCARD
	slot0._branchQueueList = {}
	slot0._queueList = {}

	for slot4, slot5 in ipairs(slot0._effectList) do
		slot6 = slot0_0.Battle.BattleCardPuzzleCardEffectQueue.New(slot0)

		slot6:ConfigData(slot5)
		slot6:SetQueueType(slot0_0.Battle.BattleCardPuzzleCardEffectQueue.QUEUE_TYPE_NORMAL)
		table.insert(slot0._queueList, slot6)

		if slot6:GetHoldForInputMark() then
			slot0._holdForInputMark = true
		end
	end

	for slot4, slot5 in pairs(slot0._effectList) do
		slot6 = slot0_0.Battle.BattleCardPuzzleCardEffectQueue.New(slot0)

		slot6:ConfigData(slot5)
		slot6:SetQueueType(slot0_0.Battle.BattleCardPuzzleCardEffectQueue.QUEUE_TYPE_NORMAL)

		slot0._branchQueueList[slot4] = slot6
	end

	if slot0._returnCost then
		slot0._returnBranchQueueList = {}
		slot0._returnQueueList = {}

		for slot4, slot5 in ipairs(slot0._shuffleEffectList) do
			slot6 = slot0_0.Battle.BattleCardPuzzleCardEffectQueue.New(slot0)

			slot6:ConfigData(slot5)
			slot6:SetQueueType(slot0_0.Battle.BattleCardPuzzleCardEffectQueue.QUEUE_TYPE_RETURN)
			table.insert(slot0._returnQueueList, slot6)
		end

		for slot4, slot5 in pairs(slot0._shuffleEffectList) do
			slot6 = slot0_0.Battle.BattleCardPuzzleCardEffectQueue.New(slot0)

			slot6:ConfigData(slot5)
			slot6:SetQueueType(slot0_0.Battle.BattleCardPuzzleCardEffectQueue.QUEUE_TYPE_RETURN)

			slot0._returnBranchQueueList[slot4] = slot6
		end
	end
end

slot11_0.checkAndStartQueue = function(slot0, slot1)
	local slot2, slot8
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot7:GetCondition()

		if slot8 and not slot5_0.parseCompare(slot8, slot0._client:GetAttrManager()) then
			slot2[slot6] = false
		else
			slot0._moveAfterCaster = slot7:GetMoveAfterCast()
			slot2[slot6] = true
		end
	end

	for slot6, slot7 in pairs(slot2) do
		if slot7 == true then
			slot1[slot6]:Start()
		end
	end
end

slot11_0.GetCardEffectTargetFilterList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0._effectList) do
		if not slot6.condition or slot5_0.parseCompare(slot6.condition, slot0._client:GetAttrManager()) then
			slot0:checkQueueTarget(slot6, slot1)
		end
	end

	return slot1
end

slot11_0.AIM_FX_EFFECT = {
	"BattleCardPuzzleSkillFire"
}

slot11_0.checkQueueTarget = function(slot0, slot1, slot2)
	local slot8
	for slot6, slot7 in ipairs(slot1) do
		if table.contains(slot11_0.AIM_FX_EFFECT, slot7.type) and slot7.target_choise then
			slot8 = slot2[slot7.caster]
			slot8 = slot8 or {}

			table.insert(slot8, slot7.target_choise)

			slot2[slot7.caster] = slot8
		end
	end

	if slot1.branch then
		for slot6, slot7 in pairs(slot1.branch) do
			if slot5_0.parseCompare(slot7, slot0._client:GetAttrManager()) then
				slot0:checkQueueTarget(slot0._effectList[slot6])
			end
		end
	end
end

slot11_0.GetIconPath = function(slot0)
	return CardPuzzleCard.GetCardIconPath(slot0:GetCardTemplate().icon)
end

slot11_0.GetType = function(slot0)
	return slot0:GetCardType()
end

slot11_0.GetName = function(slot0)
	return slot0:GetCardTemplate().name
end

slot11_0.GetDesc = function(slot0)
	return slot0:GetCardTemplate().discript
end

slot11_0.GetCost = function(slot0)
	return slot0:GetTotalCost()
end

slot11_0.GetKeywords = function(slot0)
	return CardPuzzleCard.GetCardKeyWord(slot0:GetCardTemplate().label)
end

slot11_0.getConfig = function(slot0, slot1)
	return slot0._cardTemp[slot1]
end
