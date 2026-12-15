local slot0, slot1_0
slot0 = class("MainGuideSequence")
slot1_0 = {}
slot1_0[1] = {
	id = "NG002",
	condition = function ()
		local slot0, slot1, slot2
		slot0 = getProxy(TaskProxy):getTaskById(10302)
		slot1 = getProxy(FleetProxy)
		slot2 = slot1
		slot1 = slot1.getFleetById(slot2, 11)

		return slot0 and slot0:isFinish() and not slot0:isReceive() and slot1:isEmpty()
	end,
	args = function ()
		local slot1
		slot1 = getProxy(BayProxy)
		slot1 = _.any(slot1:getShips(), function (slot0)
			return slot0 and slot0.configId == 308031
		end) and {}

		return slot1 or {
			1
		}
	end
}
slot1_0[2] = {
	id = "NG004",
	condition = function ()
		local slot0, slot1, slot3, slot4
		if pg.SeriesGuideMgr.GetInstance():IsNewVersion() then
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
slot1_0[3] = {
	id = "NG005",
	condition = function ()
		return pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "CommanderCatMediator")
	end,
	args = function ()
		return {}
	end
}
slot1_0[4] = {
	id = "NG0022",
	condition = function ()
		return pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "EquipmentTransformTreeMediator")
	end,
	args = function ()
		return {}
	end
}
slot1_0[5] = {
	id = "NG0023",
	condition = function ()
		return pg.NewStoryMgr.GetInstance():IsPlayed("WorldG192")
	end,
	args = function ()
		return {}
	end
}
slot1_0[6] = {
	id = "NG0030",
	condition = function ()
		local slot2, slot3, slot4
		if not tobool(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)) then
			return false
		end

		slot2 = getProxy(ChapterProxy)
		slot4 = slot2
		slot3 = slot2.getChapterById(slot4, 1690005)

		return slot3 and slot3:isClear() and slot2:getMapById(slot2:getLastMapForActivity())
	end,
	args = function ()
		local slot5
		slot0 = getProxy(ChapterProxy)
		slot4 = slot0:getMapById(slot0:getLastMapForActivity()):getConfig("type") == Map.ACTIVITY_HARD
		slot5 = slot4 and {
			1,
			3
		}

		return slot5 or {
			1,
			2,
			3
		}
	end
}
slot1_0[7] = {
	id = "NG0032_1",
	condition = function ()
		return pg.NewStoryMgr.GetInstance():IsPlayed("NG0030")
	end,
	args = function ()
		local slot0, slot3
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

		if not tobool(slot0) then
			return false
		end

		slot2 = PlayerPrefs.GetInt(string.format("first_enter_ryza_atelier_%s_%s", getProxy(PlayerProxy):getRawData().id, slot0.id), 0) == 0
		slot3 = slot2 and {
			1,
			2
		}

		return slot3 or {
			1
		}
	end
}
slot1_0[8] = {
	id = "NG0037",
	condition = function ()
		if pg.SeriesGuideMgr.GetInstance():IsNewVersion() then
			return false
		end

		return NewServerCarnivalScene.isShow()
	end,
	args = function ()
		return {}
	end
}
slot1_0[9] = {
	id = "NG0038",
	condition = function ()
		return getProxy(PlayerProxy):getRawData().level >= 30 and PLATFORM_CODE ~= PLATFORM_CHT
	end,
	args = function ()
		return {}
	end
}
slot1_0[10] = {
	id = "tb_20",
	condition = function ()
		return not LOCK_EDUCATE_SYSTEM and NewEducateHelper.HasAnyUnlockShip()
	end,
	args = function ()
		return {}
	end
}
slot1_0[11] = {
	id = "DORM3D_GUIDE_01",
	condition = function ()
		return not LOCK_DORM3D_SYSTEM and pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getData().level, "SelectDorm3DMediator")
	end,
	args = function ()
		return {}
	end
}
slot1_0[12] = {
	id = "JUUS_GUIDE01",
	condition = function ()
		return true
	end,
	args = function ()
		return {}
	end
}
slot1_0[13] = {
	id = "Yumia_atelier",
	condition = function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

		if not tobool(slot0) then
			return false
		end

		return AtelierTools.IsUnlockAtelier(slot0, 2)
	end,
	args = function ()
		return {}
	end
}
slot1_0[14] = {
	id = "ISLAND_GUIDE_1",
	condition = function ()
		return not LOCK_ISLAND_DISPLAY and not LOCK_ISLAND_GUIDE and pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getData().level, "IslandMediator")
	end,
	args = function ()
		return {}
	end
}

slot0.Execute = function(slot0, slot1)
	slot0:DoAction(slot1_0, slot1, false)
end

slot0.DoAction = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot8, slot9, slot5_1, slot6_1
	if IsUnityEditor and not ENABLE_GUIDE then
		if slot2_1 then
			slot2_1()
		end

		return
	end

	slot4 = getProxy(ContextProxy):getCurrentContext()

	if slot4 and slot4.mediator.__cname ~= "NewMainMediator" then
		return
	end

	slot5_1 = _.detect(slot1, function (slot0)
		return not pg.NewStoryMgr.GetInstance():IsPlayed(slot0.id) and slot0.condition()
	end)

	if not slot5_1 then
		slot2_1()

		return
	end

	slot6_1 = slot5_1.id
	slot8 = slot5_1.args()

	if pg.SeriesGuideMgr.GetInstance():isRunning() then
		slot2_1()

		return
	end

	if not pg.NewGuideMgr.GetInstance():CanPlay() then
		slot2_1()

		return
	end

	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = slot6_1
	})

	if slot6_1 == "DORM3D_GUIDE_01" then
		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(1, pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot6_1)))
	end

	slot9 = pg.NewGuideMgr.GetInstance()

	slot9:Play(slot6_1, slot8, function ()
		local slot0, slot1
		if slot6_1 == "DORM3D_GUIDE_01" then
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(2, pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot6_1)))
		end

		if slot5_1.nextOne then
			slot0, slot1 = slot5_1.nextOne()

			slot0_1:PlayNextOne(slot0, slot1)
		end

		if slot3_1 and slot2_1 then
			slot2_1()
		end
	end, slot2_1)
end

slot0.PlayNextOne = function(slot0, slot1, slot2)
	if not slot1 then
		return
	end

	pg.NewGuideMgr.GetInstance():Play(slot1, slot2, function ()
	end)
	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = slot1
	})
end

return slot0
