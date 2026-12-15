local slot1, slot3, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleFormulas
slot2_0 = slot0_0.Battle.BattleUnitEvent
slot0_0.Battle.BattleCardPuzzleSkillEffect = class("BattleCardPuzzleSkillEffect")
slot0_0.Battle.BattleCardPuzzleSkillEffect.__name = "BattleCardPuzzleSkillEffect"
slot3 = slot0_0.Battle.BattleCardPuzzleSkillEffect

slot3.Ctor = function(slot0, slot1)
	slot0._tempData = slot1
	slot0._type = slot0._tempData.type
	slot0._targetChoise = slot0._tempData.target_choise
	slot0._delay = slot0._tempData.arg_list.delay or 0
	slot0._timerList = {}
	slot0._timerIndex = 0
end

slot3.Execute = function(slot0_1, slot1)
	slot0_1._caster = slot0_0.Battle.BattleTargetChoise.TargetFleetIndex(nil, {
		fleetPos = slot0_1._tempData.caster
	})[1]

	if slot0_1._delay > 0 then
		local slot3_1, slot4_1
		slot3_1 = nil
		slot4_1 = slot0_1._timerIndex + 1
		slot0_1._timerIndex = slot4_1
		slot3_1 = pg.TimeMgr.GetInstance():AddBattleTimer("BattleSkill", -1, slot0_1._delay, function ()
			if slot0_1._caster and slot0_1._caster:IsAlive() then
				slot0_1:SkillEffectHandler()
			end

			pg.TimeMgr.GetInstance():RemoveBattleTimer(slot3_1)

			slot0_1._timerList[slot4_1] = nil
		end, true)
		slot0_1._timerList[slot4_1] = slot3_1

		return
	end

	slot0_1:SkillEffectHandler()
end

slot3.SkillEffectHandler = function(slot0, slot1)
end

slot3.AniEffect = function(slot0, slot1, slot2)
	local slot6, slot3_1, slot4_1
	slot3_1 = slot2:GetPosition()
	slot4_1 = slot1:GetPosition()

	if slot0._casterAniEffect and slot0._casterAniEffect ~= "" then
		local slot5_1
		slot5_1 = slot0._casterAniEffect
		slot6 = nil

		if slot5_1.posFun then
			slot6 = function(slot0)
				return slot5_1.posFun(slot4_1, slot3_1, slot0)
			end
		end

		slot1:DispatchEvent(slot0_0.Event.New(slot2_0.ADD_EFFECT, {
			effect = slot5_1.effect,
			offset = slot5_1.offset,
			posFun = slot6
		}))
	end

	if slot0._targetAniEffect and slot0._targetAniEffect ~= "" then
		local slot5_1_1
		slot5_1_1 = slot0._targetAniEffect
		slot6 = nil

		if slot5_1_1.posFun then
			slot6 = function(slot0)
				return slot5_1_1.posFun(slot4_1, slot3_1, slot0)
			end
		end

		slot2:DispatchEvent(slot0_0.Event.New(slot2_0.ADD_EFFECT, {
			effect = slot5_1_1.effect,
			offset = slot5_1_1.offset,
			posFun = slot6
		}))
	end
end

slot3.GetTarget = function(slot0)
	local slot1
	if not slot0._targetChoise then
		return {}
	end

	slot1 = nil

	for slot5, slot6 in ipairs(slot0._targetChoise) do
		slot1 = slot0_0.Battle.BattleTargetChoise[slot6](slot0._caster, slot0._tempData.arg_list, slot1)
	end

	return slot1
end

slot3.GetCardPuzzleComponent = function(slot0)
	return slot0._card:GetClient()
end

slot3.GetFleetVO = function(slot0)
	return slot0:GetCardPuzzleComponent():GetFleetVO()
end

slot3.ConfigCard = function(slot0, slot1)
	slot0._card = slot1
end

slot3.SetQueue = function(slot0, slot1)
	slot0._queue = slot1
end

slot3.Finale = function(slot0)
	slot0._queue:EffectFinale(slot0)
end

slot3.HoldForInput = function(slot0)
	return false
end

slot3.MoveCardAfterCast = function(slot0)
	return slot0_0.Battle.BattleFleetCardPuzzleComponent.CARD_PILE_INDEX_DISCARD
end

slot3.Interrupt = function(slot0)
end

slot3.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._timerList) do
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot5)

		slot0._timerList[slot4] = nil
	end

	slot0._commander = nil
end
