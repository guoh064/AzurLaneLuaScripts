slot0 = class("WorldProxy", import(".NetProxy"))

slot0.register = function(slot0_1)
	WPool = BaseEntityPool.New()
	WBank = BaseEntityBank.New()

	slot0_1:BuildTestFunc()
	slot0_1:on(33114, function (slot0)
		slot0_1.isProtoLock = slot0.is_world_open == 0

		slot0_1:BuildWorld(World.TypeBase)

		slot0_1.world.baseShipIds = underscore.to_array(slot0.ship_id_list)
		slot0_1.world.baseCmdIds = underscore.to_array(slot0.cmd_id_list)

		slot0_1.world:UpdateProgress(slot0.progress)
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inWorld")
		slot0_1:sendNotification(GAME.WORLD_GET_BOSS)
	end)
	slot0_1:on(33105, function (slot0)
		local slot1, slot3
		slot1 = slot0_1.world:GetActiveMap()

		assert(slot1, "active map not exist.")
		slot0_1:UpdateMapAttachmentCells(slot1.id, slot0_1:NetBuildMapAttachmentCells(slot0.pos_list))

		slot3 = slot0_1:NetBuildFleetAttachUpdate(slot0.pos_list)

		slot0_1:ApplyFleetAttachUpdate(slot1.id, slot3)
		WPool:ReturnArray(slot3)
	end)
	slot0_1:on(33203, function (slot0)
		local slot1, slot7
		slot1 = slot0_1.world:GetTaskProxy()

		for slot5, slot6 in ipairs(slot0.update_list) do
			slot7 = WorldTask.New(slot6)

			if slot1:getTaskById(slot7.id) then
				slot1:updateTask(slot7)
			else
				slot1:addTask(slot7)
				slot0_1:sendNotification(GAME.WORLD_TRIGGER_TASK_DONE, {
					task = slot7
				})
			end
		end
	end)
	slot0_1:on(33204, function (slot0)
		local slot1
		slot1 = slot0_1.world:GetTaskProxy()

		for slot5, slot6 in ipairs(slot0.delete_list) do
			slot1:deleteTask(slot6)
		end
	end)
	slot0_1:on(33601, function (slot0)
		slot0_1:NetUpdateAchievements(slot0.target_list)
	end)
	slot0_1:on(34507, function (slot0)
		local slot1, slot2
		if slot0_1.world then
			slot1 = slot0_1.world:GetBossProxy()
			slot2 = WorldBoss.New()

			slot2:Setup(slot0.boss_info, Player.New(slot0.user_info))
			slot2:UpdateBossType(slot0.type)
			slot2:SetJoinTime(pg.TimeMgr.GetInstance():GetServerTime())

			if slot1.isSetup then
				slot1:ClearRank(slot2.id)
				slot1:UpdateCacheBoss(slot2)
			end

			if not slot1:IsSelfBoss(slot2) and slot0_1.world:IsSystemOpen(WorldConst.SystemWorldBoss) then
				pg.WorldBossTipMgr.GetInstance():Show(slot2)
			end
		end
	end)
	slot0_1:on(34508, function (slot0_2)
		local slot1_2
		slot1_2 = slot0_1.world:GetBossProxy()

		if slot1_2.isSetup then
			slot0_1:sendNotification(GAME.WORLD_GET_BOSS_RANK, {
				bossId = slot0_2.boss_id,
				callback = function ()
					slot1_2:updateBossHp(slot0_2.boss_id, slot0_2.hp)
				end
			})
		end
	end)
end

slot0.timeCall = function(slot0)
	return {
		[ProxyRegister.DayCall] = function (slot0)
			local slot1
			slot1 = nowWorld()

			if pg.TimeMgr.GetInstance():GetServerWeek() == 1 then
				slot1.staminaMgr.staminaExchangeTimes = 0
			end

			if slot1 then
				slot3 = slot1:GetBossProxy()

				slot3:increasePt()
				slot3:ClearSummonPtDailyAcc()
				slot3:ClearSummonPtOldAcc()
			end
		end
	}
end

slot0.remove = function(slot0)
	if slot0.world then
		slot0.world:GetBossProxy():Dispose()
	end

	removeWorld()
	WPool:Dispose()

	WPool = nil

	WBank:Dispose()

	WBank = nil
end

slot0.BuildTestFunc = function(slot0)
	world_skip_battle = PlayerPrefs.GetInt("world_skip_battle") or 0

	switch_world_skip_battle = function()
		if getProxy(PlayerProxy):getRawData():CheckIdentityFlag() then
			world_skip_battle = 1 - world_skip_battle

			PlayerPrefs.SetInt("world_skip_battle", world_skip_battle)
			PlayerPrefs.Save()
			pg.TipsMgr.GetInstance():ShowTips(world_skip_battle == 1 and "已开启大世界战斗跳略" or "已关闭大世界战斗跳略")
		end
	end

	if IsUnityEditor then
		display_world_debug_panel = function()
			local slot0
			slot0 = pg.m02:retrieveMediator(WorldMediator.__cname)

			if slot0 then
				slot0.viewComponent:ShowSubView("DebugPanel")
			end
		end

		slot1 = pg.UIMgr.GetInstance()

		slot1:AddWorldTestButton("WorldDebug", function ()
			WorldConst.Debug = true
		end)
	end
end

slot0.BuildWorld = function(slot0, slot1, slot2)
	slot0.world = World.New(slot1, slot0.world and slot0.world:Dispose(tobool(slot2)))

	pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inWorld")
end

slot0.NetFullUpdate = function(slot0, slot1)
	slot0.isProtoLock = slot1.is_world_open == 0

	slot0:NetUpdateWorld(slot1.world, slot1.global_flag_list, slot1.camp)
	slot0:NetUpdateWorldDefaultFleets(slot1.fleet_list)
	slot0:NetUpdateWorldAchievements(slot1.target_list, slot1.target_fetch_list)
	slot0:NetUpdateWorldCountInfo(slot1.count_info)
	slot0:NetUpdateWorldMapPressing(slot1.clean_chapter)
	slot0:NetUpdateWorldPressingAward(slot1.chapter_award)
	slot0:NetUpdateWorldShopGoods(slot1.out_shop_buy_list)
	slot0:NetUpdateWorldPortShopMark(slot1.port_list, slot1.new_flag_port_list)
end

slot0.NetUpdateWorld = function(slot0, slot1_1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot4_1
	slot4_1 = slot0.world

	slot4_1:SetRealm(slot3)

	slot4_1.activateTime = slot1_1.time
	slot4_1.expiredTime = slot1_1.last_change_group_timestamp
	slot4_1.roundIndex = slot1_1.round
	slot4_1.submarineSupport = slot1_1.submarine_state == 1

	slot4_1.staminaMgr:Setup({
		slot1_1.action_power,
		slot1_1.action_power_extra,
		slot1_1.last_recover_timestamp,
		slot1_1.action_power_fetch_count
	})

	slot4_1.gobalFlag = underscore.map(slot2, function (slot0)
		return slot0 > 0
	end)
	slot5 = slot4_1:GetAtlas()

	slot5:SetCostMapList(underscore.to_array(slot1_1.chapter_list))
	slot5:SetSairenEntranceList(underscore.to_array(slot1_1.sairen_chapter))
	slot5:SetDelegatedMarkList(underscore.to_array(slot1_1.random_map_id_list_by_auto))
	slot5:InitWorldNShopGoods(slot1_1.goods_list)
	slot4_1:SetFleets(slot0:NetBuildMapFleetList(slot1_1.group_list))

	slot6 = slot1_1.map_id > 0 and _.detect(slot1_1.chapter_list, function (slot0)
		return slot0.random_id == slot1_1.map_id
	end)

	assert(slot1_1.map_id > 0 == tobool(slot6), "error active map info:" .. slot1_1.map_id)

	if slot6 then
		slot7 = slot1_1.enter_map_id
		slot8 = slot6.random_id
		slot9 = slot6.template_id
		slot10 = slot4_1:GetEntrance(slot7)
		slot11 = slot4_1:GetMap(slot8)

		assert(slot10, "entrance not exist: " .. slot7)
		assert(slot11, "map not exist: " .. slot8)
		assert(pg.world_chapter_template[slot9], "world_chapter_template not exist: " .. slot9)
		assert(#slot1_1.group_list > 0, "amount of group_list is not enough.")
		slot10:UpdateActive(true)
		slot11:UpdateGridId(slot9)

		slot11.findex = table.indexof(slot4_1.fleets, slot4_1:GetFleet(slot1_1.group_list[1].id))

		slot11:BindFleets(slot4_1.fleets)
		slot11:UpdateActive(true)
	end

	slot7 = slot4_1:GetInventoryProxy()

	slot7:Setup(slot1_1.item_list)

	slot8 = slot4_1:GetTaskProxy()

	slot8:Setup(slot1_1.task_list)

	slot8.taskFinishCount = slot1_1.task_finish_count

	_.each(slot1_1.cd_list, function (slot0)
		slot4_1.cdTimeList[slot0.id] = slot0.time
	end)
	_.each(slot1_1.buff_list, function (slot0)
		slot4_1.globalBuffDic[slot0.id] = WorldBuff.New()

		slot4_1.globalBuffDic[slot0.id]:Setup({
			id = slot0.id,
			floor = slot0.stack
		})
	end)
	underscore.each(slot1_1.month_boss, function (slot0)
		slot4_1.lowestHP[slot0.key] = slot0.value
	end)
end

slot0.NetUpdateWorldDefaultFleets = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	_.each(slot1, function (slot0)
		local slot1
		slot1 = WorldBaseFleet.New()

		slot1:Setup(slot0)
		table.insert(slot2_1, slot1)
	end)
	table.sort(slot2_1, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0.world:SetDefaultFleets(slot2_1)
end

slot0.NetUpdateWorldAchievements = function(slot0_1, slot1, slot2)
	slot0_1.world.achievements = {}

	slot0_1:NetUpdateAchievements(slot1)

	slot0_1.world.achieveEntranceStar = {}

	_.each(slot2, function (slot0)
		for slot4, slot5 in ipairs(slot0.star_list) do
			slot0_1.world:SetAchieveSuccess(slot0.id, slot5)
		end
	end)
end

slot0.NetUpdateWorldCountInfo = function(slot0, slot1)
	slot0.world.stepCount = slot1.step_count
	slot0.world.treasureCount = slot1.treasure_count
	slot0.world.activateCount = slot1.activate_count

	slot0.world:GetCollectionProxy():Setup(slot1.collection_list)
	slot0.world:UpdateProgress(slot1.task_progress)
end

slot0.NetUpdateActiveMap = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = slot0.world:GetActiveEntrance()
	slot5 = slot0.world:GetActiveMap()

	if slot5:NeedClear() and slot4.becomeSairen and slot4:GetSairenMapId() == slot5.id then
		slot0.world:GetAtlas():RemoveSairenEntrance(slot4)
	end

	slot6 = slot0.world:GetEntrance(slot1)

	assert(slot6, "entrance not exist: " .. slot1)

	if slot4.id ~= slot6.id then
		slot4:UpdateActive(false)
		slot6:UpdateActive(true)
	end

	slot7 = slot0.world:GetMap(slot2)

	assert(slot7, "map not exist: " .. slot2)

	if slot5.id ~= slot7.id then
		slot5:UpdateActive(false)
		slot5:RemoveFleetsCarries()
		slot5:UnbindFleets()

		slot7.findex = slot5.findex
		slot5.findex = nil

		slot7:UpdateGridId(slot3)
		slot7:BindFleets(slot0.world.fleets)
		slot7:UpdateActive(true)
	end

	slot0.world:OnSwitchMap()
end

slot0.NetUpdateMap = function(slot0, slot1)
	local slot2, slot3, slot5, slot7, slot8, slot4_1
	slot2 = slot1.id.random_id
	slot3 = slot1.id.template_id

	assert(pg.world_chapter_random[slot2], "world_chapter_random not exist: " .. slot2)
	assert(pg.world_chapter_template[slot3], "world_chapter_template not exist: " .. slot3)

	slot4_1 = {}

	_.each(slot1.state_flag, function (slot0)
		slot4_1[slot0] = true
	end)

	slot5 = slot0.world:GetMap(slot2)

	slot5:UpdateClearFlag(slot4_1[1])
	slot5:UpdateVisionFlag(slot4_1[2] or slot0.world:IsMapVisioned(slot2))
	slot0:NetUpdateMapDiscoveredCells(slot5.id, slot4_1[3], slot1.cell_list)
	slot0:UpdateMapAttachmentCells(slot5.id, slot0:NetBuildMapAttachmentCells(slot1.pos_list))

	slot7 = slot0:NetBuildFleetAttachUpdate(slot1.pos_list)

	slot0:ApplyFleetAttachUpdate(slot5.id, slot7)
	WPool:ReturnArray(slot7)

	slot8 = slot0:NetBulidTerrainUpdate(slot1.land_list)

	slot0:ApplyTerrainUpdate(slot5.id, slot8)
	WPool:ReturnArray(slot8)
	slot5:SetValid(true)
end

slot0.NetUpdateMapDiscoveredCells = function(slot0, slot1, slot2, slot3)
	local slot4_1
	slot4_1 = slot0.world:GetMap(slot1)

	assert(slot4_1, "map not exist: " .. slot1)

	if slot2 then
		for slot8, slot9 in pairs(slot4_1.cells) do
			slot9:UpdateDiscovered(true)
		end
	else
		_.each(slot3, function (slot0)
			local slot1
			slot1 = slot4_1:GetCell(slot0.pos.row, slot0.pos.column)

			assert(slot1, "cell not exist: " .. slot0.pos.row .. ", " .. slot0.pos.column)
			slot1:UpdateDiscovered(true)
		end)
	end
end

slot0.NetUpdateMapPort = function(slot0, slot1, slot2)
	slot3 = slot0.world:GetMap(slot1)

	assert(slot3, "map not exist: " .. slot1)

	slot4 = slot3:GetPort(slot2.port_id)

	assert(slot4, "port not exist: " .. slot2.port_id)
	slot4:UpdateTaskIds(underscore.to_array(slot2.task_list))
	slot4:UpdateGoods(_.map(slot2.goods_list, function (slot0)
		slot1 = WPool:Get(WorldGoods)

		slot1:Setup(slot0)

		return slot1
	end))
	slot4:UpdateExpiredTime(slot2.next_refresh_time)
end

slot0.NetUpdateAchievements = function(slot0_1, slot1)
	_.each(slot1, function (slot0)
		slot0_1.world:DispatchEvent(World.EventAchieved, slot0_1.world:GetAchievement(slot0.id):NetUpdate(slot0.process_list))
	end)
end

slot0.NetBuildMapFleetList = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	if slot1 and #slot1 > 0 then
		local slot3_1
		_.each(slot1, function (slot0)
			local slot1
			slot1 = WorldMapFleet.New()

			slot1:Setup(slot0)
			table.insert(slot2_1, slot1)
		end)
		table.sort(slot2_1, function (slot0, slot1)
			return slot0.id < slot1.id
		end)

		slot3_1 = {
			[FleetType.Normal] = 1,
			[FleetType.Submarine] = 1
		}

		_.each(slot2_1, function (slot0)
			local slot1
			slot1 = slot0:GetFleetType()
			slot0.index = slot3_1[slot1]
			slot3_1[slot1] = slot3_1[slot1] + 1
		end)
	end

	return slot2_1
end

slot0.NetBuildPortShipList = function(slot0, slot1)
	return _.map(slot1, function (slot0)
		slot1 = WPool:Get(WorldMapShip)

		slot1:Setup(slot0)

		return slot1
	end)
end

slot0.NetResetWorld = function(slot0)
	slot0:sendNotification(GAME.SEND_CMD, {
		cmd = "world",
		arg1 = "reset"
	})
	slot0:sendNotification(GAME.SEND_CMD, {
		cmd = "kick"
	})
end

slot0.NetBuildMapAttachmentCells = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	_.each(slot1, function (slot0)
		local slot2
		slot2 = WorldMapCell.GetName(slot0.pos.row, slot0.pos.column)
		slot2_1[slot2] = {
			pos = {
				row = slot0.pos.row,
				column = slot0.pos.column
			},
			attachmentList = slot0.item_list
		}
	end)

	for slot6, slot7_1 in pairs(slot2_1) do
		local slot8_1
		slot8_1 = {}

		_.each(slot7_1.attachmentList, function (slot0)
			local slot1
			slot1 = WPool:Get(WorldMapAttachment)

			slot1:Setup(setmetatable({
				pos = slot7_1.pos
			}, {
				__index = slot0
			}))
			table.insert(slot8_1, slot1)
		end)

		slot7_1.attachmentList = slot8_1
	end

	return slot2_1
end

slot0.UpdateMapAttachmentCells = function(slot0, slot1, slot2)
	local slot7, slot10, slot3_1
	slot3_1 = slot0.world:GetMap(slot1)
	slot7 = slot1

	assert(slot3_1, "map not exist: " .. slot7)

	for slot7, slot8 in pairs(slot2) do
		local slot9_1
		slot9_1 = slot3_1:GetCell(slot8.pos.row, slot8.pos.column)
		slot10 = slot9_1.attachments

		for slot14 = #slot10, 1, -1 do
			local slot15_1
			slot15_1 = slot10[slot14]

			if not WorldMapAttachment.IsFakeType(slot10[slot14].type) and not _.any(slot8.attachmentList, function (slot0)
				return slot15_1.type == slot0.type and slot15_1.id == slot0.id
			end) then
				slot9_1:RemoveAttachment(slot14)
			end
		end

		_.each(slot8.attachmentList, function (slot0_2)
			local slot1
			if slot0_2.type ~= WorldMapAttachment.TypeFleet then
				slot1 = _.detect(slot9_1.attachments, function (slot0)
					return slot0.type == slot0_2.type and slot0.id == slot0_2.id
				end)

				if slot1 then
					slot1:UpdateFlag(slot0_2.flag)
					slot1:UpdateData(slot0_2.data, slot0_2.effects)
					slot3_1:AddPhaseDisplay(slot1:UpdateBuffList(slot0_2.buffList))
				else
					slot9_1:AddAttachment(slot0_2)
				end
			end
		end)
	end
end

slot0.NetBuildFleetAttachUpdate = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	_.each(slot1, function (slot0)
		local slot1_2
		slot1_2 = {
			row = slot0.pos.row,
			column = slot0.pos.column
		}

		_.each(slot0.item_list, function (slot0)
			local slot1
			if slot0.item_type == WorldMapAttachment.TypeFleet then
				slot1 = WPool:Get(NetFleetAttachUpdate)

				slot1:Setup(setmetatable({
					pos = slot1_2
				}, {
					__index = slot0
				}))
				table.insert(slot2_1, slot1)
			end
		end)
	end)

	return slot2_1
end

slot0.ApplyFleetAttachUpdate = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = slot0.world
	slot3_1 = slot3_1:GetMap(slot1)

	assert(slot3_1, "map not exist: " .. slot1)
	_.each(slot2, function (slot0)
		slot3_1:UpdateFleetLocation(slot0.id, slot0.row, slot0.column)
	end)
end

slot0.NetBulidTerrainUpdate = function(slot0, slot1)
	return _.map(slot1, function (slot0)
		slot1 = WPool:Get(NetTerrainUpdate)

		slot1:Setup(slot0)

		return slot1
	end)
end

slot0.ApplyTerrainUpdate = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = slot0.world
	slot3_1 = slot3_1:GetMap(slot1)

	assert(slot3_1, "map not exist: " .. slot1)
	_.each(slot2, function (slot0_2)
		local slot2, slot3, slot1_2
		slot1_2 = slot3_1:GetCell(slot0_2.row, slot0_2.column)
		slot2 = slot3_1:FindFleet(slot1_2.row, slot1_2.column)

		if slot2 then
			slot3 = slot3_1

			slot3:CheckFleetUpdateFOV(slot2, function ()
				slot1_2:UpdateTerrain(slot0_2:GetTerrain(), slot0_2.terrainDir, slot0_2.terrainStrong)
			end)
		else
			slot1_2:UpdateTerrain(slot0_2:GetTerrain(), slot0_2.terrainDir, slot0_2.terrainStrong)
		end
	end)
end

slot0.NetBuildFleetUpdate = function(slot0, slot1)
	return _.map(slot1, function (slot0)
		slot1 = WPool:Get(NetFleetUpdate)

		slot1:Setup(slot0)

		return slot1
	end)
end

slot0.ApplyFleetUpdate = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = slot0.world
	slot3_1 = slot3_1:GetMap(slot1)

	assert(slot3_1, "map not exist: " .. slot1)
	_.each(slot2, function (slot0_2)
		local slot2, slot1_2
		slot1_2 = slot3_1
		slot1_2 = slot1_2:GetFleet(slot0_2.id)

		assert(slot1_2, "fleet not exist: " .. slot0_2.id)

		slot2 = slot3_1

		slot2:CheckFleetUpdateFOV(slot1_2, function ()
			slot1_2:UpdateBuffs(slot0_2.buffs)
		end)
	end)
end

slot0.NetBuildShipUpdate = function(slot0, slot1)
	return _.map(slot1, function (slot0)
		slot1 = WPool:Get(NetShipUpdate)

		slot1:Setup(slot0)

		return slot1
	end)
end

slot0.ApplyShipUpdate = function(slot0_1, slot1)
	_.each(slot1, function (slot0)
		local slot1
		slot1 = slot0_1.world:GetShip(slot0.id)

		assert(slot1, "ship not exist: " .. slot0.id)
		slot1:UpdateHpRant(slot0.hpRant)
	end)
end

slot0.NetUpdateWorldSairenChapter = function(slot0, slot1)
	slot0.world:GetAtlas():SetSairenEntranceList(underscore.to_array(slot1))
end

slot0.NetUpdateWorldMapPressing = function(slot0, slot1)
	slot0.world:GetAtlas():SetPressingMarkList(underscore.to_array(slot1))
	slot0.world:GetAtlas():InitPortMarkNShopList()
end

slot0.NetUpdateWorldShopGoods = function(slot0, slot1)
	slot0.world:InitWorldShopGoods()
	slot0.world:UpdateWorldShopGoods(slot1)
end

slot0.NetUpdateWorldPressingAward = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1.world
	slot2_1 = slot2_1:GetAtlas()

	_.each(slot1, function (slot0)
		local slot1, slot2
		slot1 = slot0.id
		slot2 = {
			id = slot0.award,
			flag = slot0.flag == 1
		}
		slot0_1.world.pressingAwardDic[slot1] = slot2

		if not slot2.flag then
			slot2_1:MarkMapTransport(slot1)
		end
	end)
end

slot0.NetUpdateWorldPortShopMark = function(slot0, slot1, slot2)
	slot0.world:GetAtlas():SetPortMarkList(slot1, slot2)
end

slot0.NetBuildSalvageUpdate = function(slot0, slot1)
	return _.map(slot1, function (slot0)
		slot1 = WPool:Get(NetSalvageUpdate)

		slot1:Setup(slot0)

		return slot1
	end)
end

slot0.ApplySalvageUpdate = function(slot0_1, slot1)
	_.each(slot1, function (slot0)
		local slot1
		slot1 = slot0_1.world:GetFleet(slot0.id)

		assert(slot1, "fleet not exit: " .. slot0.id)
		slot1:UpdateCatSalvage(slot0.step, slot0.list, slot0.mapId)
	end)
end

slot0.RecordDelegateAward = function(slot0, slot1)
	assert(not slot0.delegateInfo)

	slot0.delegateInfo = slot1
end

slot0.RemoveDelegateAward = function(slot0)
	slot0.delegateInfo = nil
end

slot0.GetDelegateAward = function(slot0)
	return slot0.delegateInfo
end

return slot0
