return {
	LevelScene = {
		{
			id = "NG002",
			condition = function ()
				local slot0, slot1, slot2
				slot0 = getProxy(TaskProxy):getTaskById(10302)
				slot1 = getProxy(FleetProxy)
				slot2 = slot1
				slot1 = slot1.getFleetById(slot2, 11)

				return slot0 and slot0:isFinish() and not slot0:isReceive() and slot1:isEmpty()
			end,
			args = function (slot0)
				local slot3
				if getProxy(ChapterProxy):getActiveChapter() then
					slot0.switchToMap(slot0)
				end

				slot3 = getProxy(BayProxy)
				slot3 = _.any(slot3:getShips(), function (slot0)
					return slot0 and slot0.configId == 308031
				end) and {
					2
				}

				return slot3 or {
					2,
					1
				}
			end
		},
		{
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
					3
				}

				return slot5 or {
					2,
					3
				}
			end
		}
	},
	ChallengeMainScene = {
		{
			id = "NG0014",
			condition = function ()
				return true
			end,
			args = function ()
				return {}
			end
		}
	},
	InstagramLayer = {
		{
			id = "NG0018",
			condition = function ()
				return true
			end,
			args = function ()
				return {}
			end
		}
	},
	DockyardScene = {
		{
			id = "NG0019",
			condition = function (slot0)
				return slot0.contextData.mode == DockyardScene.MODE_DESTROY
			end,
			args = function ()
				return {}
			end
		}
	},
	GameHallScene = {
		{
			id = "NG0039",
			condition = function (slot0)
				return PLATFORM_CODE ~= PLATFORM_CHT
			end,
			args = function ()
				return {}
			end
		},
		{
			id = "NG0040",
			condition = function (slot0)
				return PLATFORM_CODE ~= PLATFORM_CHT
			end,
			args = function ()
				return {}
			end
		}
	}
}
