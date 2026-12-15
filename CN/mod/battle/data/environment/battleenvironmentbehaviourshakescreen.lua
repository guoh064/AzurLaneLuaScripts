local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3_0 = class("BattleEnvironmentBehaviourShakeScreen", slot0_0.Battle.BattleEnvironmentBehaviour)
slot0_0.Battle.BattleEnvironmentBehaviourShakeScreen = slot3_0
slot3_0.__name = "BattleEnvironmentBehaviourShakeScreen"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.SetTemplate = function(slot0, slot1)
	slot3_0.super.SetTemplate(slot0, slot1)

	slot0._shakeID = slot0._tmpData.shake_ID
end

slot3_0.doBehaviour = function(slot0)
	slot0_0.Battle.BattleCameraUtil.GetInstance():StartShake(pg.shake_template[slot0._shakeID])

	slot0._state = slot3_0.STATE_OVERHEAT

	if slot0._tmpData.reload_time then
		slot0._CDstartTime = pg.TimeMgr.GetInstance():GetCombatTime()
	end
end
