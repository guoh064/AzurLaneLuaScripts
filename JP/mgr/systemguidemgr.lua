local slot0, slot1_0, slot2_0, slot3_0, slot4_0
pg = pg or {}
pg.SystemGuideMgr = singletonClass("SystemGuideMgr")
slot0 = pg.SystemGuideMgr
slot1_0 = nil

slot0.Init = function(slot0, slot1)
	slot1_0 = require("GameCfg.guide.newguide.SSG001")

	slot1()
end

slot2_0 = function(slot0)
	if getProxy(PlayerProxy) then
		return pg.NewStoryMgr.GetInstance():IsPlayed(slot0)
	end

	return false
end

slot3_0 = function(slot0)
	if slot0 then
		slot0()
	end
end

slot4_0 = function(slot0_1, slot1, slot2_1, slot3)
	if pg.SeriesGuideMgr.GetInstance():isRunning() then
		slot3_0(slot2_1)

		return
	end

	if slot2_0(slot0_1) then
		slot3_0(slot2_1)

		return
	end

	if not pg.NewGuideMgr.GetInstance():CanPlay() then
		slot3_0(slot2_1)

		return
	end

	if slot0_1 == "SYG001" then
		pg.TrackerMgr.GetInstance():Tracking(TRACKING_TUTORIAL_COMPLETE_2)
	elseif slot0_1 == "SYG003" then
		pg.TrackerMgr.GetInstance():Tracking(TRACKING_TUTORIAL_COMPLETE_3)
	elseif slot0_1 == "SYG006" then
		pg.TrackerMgr.GetInstance():Tracking(TRACKING_TUTORIAL_COMPLETE_4)
	end

	if slot3 then
		pg.NewGuideMgr.GetInstance():Play(slot0_1, slot1, function ()
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot0_1
			})
			existCall(slot2_1)
		end)
	else
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = slot0_1
		})
		pg.NewGuideMgr.GetInstance():Play(slot0_1, slot1, slot2_1)
	end
end

slot0.Play = function(slot0, slot1_1, slot2)
	local slot3, slot4
	if IsUnityEditor and not ENABLE_GUIDE then
		if slot2 then
			slot2()
		end

		return
	end

	if slot1_1.exited then
		return
	end

	slot3 = slot1_0[slot1_1.__cname]

	if not slot3 then
		slot3_0(slot2)

		return
	end

	slot4 = _.detect(slot3, function (slot0)
		return not slot2_0(slot0.id) and slot0.condition(slot1_1)
	end)

	if not slot4 then
		slot3_0(slot2)

		return
	end

	slot4_0(slot4.id, slot4.args(slot1_1), slot2)
end

slot0.PlayChapter = function(slot0, slot1, slot2)
	if slot1.id == 1160002 then
		slot0:PlayByGuideId("NG0011", nil, slot2)
	elseif slot1:isTypeDefence() then
		slot0:PlayByGuideId("NG0016", nil, slot2)
	else
		existCall(slot2)
	end
end

slot0.PlayByGuideId = function(slot0, slot1, slot2, slot3, slot4)
	slot4_0(slot1, slot2, slot3, slot4)
end

slot0.FixGuide = function(slot0, slot1)
	if not slot2_0("FixGuide") then
		slot4_0("FixGuide")
		slot1()
	end
end

slot0.PlayDailyLevel = function(slot0, slot1)
	if not slot2_0("NG0015") then
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = "NG0015"
		})
		slot1()
	end
end

slot0.PlayCommander = function(slot0)
	local slot1, slot3, slot4_1
	slot1 = {
		"ZHIHUIMIAO2",
		"NG006",
		"NG007",
		"ZHIHUIMIAO3",
		"NG008",
		"ZHIHUIMIAO4",
		"NG009"
	}

	if not LOCK_CATTERY then
		table.insert(slot1, "NG0029")
	end

	slot3 = {}
	slot4_1 = nil

	for slot8, slot9_1 in ipairs(_.select(slot1, function (slot0)
		return not slot2_0(slot0)
	end)) do
		table.insert(slot3, function (slot0)
			if slot9_1 == "NG006" and table.getCount(getProxy(CommanderProxy):getData()) >= 1 or slot9_1 == "NG007" and getProxy(BagProxy):getItemCountById(20012) < 1 or slot9_1 == "NG008" and getProxy(CommanderProxy):getBoxes()[1]:getState() ~= CommanderBox.STATE_FINISHED or slot9_1 == "NG009" and table.getCount(getProxy(CommanderProxy):getData()) ~= 1 then
				pg.m02:sendNotification(GAME.STORY_UPDATE, {
					storyId = slot9_1
				})
				slot0()
			elseif slot9_1 == "ZHIHUIMIAO2" or slot9_1 == "ZHIHUIMIAO3" or slot9_1 == "ZHIHUIMIAO4" then
				pg.NewStoryMgr.GetInstance():Play(slot9_1, slot0, true)
			elseif slot9_1 == "NG0029" then
				if slot4_1 == "NG009" then
					slot4_0(slot9_1, {
						1
					}, slot0)
				else
					slot4_0(slot9_1, {
						2
					}, slot0)
				end
			else
				slot4_1 = slot9_1

				slot4_0(slot9_1, {}, slot0)
			end
		end)
	end

	seriesAsync(slot3)
end

slot0.PlayGuildAssaultFleet = function(slot0, slot1)
	slot0:PlayByGuideId("GNG001", {}, slot1)
end
