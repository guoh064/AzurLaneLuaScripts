slot0 = class("MainActBossBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_boss"
end

slot0.GetActivityID = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1
	slot1 = slot1.getActivityByType(slot2, ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

	return slot1 and slot1.id
end

slot0.OnInit = function(slot0)
	setActive(slot0.tipTr.gameObject, slot0:IsShowTip())
end

slot0.IsShowTip = function(slot0)
	local slot1, slot5
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)
	slot2 = false

	if slot1:checkBattleTimeInBossAct() then
		slot2 = slot1:readyToAchieve()
	else
		slot5 = getProxy(ActivityProxy):getActivityById(slot1:GetBindPtActID())

		if slot5 then
			slot2 = ActivityBossPtData.New(slot5):CanGetAward()
		end
	end

	return slot2
end

slot0.CustomOnClick = function(slot0)
	slot0:emit(NewMainMediator.GO_SCENE, SCENE.ACT_BOSS_BATTLE, {
		showAni = true
	})
end

return slot0
