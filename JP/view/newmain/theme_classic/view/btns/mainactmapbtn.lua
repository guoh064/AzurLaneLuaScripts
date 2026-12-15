slot0 = class("MainActMapBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_map"
end

slot0.GetActivity = function(slot0)
	local slot2
	if slot0.config and slot0.config.time and slot0.config.time[1] == "default" then
		slot2 = getProxy(ActivityProxy):getActivityById(slot0.config.time[2])

		if slot2 and not slot2:isEnd() then
			return slot2
		end
	end

	return nil
end

slot0.GetActivityID = function(slot0)
	local slot1, slot2
	slot2 = slot0
	slot1 = slot0.GetActivity(slot2)

	return slot1 and slot1.id
end

slot0.OnInit = function(slot0)
	setActive(slot0.tipTr.gameObject, slot0:IsShowTip())
end

slot0.IsShowTip = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0:GetActivityID()
	slot2 = slot0:GetActivity()
	slot3 = slot2:getConfig("type")

	if slot1 == ActivityConst.OTHER_WORLD_TERMINAL_BATTLE_ID then
		return OtherworldMapScene.IsShowTip()
	elseif slot3 == ActivityConst.ACTIVITY_TYPE_BOSSRUSH or slot3 == ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB then
		return false
	elseif slot3 == ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2 then
		slot4 = getProxy(ActivityProxy):getActivityById(slot2:GetBindPtActID())

		if not slot4 then
			return false
		end

		return ActivityBossPtData.New(slot4):CanGetAward()
	elseif slot3 == ActivityConst.ACTIVITY_TYPE_TOWN2 then
		return false
	end

	return getProxy(ChapterProxy):IsActivitySPChapterActive(slot1) and SettingsProxy.IsShowActivityMapSPTip()
end

slot0.CustomOnClick = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetActivity()

	if slot1 then
		slot2 = slot1:getConfig("type")

		if slot2 == ActivityConst.ACTIVITY_TYPE_BOSSRUSH then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_MAIN)
		elseif slot2 == ActivityConst.ACTIVITY_TYPE_ZPROJECT then
			slot0:emit(NewMainMediator.SKIP_ACTIVITY_MAP, slot1.id)
		end
	end
end

return slot0
