local slot0, slot1_0
slot0 = class("MainAwakeGuideSequence")
slot1_0 = {
	{
		id = "NG004_1",
		condition = function ()
			local slot0, slot1, slot3, slot4
			if not pg.SeriesGuideMgr.GetInstance():IsNewVersion() then
				return false
			end

			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_GUIDE_TASKS)
			slot1 = slot0 and not slot0:isEnd()
			slot2 = false

			if slot1 then
				slot3 = slot0:getConfig("config_data")[1]
				slot4 = getProxy(ChapterProxy):getChapterById(slot3)
				slot2 = slot4 and slot4:isClear()
			end

			return slot1 and slot2
		end,
		args = function ()
			return {}
		end
	}
}

slot0.Execute = function(slot0, slot1)
	local slot2, slot3, slot4, slot6
	if IsUnityEditor and not ENABLE_GUIDE then
		if slot1 then
			slot1()
		end

		return
	end

	slot2 = getProxy(ContextProxy):getCurrentContext()

	if slot2 and slot2.mediator.__cname ~= "NewMainMediator" then
		if slot1 then
			slot1()
		end

		return
	end

	slot3 = _.detect(slot1_0, function (slot0)
		return not pg.NewStoryMgr.GetInstance():IsPlayed(slot0.id) and slot0.condition()
	end)

	if not slot3 then
		slot1()

		return
	end

	slot4 = slot3.id
	slot6 = slot3.args()

	if pg.SeriesGuideMgr.GetInstance():isRunning() then
		slot1()

		return
	end

	if not pg.NewGuideMgr.GetInstance():CanPlay() then
		slot1()

		return
	end

	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = slot4
	})
	pg.NewGuideMgr.GetInstance():Play(slot4, slot6, nil, slot1)
end

return slot0
