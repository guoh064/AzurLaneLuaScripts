local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleDALCollabSingleDungeonCommand", slot0_0.Battle.BattleSingleDungeonCommand)
slot0_0.Battle.BattleDALCollabSingleDungeonCommand = slot3_0
slot3_0.__name = "BattleDALCollabSingleDungeonCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.DoPrologue = function(slot0_1)
	local slot1_1
	pg.UIMgr.GetInstance():Marching()

	slot1_1 = function()
		slot0_1._uiMediator:OpeningEffect(function ()
			slot0_1._uiMediator:ShowAutoBtn()
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:GetCommandByName(slot0_0.Battle.BattleControllerWeaponCommand.__name):TryAutoSub()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
			slot0_1._waveUpdater:Start()

			if slot0_1._dataProxy:GetInitData().hideAllButtons then
				slot0_1._dataProxy:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.HIDE_INTERACTABLE_BUTTONS, {
					isActive = false
				}))
			end
		end)
		slot0_1._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE):FleetWarcry()
		slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
		slot0_1._dataProxy:TirggerBattleStartBuffs()
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._shiftTimer)

		slot0_1._shiftTimer = nil
	end

	slot0_1._uiMediator:SeaSurfaceShift(45, 0, nil, function ()
		local slot1, slot10
		slot1 = nil

		for slot5, slot6 in ipairs(slot0_1._dataProxy:GetInitData().DALAidBuffIDs) do
			slot1 = slot0_0.Battle.BattleBuffUnit.New(slot6, 1)
		end

		if slot1 then
			for slot6, slot7 in pairs(slot0_1._dataProxy:GetFleetList()) do
				slot10 = slot7:GetMainList()[1]

				for slot14, slot15 in ipairs(slot7:GetUnitList()) do
					if slot15 == slot10 then
						slot15:AddBuff(slot1)
						slot15:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_DAL_COLLAB_FLAG_SHIP)
					end
				end
			end

			slot0_1._shiftTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", -1, 2, slot1_1, true)
		else
			slot1_1()
		end
	end)
end
