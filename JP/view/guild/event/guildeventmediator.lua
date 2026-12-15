local slot0_0
slot0_0 = class("GuildEventMediator", import("...base.ContextMediator"))
slot0_0.ON_ACTIVE_EVENT = "GuildEventMediator:ON_ACTIVE_EVENT"
slot0_0.ON_OPEN_REPORT = "GuildEventMediator:ON_OPEN_REPORT"
slot0_0.ON_GET_FORMATION = "GuildEventMediator:ON_GET_FORMATION"
slot0_0.UPDATE_FORMATION = "GuildEventMediator:UPDATE_FORMATION"
slot0_0.ON_SELECT_SHIP = "GuildEventMediator:ON_SELECT_SHIP"
slot0_0.ON_SELECT_MISSION_SHIP = "GuildEventMediator:ON_SELECT_MISSION_SHIP"
slot0_0.REFRESH_MISSION = "GuildEventMediator:REFRESH_MISSION"
slot0_0.JOIN_MISSION = "GuildEventMediator:JOIN_MISSION"
slot0_0.ON_GET_BOSS_INFO = "GuildEventMediator:ON_GET_BOSS_INFO"
slot0_0.ON_REFRESH_BOSS_RANK = "GuildEventMediator:ON_REFRESH_BOSS_RANK"
slot0_0.ON_UPDATE_NODE_ANIM_FLAG = "GuildEventMediator:ON_UPDATE_NODE_ANIM_FLAG"
slot0_0.ON_SELECT_BOSS_SHIP = "GuildEventMediator:ON_SELECT_BOSS_SHIP"
slot0_0.ON_UPDATE_BOSS_FLEET = "GuildEventMediator:ON_UPDATE_BOSS_FLEET"
slot0_0.ON_RECOMM_BOSS_BATTLE_SHIPS = "GuildEventMediator:ON_RECOMM_BOSS_BATTLE_SHIPS"
slot0_0.ON_GET_ALL_ASSULT_FLEET = "GuildEventMediator:ON_GET_ALL_ASSULT_FLEET"
slot0_0.ON_SELECT_COMMANDER = "GuildEventMediator:ON_SELECT_COMMANDER"
slot0_0.FORCE_REFRESH_MISSION = "GuildEventMediator:FORCE_REFRESH_MISSION"
slot0_0.ON_SAVE_FORMATION = "GuildEventMediator:ON_SAVE_FORMATION"
slot0_0.ON_JOIN_EVENT = "GuildEventMediator:ON_JOIN_EVENT"
slot0_0.ON_RECOMM_ASSULT_SHIP = "GuildEventMediator:ON_RECOMM_ASSULT_SHIP"
slot0_0.REFRESH_RECOMMAND_SHIPS = "GuildEventMediator:REFRESH_RECOMMAND_SHIPS"
slot0_0.ON_CLEAR_BOSS_FLEET_INVAILD_SHIP = "GuildEventMediator:ON_CLEAR_BOSS_FLEET_INVAILD_SHIP"
slot0_0.ON_CMD_SKILL = "GuildEventMediator:ON_CMD_SKILL"
slot0_0.COMMANDER_FORMATION_OP = "GuildEventMediator:COMMANDER_FORMATION_OP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.COMMANDER_FORMATION_OP, function (slot0, slot1)
		slot0_1:OnComanderOP(slot1)
	end)
	slot0_1:bind(slot0_0.ON_CMD_SKILL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				skill = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.REFRESH_RECOMMAND_SHIPS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REFRESH_ALL_ASSULT_SHIP_RECOMMAND_STATE, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_RECOMM_ASSULT_SHIP, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GUILD_RECOMMAND_ASSULT_SHIP, {
			shipId = slot1,
			cmd = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_JOIN_EVENT, function ()
		slot0_1:sendNotification(GAME.ON_GUILD_JOIN_EVENT)
	end)
	slot0_1:bind(slot0_0.ON_SELECT_COMMANDER, function (slot0, slot1, slot2, slot3)
		slot0_1:SelectBossBattleCommander(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.ON_GET_ALL_ASSULT_FLEET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUILD_GET_ASSAULT_FLEET, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_RECOMM_BOSS_BATTLE_SHIPS, function (slot0, slot1_2)
		slot0_1:sendNotification(GAME.GUILD_GET_ASSAULT_FLEET, {
			callback = function ()
				slot0_1:RecommShipsForBossBattle(slot1_2)
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_SAVE_FORMATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUILD_UPDATE_BOSS_FORMATION, {
			editFleet = slot0_1.contextData.editBossFleet,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_CLEAR_BOSS_FLEET_INVAILD_SHIP, function (slot0)
		slot0_1:sendNotification(GAME.GUILD_UPDATE_BOSS_FORMATION, {
			force = true,
			editFleet = slot0_1.contextData.editBossFleet
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_BOSS_FLEET, function (slot0)
		if not slot0_1.contextData.editBossFleet then
			slot0_1:StartBossBattle()
		else
			slot0_1.viewComponent:emit(slot0_0.ON_SAVE_FORMATION, function ()
				slot0_1:StartBossBattle()
			end)
		end
	end)
	slot0_1:bind(slot0_0.ON_SELECT_BOSS_SHIP, function (slot0, slot1_2, slot2_2, slot3_2)
		slot0_1:sendNotification(GAME.GUILD_GET_ASSAULT_FLEET, {
			callback = function ()
				slot0_1:SelectBossBattleShip(slot1_2, slot2_2, slot3_2)
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_NODE_ANIM_FLAG, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GUILD_UPDATE_NODE_ANIM_FLAG, {
			id = slot1,
			position = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_REFRESH_BOSS_RANK, function (slot0)
		slot0_1:sendNotification(GAME.GET_GUILD_BOSS_RANK, {})
	end)
	slot0_1:bind(slot0_0.ON_GET_BOSS_INFO, function (slot0)
		slot0_1:sendNotification(GAME.GUILD_GET_BOSS_INFO)
	end)
	slot0_1:bind(slot0_0.JOIN_MISSION, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GUILD_JOIN_MISSION, {
			id = slot1,
			shipIds = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_MISSION_SHIP, function (slot0, slot1_2, slot2_2, slot3_2)
		slot0_1.viewComponent:emit(slot0_0.ON_GET_FORMATION, function ()
			slot0_1:OnSelectMissionShips(slot1_2, slot2_2, slot3_2)
		end)
	end)
	slot0_1:bind(slot0_0.REFRESH_MISSION, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GUILD_REFRESH_MISSION, {
			force = false,
			id = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.FORCE_REFRESH_MISSION, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GUILD_REFRESH_MISSION, {
			force = true,
			id = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_SHIP, function (slot0, slot1, slot2, slot3)
		slot0_1:OnSelectShips(slot1, slot2, slot3)
	end)
	slot0_1:bind(slot0_0.ON_GET_FORMATION, function (slot0, slot1)
		local slot4
		slot4 = {}

		if getProxy(GuildProxy):getRawData():GetActiveEvent() then
			table.insert(slot4, function (slot0)
				slot0_1.viewComponent:emit(slot0_0.ON_GET_ALL_ASSULT_FLEET, slot0)
			end)
		end

		if not getProxy(GuildProxy).isFetchAssaultFleet then
			table.insert(slot4, function (slot0)
				slot0_1:sendNotification(GAME.GUILD_GET_MY_ASSAULT_FLEET, {
					callback = slot0
				})
			end)
		end

		seriesAsync(slot4, slot1)
	end)
	slot0_1:bind(slot0_0.UPDATE_FORMATION, function (slot0)
		if not slot0_1.contextData.editFleet then
			return
		end

		slot0_1:sendNotification(GAME.GUILD_UPDATE_MY_ASSAULT_FLEET, {
			fleet = slot0_1.contextData.editFleet
		})
	end)
	slot0_1:bind(slot0_0.ON_ACTIVE_EVENT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUILD_ACTIVE_EVENT, {
			eventId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_OPEN_REPORT, function (slot0)
		slot0_1:sendNotification(GAME.GUILD_OPEN_EVENT_REPORT)
	end)
	slot0_1.viewComponent:SetPlayer(getProxy(PlayerProxy):getRawData())
	slot0_1.viewComponent:SetGuild(getProxy(GuildProxy):getData())
end

slot0_0.StartBossBattle = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot10
	slot2 = getProxy(GuildProxy):getRawData():GetActiveEvent()

	if not slot2 or slot2 and slot2:IsExpired() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_battle_is_end"))

		return
	end

	slot3 = slot2:GetBossMission()

	if not slot3 then
		return
	end

	slot4 = slot3:GetMainFleet()
	slot5, slot6 = slot4:IsLegal()

	if not slot5 then
		pg.TipsMgr.GetInstance():ShowTips(slot6)

		return
	end

	slot7, slot8 = slot3:GetSubFleet():IsLegal()

	if not slot7 then
		pg.TipsMgr.GetInstance():ShowTips(slot8)

		return
	end

	slot10 = {}

	for slot14, slot15 in ipairs(slot4:GetDownloadResShips()) do
		PaintingGroupConst.AddPaintingNameWithFilteMap(slot10, slot15)
	end

	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = slot10,
		finishFunc = function ()
			slot0_1:sendNotification(GAME.BEGIN_STAGE, {
				system = SYSTEM_GUILD
			})
		end
	})
end

slot0_0.SelectBossBattleCommander = function(slot0_1, slot1, slot2_1, slot3)
	local slot5, slot8, slot9, slot6_1, slot7_1
	if not slot0_1.contextData.editBossFleet then
		slot0_1.contextData.editBossFleet = {}
	end

	slot5 = getProxy(GuildProxy):getData():GetActiveEvent()

	if not slot5 then
		return
	end

	slot6_1 = slot5:GetBossMission()

	if not slot0_1.contextData.editBossFleet[slot1] then
		slot0_1.contextData.editBossFleet[slot1] = Clone(slot6_1:GetFleetByIndex(slot1))
	end

	slot7_1 = slot0_1.contextData.editBossFleet[slot1]
	slot8 = slot7_1:getCommanders()
	slot9 = {}

	if slot3 then
		table.insert(slot9, slot3.id)
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
		maxCount = 1,
		mode = CommanderCatScene.MODE_SELECT,
		fleetType = CommanderCatScene.FLEET_TYPE_GUILDBOSS,
		activeCommander = slot3,
		ignoredIds = slot9,
		fleets = slot0_1.contextData.editBossFleet,
		onCommander = function (slot0)
			return true
		end,
		onSelected = function (slot0, slot1)
			slot0_1:OnDockSelectCommander(true, slot7_1, slot2_1, slot6_1, slot0, slot1)
		end,
		onQuit = function (slot0)
			slot7_1:RemoveCommander(slot2_1)
			slot0()
		end
	})
end

slot0_0.OnDockSelectCommander = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	local slot8, slot11, slot12, slot13, slot14, slot15
	slot8 = getProxy(CommanderProxy):getCommanderById(slot5[1])

	if not slot8 then
		slot6()

		return
	end

	slot9 = {}
	slot10 = {}
	slot11 = slot0.contextData.editBossFleet[GuildBossMission.SUB_FLEET_ID] or slot4:GetSubFleet()
	slot12 = slot0.contextData.editBossFleet[GuildBossMission.MAIN_FLEET_ID]
	slot12 = slot12 or slot4:GetMainFleet()
	slot14 = slot2
	slot13 = slot2.IsMainFleet(slot14)
	slot14 = slot13 and slot12 or slot11
	slot15 = slot14:getCommanders()
	slot10 = slot15

	if slot1 then
		for slot18, slot19 in pairs(slot10) do
			if slot3 ~= slot18 and slot19:isSameGroup(slot8.groupId) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("commander_can_not_select_same_group"))

				return
			end
		end
	end

	slot15 = slot13 and slot11 or slot12

	for slot19, slot20 in pairs(slot15:getCommanders()) do
		if slot20.id == slot8.id then
			slot0:SwopCommanderForBossBattle(slot4, slot8, slot3, slot19, slot14, slot15, slot6)

			return
		end
	end

	slot2:AddCommander(slot3, slot8)
	slot6()
end

slot0_0.SwopCommanderForBossBattle = function(slot0, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1)
	local slot10
	if not slot0.contextData.editBossFleet[slot6_1.id] then
		slot0.contextData.editBossFleet[slot6_1.id] = Clone(slot1:GetFleetByIndex(slot6_1.id))
		slot6_1 = slot0.contextData.editBossFleet[slot6_1.id]
	end

	slot10 = pg.MsgboxMgr.GetInstance()

	slot10:ShowMsgBox({
		content = i18n("comander_repalce_tip", slot5_1:GetName(), slot4_1 == 1 and i18n("commander_main_pos") or i18n("commander_assistant_pos")),
		onYes = function ()
			slot6_1:RemoveCommander(slot4_1)
			slot5_1:AddCommander(slot3_1, slot2_1)

			if slot7_1 then
				slot7_1()
			end
		end
	})
end

slot0_0.RecommShipsForBossBattle = function(slot0, slot1)
	local slot6, slot7, slot8, slot10, slot15, slot16, slot19, slot2_1, slot3_1, slot4_1, slot9_1, slot11_1, slot12_1, slot13_1, slot14_1
	if not slot0.contextData.editBossFleet then
		slot0.contextData.editBossFleet = {}
	end

	slot2_1 = {}
	slot3_1 = {}
	slot4_1 = {}
	slot6 = getProxy(PlayerProxy):getRawData()
	slot7 = getProxy(GuildProxy):getData():GetActiveEvent()

	if not slot7 then
		return
	end

	slot8 = slot7:GetBossMission()

	if not slot0.contextData.editBossFleet[slot1] then
		slot0.contextData.editBossFleet[slot1] = Clone(slot8:GetFleetByIndex(slot1))
	end

	slot9_1 = slot0.contextData.editBossFleet[slot1]

	slot9_1:RemoveAll()

	slot10 = function(slot0, slot1)
		if slot0 == TeamType.Main then
			table.insert(slot2_1, slot1)
		elseif slot0 == TeamType.Vanguard then
			table.insert(slot3_1, slot1)
		elseif slot0 == TeamType.Submarine then
			table.insert(slot4_1, slot1)
		end
	end

	slot11_1 = getProxy(BayProxy):getData()

	for slot15, slot16 in pairs(slot11_1) do
		if not pg.ShipFlagMgr.GetInstance():GetShipFlag(slot16.id, "inEvent") and not slot16:isActivityNpc() then
			slot16.id = GuildAssaultFleet.GetVirtualId(slot6.id, slot16.id)
			slot19 = slot16:getTeamType()

			slot10(slot19, {
				power = slot16:getShipCombatPower(),
				id = slot16.id
			})
		end
	end

	slot12_1 = 0
	slot13_1 = 0
	slot14_1 = 0

	slot15 = function(slot0, slot1)
		local slot2
		slot2 = GuildAssaultFleet.GetRealId(slot0)

		if not slot9_1:ExistSameKindShip(slot11_1[slot2]) then
			slot9_1:AddUserShip(GuildAssaultFleet.GetUserId(slot0), slot2)

			if slot1 == TeamType.Main then
				slot12_1 = slot12_1 + 1
			end

			if slot1 == TeamType.Vanguard then
				slot13_1 = slot13_1 + 1
			end

			if slot1 == TeamType.Submarine then
				slot14_1 = slot14_1 + 1
			end
		end
	end

	if slot9_1:IsMainFleet() then
		table.sort(slot2_1, function (slot0, slot1)
			return slot1.power < slot0.power
		end)
		table.sort(slot3_1, function (slot0, slot1)
			return slot1.power < slot0.power
		end)

		for slot19 = 1, #slot2_1 do
			if slot12_1 == 3 then
				break
			end

			slot15(slot2_1[slot19].id, TeamType.Main)
		end

		for slot19 = 1, #slot3_1 do
			if slot13_1 == 3 then
				break
			end

			slot15(slot3_1[slot19].id, TeamType.Vanguard)
		end
	else
		table.sort(slot4_1, function (slot0, slot1)
			return slot1.power < slot0.power
		end)

		for slot19 = 1, #slot4_1 do
			if slot14_1 == 3 then
				break
			end

			slot15(slot4_1[slot19].id, TeamType.Submarine)
		end
	end

	slot16 = slot0.viewComponent.missBossForamtionPage

	if slot16 and slot16:GetLoaded() then
		slot16:UpdateFleet(slot1)
	end
end

slot0_0.SelectBossBattleShip = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot13, slot15, slot19, slot20, slot9_1, slot10_1, slot11_1, slot12_1, slot16_1
	if not slot0_1.contextData.editBossFleet then
		slot0_1.contextData.editBossFleet = {}
	end

	slot4 = {}
	slot5 = getProxy(GuildProxy):getData()
	slot6 = slot5:GetActiveEvent()

	if not slot6 then
		return
	end

	slot7 = slot6:GetBossMission()
	slot8 = slot7:GetFleetByIndex(slot2_1)

	assert(slot8, slot2_1)

	slot9_1 = nil
	slot9_1 = (slot0_1.contextData.editBossFleet[slot2_1] or Clone(slot8)) and Clone(slot0_1.contextData.editBossFleet[slot2_1])
	slot10_1 = nil

	if slot3 then
		slot10_1 = slot9_1:RemoveUserShip(slot3.member.id, GuildAssaultFleet.GetRealId(slot3.ship.id))
	end

	slot11_1 = getProxy(PlayerProxy):getRawData()
	slot12_1 = 0

	if slot9_1:IsMainFleet() then
		slot13 = slot0_1.contextData.editBossFleet[GuildBossMission.SUB_FLEET_ID]
		slot13 = slot13 or slot7:GetFleetByIndex(GuildBossMission.SUB_FLEET_ID)
		slot12_1 = slot13:GetOtherMemberShipCnt(slot11_1.id)
	else
		slot13 = slot0_1.contextData.editBossFleet[GuildBossMission.MAIN_FLEET_ID]
		slot13 = slot13 or slot7:GetFleetByIndex(GuildBossMission.MAIN_FLEET_ID)
		slot12_1 = slot13:GetOtherMemberShipCnt(slot11_1.id)
	end

	slot13 = nil

	for slot17, slot18 in pairs(slot5.member) do
		slot19 = slot18:GetAssaultFleet()

		if slot11_1.id ~= slot18.id then
			for slot24, slot25 in pairs(slot19:GetShipList()) do
				if slot25:getTeamType() == slot1 then
					slot25.user = slot18

					table.insert(slot4, slot25)
				end
			end
		else
			slot13 = slot19
		end
	end

	for slot18, slot19 in pairs(getProxy(BayProxy):getData()) do
		slot19.user = slot11_1
		slot20 = slot13:GetShipByRealId(slot11_1.id, slot19.id)
		slot19.id = GuildAssaultFleet.GetVirtualId(slot11_1.id, slot19.id)

		if slot20 then
			slot19.guildRecommand = slot20.guildRecommand
		end

		table.insert(slot4, GuildAssaultShip.ConverteFromShip(slot19))
	end

	slot15 = {}

	if slot3 then
		table.insert(slot15, slot3.ship.id)
	end

	for slot19, slot20 in ipairs(slot9_1:GetShipIds()) do
		if slot20 then
			table.insert(slot15, GuildAssaultFleet.GetVirtualId(slot20.uid, slot20.id))
		end
	end

	slot16_1 = slot9_1:GetShips()

	slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
		selectedMin = 1,
		selectedMax = 1,
		quitTeam = slot3,
		ignoredIds = slot15,
		teamFilter = slot1,
		shipVOs = slot4,
		mode = DockyardScene.MODE_GUILD_BOSS,
		hideTagFlags = ShipStatus.TAG_HIDE_CHALLENGE,
		onShip = function (slot0_2, slot1, slot2)
			if slot9_1:GetOtherMemberShipCnt(slot11_1.id) + slot12_1 >= 3 and slot0_2.user.id ~= slot11_1.id then
				return false, i18n("guild_boss_formation_1")
			end

			if slot0_2.user.id ~= slot11_1.id and slot9_1:ExistUserShip(slot0_2.user.id) then
				return false, i18n("guild_boss_formation_2")
			end

			if _.any(slot16_1, function (slot0)
				return slot0.ship:isSameKind(slot0_2)
			end) then
				return false, i18n("guild_boss_formation_3")
			end

			if pg.ShipFlagMgr.GetInstance():GetShipFlag(GuildAssaultFleet.GetRealId(slot0_2.id), "inEvent") then
				return false, i18n("word_shipState_collect")
			end

			if slot0_2:isActivityNpc() then
				return false, i18n("common_npc_formation_tip")
			end

			return true
		end,
		onSelected = function (slot0, slot1)
			local slot2
			slot2 = slot0[1]

			if slot2 then
				slot9_1:AddUserShip(GuildAssaultFleet.GetUserId(slot2), GuildAssaultFleet.GetRealId(slot2), slot10_1)
			end

			slot0_1.contextData.editBossFleet[slot2_1] = slot9_1
		end
	})
end

slot0_0.OnSelectShips = function(slot0_1, slot1_1, slot2, slot3)
	local slot7, slot4_1, slot6_1
	slot4_1 = slot3:GetShipList()
	slot0_1.contextData.editFleet = Clone(slot3)
	slot6_1 = getProxy(BayProxy):getData()
	slot7 = {}

	if slot2 then
		table.insert(slot7, slot2.id)
	end

	slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
		selectedMin = 1,
		selectedMax = 1,
		ignoredIds = slot7,
		onShip = function (slot0, slot1, slot2)
			local slot8
			for slot6, slot7 in pairs(slot4_1) do
				slot8 = GuildAssaultFleet.GetRealId(slot7.id)

				if slot6 ~= slot1_1 and slot8 == slot0.id then
					return false, i18n("guild_fleet_exist_same_kind_ship")
				end
			end

			if slot0:isActivityNpc() then
				return false, i18n("common_npc_formation_tip")
			end

			return true
		end,
		onSelected = function (slot0, slot1)
			slot0_1.contextData.editFleet:InsertBayShip(slot1_1, slot6_1[slot0[1]])
		end
	})
end

slot0_0.OnCheckMissionShip = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot12, slot13, slot15, slot11_1
	slot3 = getProxy(GuildProxy):getData()
	slot4 = getProxy(PlayerProxy):getRawData().id
	slot5 = slot3:getMemberById(slot4)
	slot6 = slot5:GetAssaultFleet()
	slot7 = slot5:GetExternalAssaultFleet()
	slot8 = slot3:GetActiveEvent()
	slot9 = slot8:GetJoinShips()
	slot11_1 = getProxy(BayProxy):getData()
	slot12 = _.map(slot1, function (slot0)
		return slot11_1[slot0]
	end)

	if slot2_1:isActivityNpc() then
		return false, i18n("common_npc_formation_tip")
	end

	slot13 = slot8:GetMissionById(slot0)

	if _.any(slot13:GetMyShips(), function (slot0)
		return slot11_1[slot0] and slot11_1[slot0]:isSameKind(slot2_1)
	end) then
		return false, i18n("guild_event_exist_same_kind_ship")
	end

	if _.any(slot12, function (slot0)
		return slot0:isSameKind(slot2_1)
	end) then
		return false, i18n("guild_event_exist_same_kind_ship")
	end

	slot15 = GuildAssaultFleet.GetVirtualId(slot4, slot2_1.id)

	if slot6:ExistShip(slot15) then
		return false, i18n("guild_event_exist_assult_ship")
	end

	if slot7:ExistShip(slot15) then
		return false, i18n("guild_event_exist_assult_ship")
	end

	if _.any(slot9, function (slot0)
		return slot2_1.id == slot0
	end) then
		return false, i18n("guidl_event_ship_in_event")
	end

	return true
end

slot0_0.OnSelectMissionShips = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot8_1
	if not slot0_1.contextData.missionShips then
		slot0_1.contextData.missionShips = Clone(slot3_1)
	end

	slot4 = getProxy(GuildProxy):getData()
	slot8_1 = _.map(slot4:getMemberById(getProxy(PlayerProxy):getRawData().id):GetAssaultFleet():GetShipIds(), function (slot0)
		return GuildAssaultFleet.GetRealId(slot0)
	end)

	_.each(slot3_1, function (slot0)
		table.insert(slot8_1, slot0)
	end)
	_.each(slot4:GetActiveEvent():GetJoinShips(), function (slot0)
		table.insert(slot8_1, slot0)
	end)
	slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
		selectedMin = 1,
		selectedMax = 1,
		quitTeam = slot3_1[slot2_1],
		ignoredIds = slot8_1,
		onShip = function (slot0)
			return slot0_0.OnCheckMissionShip(slot1_1, slot3_1, slot0)
		end,
		onSelected = function (slot0, slot1)
			if slot3_1[slot2_1] then
				for slot5, slot6 in ipairs(slot0_1.contextData.missionShips) do
					if slot6 == slot3_1[slot2_1] then
						table.remove(slot0_1.contextData.missionShips, slot5)
					end
				end
			end

			table.insert(slot0_1.contextData.missionShips, slot0[1])
		end
	})
end

slot0_0.OnComanderOP = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot9, slot5_1
	slot2 = slot1.data

	if slot2.type == LevelUIConst.COMMANDER_OP_RENAME then
		slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB_NAME, {
			id = slot2.id,
			name = slot2.str,
			onFailed = slot2.onFailed
		})
	elseif slot2.type == LevelUIConst.COMMANDER_OP_RECORD_PREFAB then
		slot5_1 = slot2.fleet:getCommanders()

		slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB, {
			id = slot2.id,
			commanders = Clone(slot5_1)
		})
	else
		slot3 = slot2.id
		slot4 = slot2.fleet

		if not slot0_1.contextData.editBossFleet then
			slot0_1.contextData.editBossFleet = {}
		end

		if not slot0_1.contextData.editBossFleet[slot4.id] then
			slot0_1.contextData.editBossFleet[slot4.id] = Clone(slot4)
		end

		slot5_1 = slot0_1.contextData.editBossFleet[slot4.id]

		if slot2.type == LevelUIConst.COMMANDER_OP_USE_PREFAB then
			local slot6_1
			slot6_1 = getProxy(GuildProxy):getData():GetActiveEvent():GetBossMission()

			slot5_1:ClearCommanders()

			slot9 = {}

			for slot13_1, slot14_1 in pairs(getProxy(CommanderProxy):getPrefabFleetById(slot3):getCommander()) do
				table.insert(slot9, function (slot0)
					slot0_1:OnDockSelectCommander(false, slot5_1, slot13_1, slot6_1, {
						slot14_1.id
					}, slot0)
				end)
			end

			seriesAsync(slot9, function ()
				slot0_1.viewComponent:OnBossCommanderFormationChange()
			end)
		elseif slot2.type == LevelUIConst.COMMANDER_OP_REST_ALL then
			slot5_1:ClearCommanders()
			slot0_1.viewComponent:OnBossCommanderFormationChange()
		end
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GuildProxy.GUILD_UPDATED,
		GAME.GUILD_ACTIVE_EVENT_DONE,
		GuildProxy.GUILD_BATTLE_STARTED,
		GAME.GUILD_UPDATE_MY_ASSAULT_FLEET_DONE,
		GAME.GUILD_JOIN_MISSION_DONE,
		GAME.GUILD_REFRESH_MISSION_DONE,
		GAME.GUILD_GET_BOSS_INFO_DONE,
		GAME.GET_GUILD_BOSS_RANK_DONE,
		GAME.GUILD_UPDATE_NODE_ANIM_FLAG_DONE,
		GAME.GUILD_UPDATE_BOSS_FORMATION_DONE,
		GAME.GUILD_GET_ASSAULT_FLEET_DONE,
		GAME.GUILD_GET_MY_ASSAULT_FLEET_DONE,
		GAME.SUBMIT_GUILD_REPORT_DONE,
		GAME.ON_GUILD_JOIN_EVENT_DONE,
		GAME.GUILD_END_BATTLE,
		GuildProxy.ON_EXIST_DELETED_MEMBER,
		GAME.GUILD_RECOMMAND_ASSULT_SHIP_DONE,
		GAME.REFRESH_ALL_ASSULT_SHIP_RECOMMAND_STATE_DONE,
		TaskProxy.TASK_PROGRESS_UPDATE,
		GAME.SET_COMMANDER_PREFAB_NAME_DONE,
		GAME.SET_COMMANDER_PREFAB_DONE,
		GAME.ON_GUILD_EVENT_END
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot6
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:SetPlayer(slot3)
	elseif slot2 == GuildProxy.GUILD_UPDATED then
		slot0_1.viewComponent:UpdateGuild(slot3)
	elseif slot2 == GAME.GUILD_ACTIVE_EVENT_DONE then
		slot0_1:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
			force = true,
			callback = function ()
				slot0_1.viewComponent:EnterEvent()
			end
		})
	elseif slot2 == GAME.GUILD_UPDATE_MY_ASSAULT_FLEET_DONE then
		slot0_1.contextData.editFleet = nil

		slot0_1.viewComponent:OnMyAssultFleetFormationDone()
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_start_done"))
	elseif slot2 == GAME.GUILD_JOIN_MISSION_DONE then
		slot0_1.contextData.missionShips = nil

		slot0_1:sendNotification(GAME.GUILD_REFRESH_MISSION, {
			force = true,
			id = slot3.id
		})
		slot0_1.viewComponent:OnMissionFormationDone()
	elseif slot2 == GAME.GUILD_REFRESH_MISSION_DONE then
		slot0_1.viewComponent:RefreshMission(slot3.id)
	elseif slot2 == GAME.GUILD_GET_BOSS_INFO_DONE then
		slot0_1.viewComponent:RefreshBossMission()
	elseif slot2 == GAME.GET_GUILD_BOSS_RANK_DONE then
		slot0_1.viewComponent:OnBossRankUpdate()
	elseif slot2 == GAME.GUILD_UPDATE_NODE_ANIM_FLAG_DONE then
		slot0_1.viewComponent:RefreshMission(slot3.id)
	elseif slot2 == GAME.GUILD_UPDATE_BOSS_FORMATION_DONE then
		slot0_1.contextData.editBossFleet = nil

		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_fleet_update_done"))
		slot0_1.viewComponent:OnBossMissionFormationChanged()
	elseif slot2 == GAME.GUILD_GET_ASSAULT_FLEET_DONE then
		slot0_1.viewComponent:OnMemberAssultFleetUpdate()
	elseif slot2 == GAME.GUILD_GET_MY_ASSAULT_FLEET_DONE then
		slot0_1.viewComponent:OnMyAssultFleetUpdate()
	elseif slot2 == GAME.SUBMIT_GUILD_REPORT_DONE then
		slot0_1.viewComponent:OnReportUpdated()
	elseif slot2 == GuildProxy.GUILD_BATTLE_STARTED then
		slot5 = i18n("guild_event_start_tip1")

		if getProxy(GuildProxy):getRawData():IsAdministrator() and slot0_1.viewComponent.eventInfoPage and slot0_1.viewComponent.eventInfoPage:GetLoaded() and slot0_1.viewComponent.eventInfoPage:isShowing() then
			slot5 = i18n("guild_event_start_tip2")
		end

		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			hideNo = true,
			content = slot5,
			onYes = function ()
				slot0_1:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
					force = true,
					callback = function ()
						slot0_1.viewComponent:EnterEvent()
					end
				})
			end
		})
	elseif slot2 == GAME.ON_GUILD_JOIN_EVENT_DONE then
		slot0_1.viewComponent:EnterEvent()
	elseif slot2 == GAME.GUILD_END_BATTLE then
		slot0_1.viewComponent:EnterEvent()
	elseif slot2 == GuildProxy.ON_EXIST_DELETED_MEMBER then
		slot0_1.viewComponent:OnMemberDeleted()
	elseif slot2 == GAME.GUILD_RECOMMAND_ASSULT_SHIP_DONE then
		slot0_1.viewComponent:OnAssultShipBeRecommanded(slot3.shipId)
	elseif slot2 == GAME.REFRESH_ALL_ASSULT_SHIP_RECOMMAND_STATE_DONE then
		slot0_1.viewComponent:OnRefreshAllAssultShipRecommandState()
	elseif slot2 == TaskProxy.TASK_PROGRESS_UPDATE then
		pg.GuildMsgBoxMgr.GetInstance():NotificationForGuildEvent(slot3)
	elseif slot2 == GAME.SET_COMMANDER_PREFAB_NAME_DONE or slot2 == GAME.SET_COMMANDER_PREFAB_DONE then
		slot0_1.viewComponent:OnBossCommanderPrefabFormationChange()
	elseif slot2 == GAME.ON_GUILD_EVENT_END then
		slot0_1.viewComponent:OnEventEnd()
	end
end

return slot0_0
