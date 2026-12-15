local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
pg = pg or {}
slot0_0 = pg
slot0_0.PushNotificationMgr = singletonClass("PushNotificationMgr")
slot1_0 = slot0_0.PushNotificationMgr
slot1_0.PUSH_TYPE_EVENT = 1
slot1_0.PUSH_TYPE_GOLD = 2
slot1_0.PUSH_TYPE_OIL = 3
slot1_0.PUSH_TYPE_BACKYARD = 4
slot1_0.PUSH_TYPE_SCHOOL = 5
slot1_0.PUSH_TYPE_CLASS = 6
slot1_0.PUSH_TYPE_TECHNOLOGY = 7
slot1_0.PUSH_TYPE_BLUEPRINT = 8
slot1_0.PUSH_TYPE_COMMANDER = 9
slot1_0.PUSH_TYPE_GUILD_MISSION_FORMATION = 10
slot2_0 = {}
slot3_0 = false

slot1_0.Init = function(slot0)
	local slot6
	slot2_0 = {}

	for slot4, slot5 in ipairs(slot0_0.push_data_template.all) do
		slot6 = slot0_0.push_data_template[slot5]
		slot2_0[slot6.id] = PlayerPrefs.GetInt("push_setting_" .. slot6.id) == 0
	end

	slot3_0 = PlayerPrefs.GetInt("setting_ship_name") == 1
end

slot1_0.Reset = function(slot0)
	local slot6
	slot2_0 = {}

	for slot4, slot5 in ipairs(slot0_0.push_data_template.all) do
		slot6 = slot0_0.push_data_template[slot5]

		PlayerPrefs.SetInt("push_setting_" .. slot6.id, 0)

		slot2_0[slot6.id] = true
	end

	PlayerPrefs.SetInt("setting_ship_name", 0)

	slot3_0 = false
end

slot1_0.setSwitch = function(slot0, slot1, slot2)
	if not slot0_0.push_data_template[slot1] then
		return
	end

	slot2_0[slot1] = slot2

	PlayerPrefs.SetInt("push_setting_" .. slot1, slot2 and 0 or 1)
end

slot1_0.setSwitchShipName = function(slot0, slot1)
	slot3_0 = slot1

	PlayerPrefs.SetInt("setting_ship_name", slot1 and 1 or 0)
end

slot1_0.isEnabled = function(slot0, slot1)
	return slot2_0[slot1]
end

slot1_0.isEnableShipName = function(slot0)
	return slot3_0
end

slot4_0 = {}

slot1_0.Push = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot3 - slot0_0.TimeMgr.GetInstance():GetServerTime()

	slot0:log(slot1, slot2, os.time() + slot4)
	table.insert(slot4_0, {
		title = slot1,
		content = slot2,
		offsetSecond = slot4
	})
end

slot1_0.PushCache = function(slot0)
	for slot4, slot5 in ipairs(slot4_0) do
		YSNormalTool.NotificationTool.ScheduleNotification(slot4, slot5.title, slot5.content, slot5.offsetSecond * 1000, "ys_icon_notification")
	end
end

slot1_0.cancelAll = function(slot0)
	originalPrint("取消通知")
	YSNormalTool.NotificationTool.CancelAllNotification()

	slot4_0 = {}
end

slot1_0.PushAll = function(slot0)
	local slot1
	slot1 = getProxy(PlayerProxy)

	if slot1 and slot1:getInited() then
		if not PUSH_NOTIFICATION_TEST_TAG then
			slot0:cancelAll()
		end

		if slot2_0[slot1_0.PUSH_TYPE_EVENT] then
			slot0:PushEvent()
		end

		if slot2_0[slot1_0.PUSH_TYPE_GOLD] then
			slot0:PushGold()
		end

		if slot2_0[slot1_0.PUSH_TYPE_OIL] then
			slot0:PushOil()
		end

		if slot2_0[slot1_0.PUSH_TYPE_BACKYARD] then
			slot0:PushBackyard()
		end

		if slot2_0[slot1_0.PUSH_TYPE_SCHOOL] then
			slot0:PushSchool()
		end

		if slot2_0[slot1_0.PUSH_TYPE_TECHNOLOGY] then
			slot0:PushTechnlogy()
		end

		if slot2_0[slot1_0.PUSH_TYPE_BLUEPRINT] then
			slot0:PushBluePrint()
		end

		if slot2_0[slot1_0.PUSH_TYPE_COMMANDER] then
			slot0:PushCommander()
		end

		if slot2_0[slot1_0.PUSH_TYPE_GUILD_MISSION_FORMATION] then
			slot0:PushGuildMissionFormation()
		end

		slot0:PushCache()
	end
end

slot1_0.PushEvent = function(slot0)
	local slot2
	slot2 = slot0_0.push_data_template[slot0.PUSH_TYPE_EVENT]

	for slot6, slot7 in ipairs(getProxy(EventProxy):getActiveEvents()) do
		slot0:Push(slot2.title, string.gsub(slot2.content, "$1", slot7.template.title), slot7.finishTime)
	end
end

slot1_0.PushGold = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot1 = getProxy(NavalAcademyProxy):GetGoldVO()
	slot2 = slot1:bindConfigTable()
	slot3 = slot1:GetLevel()
	slot4 = slot2[slot3].store
	slot5 = slot2[slot3].production
	slot6 = slot2[slot3].hour_time
	slot7 = getProxy(PlayerProxy).data
	slot8 = slot7.resUpdateTm
	slot9 = slot7.goldField

	if slot9 < slot4 then
		slot10 = slot8 + (slot4 - slot9) / slot5 * 60 * 60 / 3

		if slot0_0.TimeMgr.GetInstance():GetServerTime() < slot10 then
			slot11 = slot0_0.push_data_template[slot0.PUSH_TYPE_GOLD]

			slot0:Push(slot11.title, slot11.content, slot10)
		end
	end
end

slot1_0.PushOil = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot1 = getProxy(NavalAcademyProxy):GetOilVO()
	slot2 = slot1:bindConfigTable()
	slot3 = slot1:GetLevel()
	slot4 = slot2[slot3].store
	slot5 = slot2[slot3].production
	slot6 = slot2[slot3].hour_time
	slot7 = getProxy(PlayerProxy).data
	slot8 = slot7.resUpdateTm
	slot9 = slot7.oilField

	if slot9 < slot4 then
		slot10 = slot8 + (slot4 - slot9) / slot5 * 60 * 60 / 3

		if slot0_0.TimeMgr.GetInstance():GetServerTime() < slot10 then
			slot11 = slot0_0.push_data_template[slot0.PUSH_TYPE_OIL]

			slot0:Push(slot11.title, slot11.content, slot10)
		end
	end
end

slot1_0.PushBackyard = function(slot0)
	local slot2, slot3
	slot2 = getProxy(DormProxy):getRawData():getFoodLeftTime()

	if slot0_0.TimeMgr.GetInstance():GetServerTime() < slot2 then
		slot3 = slot0_0.push_data_template[slot0.PUSH_TYPE_BACKYARD]

		slot0:Push(slot3.title, slot3.content, slot2)
	end
end

slot1_0.PushSchool = function(slot0)
	local slot2, slot4, slot10, slot12
	slot2 = slot0_0.push_data_template[slot0.PUSH_TYPE_SCHOOL]
	slot4 = getProxy(BayProxy):getData()

	for slot8, slot9 in ipairs(getProxy(NavalAcademyProxy):getStudents()) do
		if slot0_0.TimeMgr.GetInstance():GetServerTime() < slot9.finishTime then
			slot10 = slot4[slot9.shipId]
			slot12 = slot10.skills[slot9:getSkillId(slot10)]

			slot0:Push(slot2.title, string.gsub(string.gsub(slot2.content, "$1", slot10:getName()), "$2", getSkillName(slot9:getSkillId(slot10))), slot9.finishTime)
		end
	end
end

slot1_0.PushTechnlogy = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0_0.push_data_template[slot1_0.PUSH_TYPE_TECHNOLOGY]
	slot2 = getProxy(TechnologyProxy)

	if slot1 and slot2 then
		slot3 = slot2:getPlanningTechnologys()

		if #slot3 > 0 and not slot3[#slot3]:isFinish() then
			slot0:Push(slot1.title, slot1.content, slot3[#slot3].time)
		end
	end
end

slot1_0.PushBluePrint = function(slot0)
	local slot1, slot2, slot3, slot4, slot11, slot13
	slot1 = slot0_0.push_data_template[slot1_0.PUSH_TYPE_BLUEPRINT]
	slot2 = getProxy(TechnologyProxy)
	slot3 = getProxy(TaskProxy)

	if slot1 and slot2 and slot3 then
		slot4 = slot2:getBuildingBluePrint()

		if slot4 then
			for slot9, slot10 in ipairs(slot4:getTaskIds()) do
				slot11 = slot4:getTaskOpenTimeStamp(slot10)

				if slot0_0.TimeMgr.GetInstance():GetServerTime() < slot11 then
					slot13 = slot3:isFinishPrevTasks(slot10)

					if not (slot3:getTaskById(slot10) or slot3:getFinishTaskById(slot10)) and slot13 then
						slot0:Push(slot1.title, string.gsub(slot1.content, "$1", slot4:getShipVO():getConfig("name")), slot11)
					end
				end
			end
		end
	end
end

slot1_0.PushCommander = function(slot0)
	local slot1, slot2
	slot1 = slot0_0.push_data_template[slot1_0.PUSH_TYPE_COMMANDER]
	slot2 = getProxy(CommanderProxy)

	if slot1 and slot2 then
		for slot7, slot8 in pairs(slot2:getBoxes()) do
			if slot8:getState() == CommanderBox.STATE_STARTING then
				slot0:Push(slot1.title, slot1.content, slot8.finishTime)

				break
			end
		end
	end
end

slot1_0.PushGuildMissionFormation = function(slot0)
	local slot1, slot2, slot3, slot4, slot6
	slot1 = getProxy(GuildProxy):getRawData()

	if not slot1 then
		return
	end

	slot2 = slot1:GetActiveEvent()

	if not slot2 or slot2 and not slot2:IsParticipant() then
		return
	end

	slot3 = slot2:GetUnlockMission()

	if not slot3 then
		return
	end

	slot4 = slot3:GetNextFormationTime()

	if slot4 <= slot0_0.TimeMgr.GetInstance():GetServerTime() then
		return
	end

	slot6 = slot0_0.push_data_template[slot1_0.PUSH_TYPE_GUILD_MISSION_FORMATION]

	slot0:Push(slot6.title, slot6.content, slot4)
end

slot1_0.log = function(slot0, slot1, slot2, slot3)
	originalPrint(slot0_0.TimeMgr.GetInstance():CTimeDescC(slot3), "-", slot1, " - ", slot2, " - ", slot3 - os.time(), "s后推送")
end
