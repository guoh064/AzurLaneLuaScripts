slot0 = class("LevelSecondMapBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_second_map"
end

slot0.GetActivity = function(slot0)
	local slot1, slot2
	if slot0.config and slot0.config.time and slot0.config.time[1] == "default" then
		slot1 = slot0.config.time[2]
		slot2 = getProxy(ActivityProxy):getActivityById(slot1)

		if slot2 and not slot2:isEnd() and slot1 ~= getProxy(ActivityProxy):getEnterReadyActivity()[1] then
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
	local slot1
	slot1 = slot0:GetActivityID()

	if slot1 == ActivityConst.OTHER_WORLD_TERMINAL_BATTLE_ID then
		return OtherworldMapScene.IsShowTip()
	end

	return getProxy(ChapterProxy):IsActivitySPChapterActive(slot1) and SettingsProxy.IsShowActivityMapSPTip()
end

slot0.CustomOnClick = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = slot0_1:GetActivity()

	if slot1_1 then
		slot3 = slot1_1:getConfig("type")

		switch(slot3, {
			[ActivityConst.ACTIVITY_TYPE_ZPROJECT] = function ()
				slot0_1:emit(LevelMediator2.ON_ACTIVITY_MAP, slot1_1.id)
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = function ()
				slot0_1:emit(LevelMediator2.ON_OPEN_ACT_BOSS_BATTLE)
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = function ()
				slot0_1:emit(LevelMediator2.ON_BOSSRUSH_MAP)
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = function ()
				slot0_1:emit(LevelMediator2.ON_BOSSSINGLE_MAP, {
					mode = OtherworldMapScene.MODE_BATTLE
				})
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = function ()
				slot0_1:emit(LevelMediator2.ON_CLUE_MAP)
			end
		})
	end
end

slot0.ResPath = function(slot0)
	return "LinkButton_mellow"
end

return slot0
