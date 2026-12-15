local slot0_0
slot0_0 = class("GuildProxy", import(".NetProxy"))
slot0_0.NEW_GUILD_ADDED = "GuildProxy:NEW_GUILD_ADDED"
slot0_0.GUILD_UPDATED = "GuildProxy:GUILD_UPDATED"
slot0_0.EXIT_GUILD = "GuildProxy:EXIT_GUILD"
slot0_0.REQUEST_ADDED = "GuildProxy:REQUEST_ADDED"
slot0_0.REQUEST_DELETED = "GuildProxy:REQUEST_DELETED"
slot0_0.NEW_MSG_ADDED = "GuildProxy:NEW_MSG_ADDED"
slot0_0.REQUEST_COUNT_UPDATED = "GuildProxy:REQUEST_COUNT_UPDATED"
slot0_0.LOG_ADDED = "GuildProxy:LOG_ADDED"
slot0_0.WEEKLYTASK_UPDATED = "GuildProxy:WEEKLYTASK_UPDATED"
slot0_0.SUPPLY_STARTED = "GuildProxy:SUPPLY_STARTED"
slot0_0.WEEKLYTASK_ADDED = "GuildProxy:WEEKLYTASK_ADDED"
slot0_0.DONATE_UPDTAE = "GuildProxy:DONATE_UPDTAE"
slot0_0.TECHNOLOGY_START = "GuildProxy:TECHNOLOGY_START"
slot0_0.TECHNOLOGY_STOP = "GuildProxy:TECHNOLOGY_STOP"
slot0_0.CAPITAL_UPDATED = "GuildProxy:CAPITAL_UPDATED"
slot0_0.GUILD_BATTLE_STARTED = "GuildProxy:GUILD_BATTLE_STARTED"
slot0_0.GUILD_BATTLE_CLOSED = "GuildProxy:GUILD_BATTLE_CLOSED"
slot0_0.ON_DELETED_MEMBER = "GuildProxy:ON_DELETED_MEMBER"
slot0_0.ON_ADDED_MEMBER = "GuildProxy:ON_ADDED_MEMBER"
slot0_0.BATTLE_BTN_FLAG_CHANGE = "GuildProxy:BATTLE_BTN_FLAG_CHANGE"
slot0_0.ON_EXIST_DELETED_MEMBER = "GuildProxy:ON_EXIST_DELETED_MEMBER"
slot0_0.ON_DONATE_LIST_UPDATED = "GuildProxy:ON_DONATE_LIST_UPDATED"

slot0_0.register = function(slot0_1)
	slot0_1:Init()
	slot0_1:on(60000, function (slot0)
		local slot1
		slot1 = Guild.New(slot0.guild)

		if slot1.id == 0 then
			slot0_1:exitGuild()
		elseif slot0_1.data == nil then
			slot0_1:addGuild(slot1)

			if not getProxy(GuildProxy).isGetChatMsg then
				slot0_1:sendNotification(GAME.GET_GUILD_CHAT_LIST)
			end

			slot0_1:sendNotification(GAME.GUILD_GET_USER_INFO)
			slot0_1:sendNotification(GAME.GUILD_GET_MY_ASSAULT_FLEET, {})
			slot0_1:sendNotification(GAME.GUILD_GET_ASSAULT_FLEET, {})
			slot0_1:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
				force = true
			})
			slot0_1:sendNotification(GAME.GUILD_GET_REQUEST_LIST, slot1.id)
		else
			slot0_1:updateGuild(slot1)
		end
	end)
	slot0_1:on(60009, function (slot0)
		slot0_1.requestCount = slot0.count

		slot0_1:sendNotification(slot0_0.REQUEST_COUNT_UPDATED, slot0.count)
	end)
	slot0_1:on(60030, function (slot0)
		local slot1
		slot1 = slot0_1:getData()

		if not slot1 then
			return
		end

		slot1:updateBaseInfo({
			base = slot0.guild
		})
		slot0_1:updateGuild(slot1)
	end)
	slot0_1:on(60031, function (slot0)
		local slot1, slot2, slot8, slot9
		slot1 = slot0_1:getData()

		if not slot1 then
			return
		end

		slot2 = false

		for slot6, slot7 in ipairs(slot0.member_list) do
			slot8 = GuildMember.New(slot7)

			if slot8.duty == 0 then
				slot9 = slot1:getMemberById(slot8.id):clone()

				slot1:deleteMember(slot8.id)
				slot0_1:sendNotification(GuildProxy.ON_DELETED_MEMBER, {
					member = slot9
				})

				slot2 = true
			elseif slot1.member[slot8.id] then
				slot1:updateMember(slot8)
			else
				slot1:addMember(slot8)
				slot0_1:sendNotification(GuildProxy.ON_ADDED_MEMBER, {
					member = slot8
				})
			end
		end

		for slot6, slot7 in ipairs(slot0.log_list) do
			slot8 = GuildLogInfo.New(slot7)

			slot1:addLog(slot8)
			slot0_1:sendNotification(slot0_0.LOG_ADDED, Clone(slot8))
		end

		slot1:setMemberCount(table.getCount(slot1.member or {}))
		slot0_1:updateGuild(slot1)

		if slot2 then
			slot0_1:sendNotification(GuildProxy.ON_EXIST_DELETED_MEMBER)
		end
	end)
	slot0_1:on(60032, function (slot0)
		local slot1
		slot1 = slot0_1:getData()

		if not slot1 then
			return
		end

		slot1:updateExp(slot0.exp)
		slot1:updateLevel(slot0.lv)
		slot0_1:updateGuild(slot1)
	end)
	slot0_1:on(60008, function (slot0)
		local slot2
		slot2 = slot0_1.data:warpChatInfo(slot0.chat)

		if slot2 then
			slot0_1:AddNewMsg(slot2)
		end
	end)
	slot0_1:on(62004, function (slot0)
		local slot1
		slot1 = slot0_1:getData()

		if not slot1 or not slot1:IsCompletion() then
			return
		end

		slot1:updateWeeklyTask(GuildTask.New(slot0.this_weekly_tasks))
		slot1:setWeeklyTaskFlag(0)
		slot0_1:updateGuild(slot1)
		slot0_1:sendNotification(slot0_0.WEEKLYTASK_ADDED)
	end)
	slot0_1:on(62005, function (slot0)
		local slot1
		slot1 = slot0_1:getData()

		if not slot1 or not slot1:IsCompletion() then
			return
		end

		slot1:startSupply(slot0.benefit_finish_time)
		slot1:consumeCapital(slot1:getSupplyConsume())
		slot0_1:updateGuild(slot1)
		slot0_1:sendNotification(slot0_0.CAPITAL_UPDATED)
		slot0_1:sendNotification(slot0_0.SUPPLY_STARTED)
	end)
	slot0_1:on(62018, function (slot0)
		local slot1, slot2, slot3
		slot1 = slot0_1:getData()

		if not slot1 or not slot1:IsCompletion() then
			return
		end

		slot2 = pg.guild_technology_template[slot0.id].group
		slot3 = slot1:getActiveTechnologyGroup()

		if slot3 then
			slot3:Stop()
		end

		slot1:getTechnologyGroupById(slot2):Start()
		slot1:UpdateTechCancelCnt()
		slot0_1:updateGuild(slot1)
		slot0_1:sendNotification(slot0_0.TECHNOLOGY_START)
	end)
	slot0_1:on(62019, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot11
		slot1 = slot0_1:getData()

		if not slot1 or not slot1:IsCompletion() then
			return
		end

		slot2 = GuildDonateTask.New({
			id = slot0.id
		})
		slot3 = slot0.has_capital == 1
		slot4 = slot0.has_tech_point == 1
		slot5 = slot0.user_id
		slot6 = getProxy(PlayerProxy):getRawData().id

		if slot3 then
			slot7 = slot2:getCapital()

			slot1:updateCapital(slot1:getCapital() + slot7)

			if slot6 == slot5 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_donate_addition_capital_tip", slot7))
			end
		end

		if slot4 then
			slot7 = slot1:getActiveTechnologyGroup()

			if slot7 then
				slot9 = slot2:getConfig("award_tech_exp")

				slot7:AddProgress(slot9)

				slot10 = slot7.pid

				if slot7.pid ~= slot10 and slot7:GuildMemberCntType() then
					slot11 = slot1:getTechnologyById(slot7.id)

					assert(slot11)
					slot11:Update(slot10, slot7)
				end

				if slot6 == slot5 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("guild_donate_addition_techpoint_tip", slot9))
				end
			end
		end

		if slot3 or slot4 then
			slot0_1:updateGuild(slot1)
			slot0_1:sendNotification(slot0_0.DONATE_UPDTAE)
		end

		if slot3 then
			slot0_1:sendNotification(slot0_0.CAPITAL_UPDATED)
		end

		if not slot3 and slot5 == slot6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_donate_capital_toplimit"))
		end

		if not slot4 and slot5 == slot6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_donate_techpoint_toplimit"))
		end
	end)
	slot0_1:on(62031, function (slot0)
		local slot1, slot2, slot3
		slot1 = slot0_1:getData()

		if not slot1 or not slot1:IsCompletion() then
			return
		end

		slot2 = {}

		for slot6, slot7 in ipairs(slot0.donate_tasks) do
			table.insert(slot2, GuildDonateTask.New({
				id = slot7
			}))
		end

		if slot1 then
			slot1.donateCount = 0

			slot1:updateDonateTasks(slot2)
			slot0_1:updateGuild(slot1)
			slot0_1:sendNotification(slot0_0.ON_DONATE_LIST_UPDATED)
		else
			slot3 = slot0_1:GetPublicGuild()

			if slot3 then
				slot3:ResetDonateCnt()
				slot3:UpdateDonateTasks(slot2)
				slot0_1:sendNotification(GAME.PUBLIC_GUILD_REFRESH_DONATE_LIST_DONE)
			end
		end
	end)
	slot0_1:on(61021, function (slot0)
		local slot1
		slot1 = getProxy(PlayerProxy):getData()
		slot0_1.refreshActivationEventTime = 0

		if slot0.user_id ~= slot1.id then
			slot0_1:sendNotification(slot0_0.GUILD_BATTLE_STARTED)
		end
	end)
end

slot0_0.timeCall = function(slot0_1)
	return {
		[ProxyRegister.DayCall] = function (slot0)
			local slot1, slot2, slot3
			slot1 = slot0_1:getRawData()

			if slot1 then
				slot1:ResetTechCancelCnt()

				slot2 = slot1:getWeeklyTask()

				if slot2 and slot2:isExpire() then
					getProxy(TaskProxy):deleteTaskById(slot2:GetPresonTaskId())

					slot1.weeklyTaskFlag = 0
				end

				slot3 = slot1:GetActiveEvent()

				if slot3 then
					slot3:GetBossMission():ResetDailyCnt()
				end

				if slot0 == 1 then
					slot1:ResetActiveEventCnt()
				end

				slot0_1:updateGuild(slot1)
			end

			if slot0_1:GetPublicGuild() then
				onDelayTick(function ()
					slot0_1:sendNotification(GAME.GET_PUBLIC_GUILD_USER_DATA, {
						flag = true
					})
				end, math.random(2, 5))
			end
		end
	}
end

slot0_0.AddPublicGuild = function(slot0, slot1)
	slot0.publicGuild = slot1
end

slot0_0.GetPublicGuild = function(slot0)
	return slot0.publicGuild
end

slot0_0.Init = function(slot0)
	slot0.data = nil
	slot0.chatMsgs = {}
	slot0.bossRanks = {}
	slot0.isGetChatMsg = false
	slot0.refreshActivationEventTime = 0
	slot0.nextRequestBattleRankTime = 0
	slot0.refreshBossTime = 0
	slot0.bossRankUpdateTime = 0
	slot0.isFetchAssaultFleet = false
	slot0.battleRanks = {}
	slot0.ranks = {}
	slot0.requests = nil
	slot0.rankUpdateTime = 0
	slot0.requestReportTime = 0
	slot0.newChatMsgCnt = 0
	slot0.requestCount = 0
	slot0.cdTime = {
		0,
		0
	}
end

slot0_0.AddNewMsg = function(slot0, slot1)
	slot0.newChatMsgCnt = slot0.newChatMsgCnt + 1

	slot0:addMsg(slot1)
	slot0:sendNotification(slot0_0.NEW_MSG_ADDED, slot1)
end

slot0_0.ResetRequestCount = function(slot0)
	slot0.requestCount = 0
end

slot0_0.UpdatePosCdTime = function(slot0, slot1, slot2)
	slot0.cdTime[slot1] = slot2
end

slot0_0.GetNextCanFormationTime = function(slot0, slot1)
	return (slot0.cdTime[slot1] or 0) + pg.guildset.operation_assault_team_cd.key_value
end

slot0_0.CanFormationPos = function(slot0, slot1)
	return slot0:GetNextCanFormationTime(slot1) <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.ClearNewChatMsgCnt = function(slot0)
	slot0.newChatMsgCnt = 0
end

slot0_0.GetNewChatMsgCnt = function(slot0)
	return slot0.newChatMsgCnt
end

slot0_0.setRequestList = function(slot0, slot1)
	slot0.requests = slot1
end

slot0_0.addGuild = function(slot0, slot1)
	assert(isa(slot1, Guild), "guild should instance of Guild")

	slot0.data = slot1

	slot0:sendNotification(slot0_0.NEW_GUILD_ADDED, Clone(slot1))
end

slot0_0.updateGuild = function(slot0, slot1)
	assert(isa(slot1, Guild), "guild should instance of Guild")

	slot0.data = slot1

	slot0:sendNotification(slot0_0.GUILD_UPDATED, Clone(slot1))
end

slot0_0.exitGuild = function(slot0)
	slot0:Init()
	slot0:sendNotification(slot0_0.EXIT_GUILD)
	pg.ShipFlagMgr.GetInstance():ClearShipsFlag("inGuildEvent")
	pg.ShipFlagMgr.GetInstance():ClearShipsFlag("inGuildBossEvent")
end

slot0_0.getRequests = function(slot0)
	return slot0.requests
end

slot0_0.getSortRequest = function(slot0)
	local slot1
	if not slot0.requests then
		return nil
	end

	slot1 = {}

	for slot5, slot6 in pairs(slot0.requests) do
		table.insert(slot1, slot6)
	end

	return slot1
end

slot0_0.deleteRequest = function(slot0, slot1)
	if not slot0.requests then
		return
	end

	slot0.requests[slot1] = nil

	slot0:sendNotification(slot0_0.REQUEST_DELETED, slot1)
end

slot0_0.addMsg = function(slot0, slot1)
	table.insert(slot0.chatMsgs, slot1)

	if GuildConst.CHAT_LOG_MAX_COUNT < #slot0.chatMsgs then
		table.remove(slot0.chatMsgs, 1)
	end
end

slot0_0.getChatMsgs = function(slot0)
	return slot0.chatMsgs
end

slot0_0.GetMessagesByUniqueId = function(slot0, slot1_1)
	return _.select(slot0.chatMsgs, function (slot0)
		return slot0.uniqueId == slot1_1
	end)
end

slot0_0.UpdateMsg = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.chatMsgs) do
		if slot6:IsSame(slot1.uniqueId) then
			slot0.data[slot5] = slot1
		end
	end
end

slot0_0.ShouldFetchActivationEvent = function(slot0)
	return slot0.refreshActivationEventTime < pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.AddFetchActivationEventCDTime = function(slot0)
	slot0.refreshActivationEventTime = GuildConst.REFRESH_ACTIVATION_EVENT_TIME + pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.AddActivationEventTimer = function(slot0, slot1)
end

slot0_0.RemoveActivationEventTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.remove = function(slot0)
	slot0:RemoveActivationEventTimer()
end

slot0_0.SetRank = function(slot0, slot1, slot2)
	slot0.ranks[slot1] = slot2
	slot0["rankTimer" .. slot1] = pg.TimeMgr.GetInstance():GetServerTime() + 1800
end

slot0_0.GetRanks = function(slot0)
	return slot0.ranks
end

slot0_0.ShouldRefreshRank = function(slot0, slot1)
	if not slot0["rankTimer" .. slot1] or slot0["rankTimer" .. slot1] <= pg.TimeMgr.GetInstance():GetServerTime() then
		return true
	end

	return false
end

slot0_0.SetReports = function(slot0, slot1)
	slot0.reports = slot1
end

slot0_0.GetReports = function(slot0)
	return slot0.reports or {}
end

slot0_0.GetReportById = function(slot0, slot1)
	return slot0.reports[slot1]
end

slot0_0.AddReport = function(slot0, slot1)
	if not slot0.reports then
		slot0.reports = {}
	end

	slot0.reports[slot1.id] = slot1
end

slot0_0.GetMaxReportId = function(slot0)
	local slot2
	slot2 = 0

	for slot6, slot7 in pairs(slot0:GetReports()) do
		if slot2 < slot7.id then
			slot2 = slot7.id
		end
	end

	return slot2
end

slot0_0.AnyRepoerCanGet = function(slot0)
	return #slot0:GetCanGetReports() > 0
end

slot0_0.GetCanGetReports = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in pairs(slot0:GetReports()) do
		if slot7:CanSubmit() then
			table.insert(slot1, slot7.id)
		end
	end

	return slot1
end

slot0_0.ShouldRequestReport = function(slot0_1)
	local slot1, slot2
	if not slot0_1.requestReportTime then
		slot0_1.requestReportTime = 0
	end

	slot1 = function()
		local slot1
		slot1 = slot0_1:getRawData():GetActiveEvent()

		if slot1 and slot1:GetMissionFinishCnt() > 0 then
			return true
		end

		return false
	end

	slot2 = pg.TimeMgr.GetInstance():GetServerTime()

	if not slot0_1.reports and slot1() or slot0_1.requestReportTime < slot2 then
		slot0_1.requestReportTime = slot2 + GuildConst.REQUEST_REPORT_CD

		return true
	end

	return false
end

slot0_0.ShouldRequestForamtion = function(slot0)
	local slot1
	if not slot0.requestFormationTime then
		slot0.requestFormationTime = 0
	end

	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot0.requestFormationTime < slot1 then
		slot0.requestFormationTime = slot1 + GuildConst.REQUEST_FORMATION_CD

		return true
	end

	return false
end

slot0_0.GetRecommendShipsForMission = function(slot0, slot1)
	local slot2, slot5, slot11, slot12
	if slot1:IsEliteType() then
		return slot0:GetRecommendShipsForEliteMission(slot1)
	else
		local slot6_1, slot7_1
		slot2 = {}
		slot5 = {}

		for slot9, slot10_1 in pairs(getProxy(BayProxy):getRawData()) do
			table.insert(slot5, {
				id = slot10_1.id,
				power = slot10_1:getShipCombatPower(),
				nation = slot10_1:getNation(),
				type = slot10_1:getShipType(),
				level = slot10_1.level,
				tagList = slot10_1:getConfig("tag_list"),
				configId = slot10_1.configId,
				attrs = slot10_1:getProperties(),
				isActivityNpc = function ()
					return slot10_1:isActivityNpc()
				end
			})
		end

		slot6_1 = slot1:GetRecommendShipNation()
		slot7_1 = slot1:GetRecommendShipTypes()
		slot11 = {
			function (slot0)
				return table.contains(slot6_1, slot0.nation) and 0 or 1
			end,
			function (slot0)
				return table.contains(slot7_1, slot0.type) and 0 or 1
			end,
			function (slot0)
				return -slot0.level
			end
		}

		slot12 = function(slot0)
			return -slot0.power
		end

		slot11[4] = slot12

		table.sort(slot5, CompareFuncs(slot11))

		for slot11, slot12 in ipairs(slot5) do
			if GuildEventMediator.OnCheckMissionShip(slot1.id, slot2, slot12) then
				table.insert(slot2, slot12.id)
			end

			if #slot2 == 4 then
				break
			end
		end

		return slot2
	end
end

slot0_0.GetRecommendShipsForEliteMission = function(slot0, slot1_1)
	local slot5, slot6, slot7, slot8, slot10, slot11, slot13, slot2_1, slot9_1
	assert(slot1_1:IsEliteType())

	slot2_1 = {}
	slot5 = {}
	slot6 = {}
	slot7 = {}

	for slot11, slot12_1 in pairs(getProxy(BayProxy):getRawData()) do
		slot13 = {
			id = slot12_1.id,
			power = slot12_1:getShipCombatPower(),
			nation = slot12_1:getNation(),
			type = slot12_1:getShipType(),
			level = slot12_1.level,
			tagList = slot12_1:getConfig("tag_list"),
			configId = slot12_1.configId,
			attrs = slot12_1:getProperties(),
			isActivityNpc = function ()
				return slot12_1:isActivityNpc()
			end
		}

		if slot1_1:SameSquadron(slot13) then
			table.insert(slot6, slot13)
		else
			table.insert(slot7, slot13)
		end
	end

	slot8 = function(slot0)
		if slot0 and not table.contains(slot2_1, slot0.id) and GuildEventMediator.OnCheckMissionShip(slot1_1.id, slot2_1, slot0) then
			table.insert(slot2_1, slot0.id)
		end
	end

	slot9_1 = slot1_1:GetEffectAttr()
	slot10 = CompareFuncs({
		function (slot0)
			return slot1_1:MatchAttr(slot0) and 0 or 1
		end,
		function (slot0)
			return slot1_1:MatchNation(slot0) and 0 or 1
		end,
		function (slot0)
			return slot1_1:MatchShipType(slot0) and 0 or 1
		end,
		function (slot0)
			return -(slot0.attrs[slot9_1] or 0)
		end,
		function (slot0)
			return -slot0.level
		end,
		function (slot0)
			return -slot0.power
		end
	})
	slot11 = slot1_1:GetSquadronTargetCnt()

	if #slot6 > 0 and slot11 > 0 then
		table.sort(slot6, slot10)

		for slot15 = 1, slot11 do
			slot8(slot6[slot15])
		end
	end

	if #slot2_1 < 4 and #slot7 > 0 then
		table.sort(slot7, slot10)

		for slot15 = 1, #slot7 do
			if #slot2_1 == 4 then
				break
			end

			slot8(slot7[slot15])
		end
	end

	if #slot2_1 < 4 and slot11 > 0 and slot11 < #slot6 then
		for slot15 = slot11 + 1, #slot6 do
			if #slot2_1 == 4 then
				break
			end

			slot8(slot6[slot15])
		end
	end

	return slot2_1
end

slot0_0.ShouldShowApplyTip = function(slot0)
	if slot0.data and GuildMember.IsAdministrator(slot0.data:getSelfDuty()) then
		if not slot0.requests then
			return slot0.requestCount > 0
		end

		return table.getCount(slot0.requests) + slot0.requestCount > 0
	end

	return false
end

slot0_0.ShouldShowBattleTip = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot1_1
	slot1_1 = slot0:getData()
	slot2 = false

	slot3 = function(slot0)
		local slot1, slot2
		if slot0 and slot0:IsParticipant() then
			slot2 = slot0
			slot1 = slot0.GetBossMission(slot2)

			return slot1 and slot1:IsActive() and slot1:CanEnterBattle()
		end

		return false
	end

	slot4 = function()
		local slot5
		for slot3, slot4 in ipairs(pg.guild_operation_template.all) do
			slot5 = pg.guild_operation_template[slot4]

			if slot5.unlock_guild_level <= slot1_1.level and slot5.consume <= slot1_1:getCapital() then
				return true
			end
		end

		return false
	end

	if slot1_1 then
		slot5 = slot1_1:GetActiveEvent()
		slot6 = GuildMember.IsAdministrator(slot1_1:getSelfDuty()) and slot1_1:ShouldTipActiveEvent()
		slot2 = slot0:ShouldShowMainTip() or not slot5 and slot6 and slot4() or slot5 and not slot0:GetBattleBtnRecord()

		if slot5 and not slot2 then
			slot7 = slot5:IsParticipant()
			slot2 = slot7 and slot5:AnyMissionCanFormation() or slot3(slot5) or not slot7 and not slot5:IsLimitedJoin()
		end
	end

	return slot2
end

slot0_0.SetBattleBtnRecord = function(slot0)
	local slot2
	if not slot0:GetBattleBtnRecord() then
		slot2 = slot0:getRawData()

		if slot2 and slot2:GetActiveEvent() then
			PlayerPrefs.SetInt("guild_battle_btn_flag" .. getProxy(PlayerProxy):getRawData().id, 1)
			PlayerPrefs.Save()
			slot0:sendNotification(slot0_0.BATTLE_BTN_FLAG_CHANGE)
		end
	end
end

slot0_0.GetBattleBtnRecord = function(slot0)
	return PlayerPrefs.GetInt("guild_battle_btn_flag" .. getProxy(PlayerProxy):getRawData().id, 0) > 0
end

slot0_0.ShouldShowMainTip = function(slot0_1)
	local slot3
	slot3 = slot0_1.reports or {}

	return _.any(slot3, function (slot0)
		return slot0:CanSubmit()
	end) and not (function ()
		return slot0_1.data:getMemberById(getProxy(PlayerProxy):getRawData().id):IsRecruit()
	end)()
end

slot0_0.ShouldShowTip = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = slot0:getData()

	if slot2 then
		table.insert(slot1, slot2:ShouldShowDonateTip())
		table.insert(slot1, slot0:ShouldShowApplyTip())
		table.insert(slot1, slot2:ShouldWeeklyTaskTip())
		table.insert(slot1, slot2:ShouldShowSupplyTip())
		table.insert(slot1, slot2:ShouldShowTechTip())

		if not LOCK_GUILD_BATTLE then
			table.insert(slot1, slot0:ShouldShowBattleTip())
		end
	end

	return #slot1 > 0 and _.any(slot1, function (slot0)
		return slot0 == true
	end)
end

slot0_0.SetRefreshBossTime = function(slot0, slot1)
	slot0.refreshBossTime = slot1 + GuildConst.REFRESH_BOSS_TIME
end

slot0_0.ShouldRefreshBoss = function(slot0)
	local slot1, slot3
	slot1 = slot0:getRawData():GetActiveEvent()

	if slot1 then
		slot3 = slot1
		slot2 = not slot1.IsExpired(slot3)
	end

	return slot2 and slot0.refreshBossTime <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.ResetRefreshBossTime = function(slot0)
	slot0.refreshBossTime = 0
end

slot0_0.ShouldRefreshBossRank = function(slot0)
	local slot2, slot3
	slot2 = pg.TimeMgr.GetInstance()
	slot3 = slot2
	slot2 = slot2.GetServerTime(slot3)

	return slot0:getRawData():GetActiveEvent() and GuildConst.REFRESH_MISSION_BOSS_RANK_TIME <= slot2 - slot0.bossRankUpdateTime
end

slot0_0.UpdateBossRank = function(slot0, slot1)
	slot0.bossRanks = slot1
end

slot0_0.GetBossRank = function(slot0)
	return slot0.bossRanks
end

slot0_0.ResetBossRankTime = function(slot0)
	slot0.rankUpdateTime = 0
end

slot0_0.UpdateBossRankRefreshTime = function(slot0, slot1)
	slot0.rankUpdateTime = slot1
end

slot0_0.GetAdditionGuild = function(slot0)
	if slot0.data == nil then
		return slot0.publicGuild
	else
		return slot0.data
	end
end

slot0_0.SetReportRankList = function(slot0, slot1, slot2)
	if not slot0.reportRankList then
		slot0.reportRankList = {}
	end

	slot0.reportRankList[slot1] = slot2
end

slot0_0.GetReportRankList = function(slot0, slot1)
	if slot0.reportRankList then
		return slot0.reportRankList[slot1]
	end

	return nil
end

return slot0_0
