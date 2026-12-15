local slot0, slot1_0
slot0 = class("WSCommand", import(".WSBaseCommand"))
slot1_0 = nil

slot0.Bind = function(slot0)
	slot1_0 = slot0
end

slot0.Unbind = function()
	slot1_0 = nil
end

slot0.OpCall = function(slot0_1, slot1)
	slot1(function ()
		slot0_1:OpDone()
	end)
end

slot0.OpSwitchMap = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot3_1
	slot3_1 = nowWorld()
	slot2_1 = defaultValue(slot2_1, function ()
		slot0_1:OpInteractive()
	end)
	slot4 = slot3_1:GetActiveMap()

	if not slot1_0:GetInMap() then
		slot0_1:OpDone()
		slot1_1:Apply()

		slot5 = slot3_1:GetActiveEntrance()
		slot6 = slot3_1:GetActiveMap()

		if World.ReplacementMapType(slot5, slot6) == "complete_chapter" and getProxy(SettingsProxy):GetWorldFlag("auto_save_area") then
			PlayerPrefs.SetInt("autoBotIsAcitve" .. AutoBotCommand.GetAutoBotMark(SYSTEM_WORLD), 1)
		end

		slot3_1:TriggerAutoFight(slot3_1.isAutoSwitch or World.ReplacementMapType(slot5, slot6) == "complete_chapter" and getProxy(SettingsProxy):GetWorldFlag("auto_save_area"))
		slot0_1:OpSetInMap(true, slot2_1)
	elseif slot1_1.destMapId ~= slot4.id or slot1_1.destGridId ~= slot4.gid then
		slot5 = {}

		table.insert(slot5, function (slot0)
			pg.UIMgr.GetInstance():BlurCamera(pg.UIMgr.CameraOverlay, true)
			slot1_0.wsTimer:AddInMapTimer(slot0, 1, 1):Start()
		end)
		table.insert(slot5, function (slot0)
			pg.UIMgr.GetInstance():UnblurCamera(pg.UIMgr.CameraOverlay)
			slot1_0:StopAnim()
			slot1_0:HideMap()
			slot1_0:HideMapUI()
			slot0()
		end)
		table.insert(slot5, function (slot0)
			local slot1, slot3, slot2_2
			slot1_1:Apply()

			slot1 = slot3_1:GetActiveEntrance()
			slot2_2 = slot3_1:GetActiveMap()

			if World.ReplacementMapType(slot1, slot2_2) == "complete_chapter" and getProxy(SettingsProxy):GetWorldFlag("auto_save_area") then
				PlayerPrefs.SetInt("autoBotIsAcitve" .. AutoBotCommand.GetAutoBotMark(SYSTEM_WORLD), 1)
			end

			slot3 = slot3_1

			slot3:TriggerAutoFight(slot3_1.isAutoSwitch or World.ReplacementMapType(slot1, slot2_2) == "complete_chapter" and getProxy(SettingsProxy):GetWorldFlag("auto_save_area"))
			assert(slot2_2, "active map not exist")
			parallelAsync({
				function (slot0)
					slot1_0:DisplayEnv(slot0)
				end,
				function (slot0)
					slot1_0:LoadMap(slot2_2, slot0)
				end
			}, slot0)
		end)
		table.insert(slot5, function (slot0)
			slot1_0:DisplayMap()
			slot1_0:DisplayMapUI()
			slot1_0:UpdateMapUI()
			slot0()
		end)
		table.insert(slot5, function (slot0)
			slot1_0.wsTimer:AddInMapTimer(slot0, 0.5, 1):Start()
		end)
		seriesAsync(slot5, function ()
			slot0_1:OpDone()

			return slot2_1()
		end)
	else
		slot0_1:OpDone()
		slot1_1:Apply()
		slot1_0.wsDragProxy:Focus(slot1_0.wsMap:GetFleet().transform.position)

		return slot2_1()
	end
end

slot0.OpOpenLayer = function(slot0, slot1)
	slot0:OpDone()
	slot1_0:emit(WorldMediator.OnOpenLayer, slot1)
end

slot0.OpOpenScene = function(slot0, slot1, ...)
	slot0:OpDone()
	slot1_0:emit(WorldMediator.OnOpenScene, slot1, ...)
end

slot0.OpChangeScene = function(slot0, slot1, ...)
	slot0:OpDone()
	slot1_0:emit(WorldMediator.OnChangeScene, slot1, ...)
end

slot0.OpInteractive = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot2_1 = nowWorld()

	if slot2_1.forceLock then
		return
	end

	slot0_1:OpDone()

	if slot1_0.contextData.inShop then
		slot1_0.contextData.inShop = false
		slot3_1 = pg.MsgboxMgr.GetInstance()

		slot3_1:ShowMsgBox({
			content = i18n("world_shop_init_notice"),
			onYes = function ()
				slot1_0:MoveAndOpenLayer({
					inMap = false,
					context = Context.New({
						mediator = WorldShopMediator,
						viewComponent = WorldShopLayer
					})
				})
			end,
			onNo = function ()
				slot0_1:OpInteractive()
			end
		})

		return
	end

	if slot2_1:GetRound() == WorldConst.RoundElse then
		slot0_1:OpReqRound()

		return
	end

	slot1_0:InteractiveMoveQueue()

	if not slot1_0:GetInMap() then
		return
	end

	slot3_1 = slot2_1:GetActiveMap()
	slot4 = {}

	table.insert(slot4, function (slot0)
		local slot1
		slot1 = slot2_1:GetTaskProxy():getAutoSubmitTaskVO()

		if slot1 then
			slot0_1:OpAutoSubmitTask(slot1)
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		if slot1_0:CheckEventForMsg() then
			slot1 = getProxy(EventProxy)
			slot2 = slot1.eventForMsg.id
			slot2 = slot2 or 0
			slot3 = pg.collection_template[slot2] and pg.collection_template[slot2].title
			slot3 = slot3 or ""

			if slot2_1.isAutoFight then
				slot2_1:AddAutoInfo("message", i18n("autofight_entrust", slot3))
				slot0()
			else
				slot4 = function()
					slot0_1:OpInteractive()
				end

				slot5 = pg.MsgboxMgr.GetInstance()

				slot5:ShowMsgBox({
					hideNo = true,
					content = i18n("event_special_update", slot3),
					onYes = slot4,
					onNo = slot4
				})
			end

			slot1.eventForMsg = nil
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0_2)
		local slot1_2
		slot1_2 = pg.GuildMsgBoxMgr.GetInstance()

		if slot2_1.isAutoFight then
			if slot1_2:GetShouldShowBattleTip() then
				slot1_2:SubmitTask(function (slot0, slot1, slot2)
					slot2_1:AddAutoInfo("message", i18n("autofight_task", pg.task_data_template[slot2].desc))

					if slot1 then
						if slot0 then
							slot2_1:AddAutoInfo("message", i18n("guild_task_autoaccept_1", pg.task_data_template[slot2].desc))
						end

						slot1_2:CancelShouldShowBattleTip()
						slot0_2()
					else
						slot1_2:NotificationForWorld(slot0_2)
					end
				end)
			else
				slot0_2()
			end
		else
			slot1_2:NotificationForWorld(slot0_2)
		end
	end)
	table.insert(slot4, function (slot0)
		local slot2
		slot3_1.isLoss = false

		if slot3_1.isLoss then
			if WorldConst.IsRookieMap(slot3_1.id) then
				slot2 = slot0_1

				slot2:OpStory(WorldConst.GetRookieBattleLoseStory(), true, false, false, function ()
					slot0_1:OpKillWorld()
				end)

				return
			elseif WorldGuider.GetInstance():PlayGuide("WorldG161") then
				slot2_1:TriggerAutoFight(false)
				slot0_1:OpInteractive()

				return
			end
		end

		slot0()
	end)
	table.insert(slot4, function (slot0)
		if #slot1_0.achievedList > 0 then
			slot1_0:ShowSubView("Achievement", slot1_0.achievedList[1])
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0)
		if #slot3_1.phaseDisplayList > 0 then
			slot1_0:DisplayPhaseAction(slot3_1.phaseDisplayList)
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0)
		if slot3_1:CheckFleetSalvage() then
			slot0_1:OpReqCatSalvage()
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0)
		local slot1, slot2
		slot1 = slot2_1:GetBossProxy()

		if not slot1:ShouldTipProgress() then
			slot0()
		else
			slot1:ClearTipProgress()
			slot2_1:TriggerAutoFight(false)

			if not WorldGuider.GetInstance():PlayGuide("WorldG190") then
				slot2 = pg.MsgboxMgr.GetInstance()

				slot2:ShowMsgBox({
					content = i18n("world_boss_get_item"),
					onYes = function ()
						slot0_1:OpOpenScene(SCENE.WORLDBOSS)
					end,
					onNo = function ()
						slot0_1:OpInteractive()
					end
				})
			end
		end
	end)
	table.insert(slot4, function (slot0)
		local slot1, slot2, slot3, slot5, slot7
		slot1 = slot3_1:CheckInteractive()

		if slot1 then
			slot2 = slot3_1:GetFleet()

			if slot1.type == WorldMapAttachment.TypeEvent then
				if slot1:RemainOpEffect() then
					slot0_1:OpEventOp(slot1)
				else
					slot0_1:OpEvent(slot2, slot1)
				end
			elseif WorldMapAttachment.IsEnemyType(slot1.type) then
				if slot2_1.isAutoFight or slot1_1 then
					slot3 = slot1:GetBattleStageId()

					assert(pg.expedition_data_template[slot3], "expedition_data_template not exist: " .. slot3)

					if slot2_1:CheckSkipBattle() then
						slot0_1:OpReqSkipBattle(slot2.id)
					elseif slot2_1.isAutoFight or PlayerPrefs.GetInt("world_skip_precombat", 0) == 1 then
						slot1_0:emit(WorldMediator.OnStart, slot3, slot2, slot1)
					else
						slot5 = pg.world_expedition_data[slot3]
						slot7 = {}

						if slot5 and slot5.battle_type and slot5.battle_type ~= 0 then
							slot7.mediator = WorldBossInformationMediator
							slot7.viewComponent = WorldBossInformationLayer
						else
							slot7.mediator = WorldPreCombatMediator
							slot7.viewComponent = WorldPreCombatLayer
						end

						slot0_1:OpOpenLayer(Context.New(slot7))
					end
				else
					slot0()
				end
			elseif slot1.type == WorldMapAttachment.TypeBox then
				slot0_1:OpReqBox(slot2, slot1)
			else
				assert(false, "invalide interactive type: " .. slot1.type)
			end
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0)
		local slot1
		if slot1_0.inLoopAutoFight then
			slot1_0.inLoopAutoFight = false
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				hideNo = true,
				content = i18n("autofight_tip_bigworld_loop"),
				onYes = slot0,
				onNo = slot0
			})
		else
			slot0()
		end
	end)
	table.insert(slot4, function (slot0)
		if not slot2_1.isAutoFight and not slot2_1.isAutoSwitch and slot2_1:HasAutoFightDrops() then
			slot0_1:OpOpenLayer(Context.New({
				mediator = WorldAutoFightRewardMediator,
				viewComponent = WorldAutoFightRewardLayer,
				onRemoved = slot0
			}))
		else
			slot0()
		end
	end)
	seriesAsync(slot4, function ()
		slot0_1:OpReqDiscover()
	end)
end

slot0.OpReqDiscover = function(slot0)
	local slot2, slot1_1
	slot1_1 = nowWorld():GetActiveMap()
	slot2 = slot1_1:CheckDiscover()

	if #slot2 > 0 then
		local slot3_1, slot4_1
		slot3_1 = {}
		slot4_1 = {}

		_.each(slot2, function (slot0)
			local slot1
			slot1 = slot1_1:GetCell(slot0.row, slot0.column)

			table.insert(slot3_1, slot1)
			_.each(slot1.attachments, function (slot0)
				if slot0:ShouldMarkAsLurk() then
					table.insert(slot4_1, slot0)
				end
			end)
		end)
		slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
			op = WorldConst.OpReqDiscover,
			locations = slot2,
			hiddenCells = slot3_1,
			hiddenAttachments = slot4_1
		}))

		return
	end

	slot0:OpDone("OpReqDiscoverDone")
end

slot0.OpReqDiscoverDone = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot2_1 = nowWorld()
	slot3_1 = slot2_1:GetActiveMap()
	slot4 = {}

	if slot1_1 and #slot1_1.hiddenAttachments > 0 then
		table.insert(slot4, function (slot0)
			slot0_1:OpAnim(WorldConst.AnimRadar, slot0)
		end)
	end

	seriesAsync(slot4, function ()
		local slot0
		if slot1_1 then
			slot1_1:Apply()
			slot0_1:OpInteractive()
		elseif slot3_1:CheckMapPressing() then
			slot0_1:OpReqPressingMap()
		elseif slot2_1:CheckFleetMovable() then
			slot0_1:OpReadyToMove()
		else
			slot0 = slot3_1:GetFleet()

			if not slot3_1:CheckFleetMovable(slot0) and slot3_1:GetFleetTerrain(slot0) == WorldMapCell.TerrainWind then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_wind_move"))
			end
		end
	end)
end

slot0.OpAnim = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = slot1_0

	slot3:DoAnim(slot1, function ()
		slot0_1:OpDone()
		slot2_1()
	end)
end

slot0.OpReadyToMove = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot0:OpDone()

	slot1 = slot1_0.wsMap
	slot2 = slot1.map
	slot3 = slot2:GetFleet()

	if #slot3:GetBuffsByTrap(WorldBuff.TrapDisturbance) > 0 then
		slot4 = slot2:GetMoveRange(slot3)
		slot5 = math.clamp(math.ceil(math.random() * #slot4), 1, #slot4)

		if slot4[slot5] then
			slot1_0:ClearMoveQueue()
			slot0:OpReqMoveFleet(slot3, slot4[slot5].row, slot4[slot5].column)

			return
		end
	end

	slot4 = nowWorld()

	if slot4.isAutoFight then
		if #slot1_0.moveQueue > 0 then
			slot1_0:DoQueueMove(slot3)
		elseif slot1_0:CheckLostMoveQueueCount() then
			slot1_0:ResetLostMoveQueueCount(true)
			slot4:TriggerAutoFight(false)
			slot0:OpInteractive()
		else
			slot0:OpAutoFightSeach()
		end

		return
	end

	if #slot1_0.moveQueue > 0 and slot2:CanLongMove(slot3) then
		slot1_0:DoQueueMove(slot3)

		return
	end

	slot1_0:ClearMoveQueue()
	slot1:UpdateRangeVisible(true)

	slot1_0.contextData.inPort = false

	if slot1_0.contextData.inPort and checkExist(slot2, {
		"GetPort"
	}, {
		"IsOpen",
		{
			slot4:GetRealm(),
			slot4:GetProgress()
		}
	}) then
		slot0:OpReqEnterPort()

		return
	end

	slot1_0:CheckGuideSLG(slot2, slot3)
end

slot0.OpLongMoveFleet = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot8, slot9
	slot0:OpDone()

	slot4 = nowWorld()
	slot5 = slot4:GetActiveMap()

	if slot4:CheckFleetMovable() then
		local slot7_1
		slot6 = {
			row = slot1.row,
			column = slot1.column
		}
		slot7_1 = {
			row = slot2,
			column = slot3
		}
		slot8, slot9 = slot5:GetLongMoveRange(slot1)

		if not _.any(slot8, function (slot0)
			return slot0.row == slot7_1.row and slot0.column == slot7_1.column
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("destination_not_in_range"))
		else
			local slot11_1, slot12_1, slot13_1
			slot11_1 = {}
			slot12_1 = 0
			slot13_1 = nil

			slot13_1 = function(slot0, slot1)
				if slot0.last[slot1] then
					slot13_1(slot0.last[slot1][1], slot0.last[slot1][2])

					slot12_1 = slot12_1 + 1

					table.insert(slot11_1, {
						row = slot0.row,
						column = slot0.column,
						step = slot12_1,
						stay = slot1 == 0
					})
				end
			end

			slot13_1(slot9[slot7_1.row][slot7_1.column], 0)
			slot1_0:SetMoveQueue(slot11_1)
			slot1_0:DoQueueMove(slot1)
		end
	end
end

slot0.OpReqMoveFleet = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14
	slot4 = nowWorld()
	slot5 = slot4:GetActiveMap()

	if slot4:CheckFleetMovable() then
		local slot7_1
		slot6 = {
			row = slot1.row,
			column = slot1.column
		}
		slot7_1 = {
			row = slot2,
			column = slot3
		}
		slot8 = nil

		if slot5:IsSign(slot7_1.row, slot7_1.column) then
			slot9, slot10 = slot5:FindPath(slot6, slot7_1)

			if slot9 < PathFinding.PrioObstacle then
				slot8 = slot7_1
				slot7_1 = slot10[#slot10 - 1]
			end
		end

		if _.detect(slot5:GetMoveRange(slot1), function (slot0)
			return slot0.row == slot7_1.row and slot0.column == slot7_1.column
		end) then
			slot11 = nil
			slot12 = slot1:GetBuffsByTrap(WorldBuff.TrapVortex)

			if #slot12 > 0 then
				local slot13_1
				slot13_1 = math.random() * 100

				if underscore.all(slot12, function (slot0)
					return slot13_1 < slot0:GetTrapParams()[1]
				end) then
					slot7_1.column = slot1.column
					slot7_1.row = slot1.row
					slot11 = WorldBuff.TrapVortex
				end
			end

			slot13, slot14 = slot5:FindPath(slot6, slot7_1)

			if slot13 < PathFinding.PrioObstacle then
				slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
					op = WorldConst.OpReqMoveFleet,
					id = slot1.id,
					arg1 = slot7_1.row,
					arg2 = slot7_1.column,
					sign = slot8,
					trap = slot11
				}))

				return
			elseif slot13 < PathFinding.PrioForbidden then
				pg.TipsMgr.GetInstance():ShowTips(i18n("destination_can_not_reach_safety"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("destination_can_not_reach"))
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n(trap and "world_fleet_in_vortex" or "destination_not_in_range"))
		end
	end

	slot1_0:ClearMoveQueue()
	slot0:OpDone()
end

slot0.OpReqMoveFleetDone = function(slot0_1, slot1_1)
	local slot2, slot3_1, slot4_1, slot5_1
	slot2 = {}
	slot3_1 = slot1_0.wsMap
	slot4_1 = slot3_1.map
	slot5_1 = slot4_1:GetFleet()

	table.insert(slot2, function (slot0)
		slot3_1:UpdateRangeVisible(false)

		if slot5_1.row ~= slot1_1.arg1 or slot5_1.column ~= slot1_1.arg2 then
			slot3_1:DisplayTargetArrow(slot1_1.arg1, slot1_1.arg2)
		end

		slot0_1:OpActions(slot1_1.childOps, slot0)
	end)
	table.insert(slot2, function (slot0)
		slot1_0:CheckMoveQueue(slot1_1.path)
		slot0()
	end)

	if slot1_1.sign then
		table.insert(slot2, function (slot0)
			slot1_0:ClearMoveQueue()

			if slot5_1.row == slot1_1.arg1 and slot5_1.column == slot1_1.arg2 then
				slot0_1:OpTriggerSign(slot5_1, slot4_1:GetCell(slot1_1.sign.row, slot1_1.sign.column):GetEventAttachment(), slot0)
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot2, function ()
		slot3_1:HideTargetArrow()
		slot1_1:Apply()
		slot0_1:OpInteractive()
	end)
end

slot0.OpMoveFleet = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6, slot3_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1
	slot2_1 = slot1_0:DoTopBlock(slot2_1)
	slot3_1 = slot1_0.wsMap
	slot5 = slot3_1:GetFleet(slot3_1.map:GetFleet(slot1_1.id))
	slot6 = slot5.fleet
	slot8_1 = slot3_1:MovePath(slot5, slot1_1.path, slot1_1.pos, WorldConst.DirType2, slot3_1.map:GetCell(slot6.row, slot6.column):GetTerrain() == WorldMapCell.TerrainWind)

	slot9_1 = function(slot0_2, slot1_2)
		local slot3, slot2_2
		slot2_2 = slot1_1.stepOps[slot0_2]

		assert(slot2_2, "step op not exist: " .. slot0_2)

		slot3 = {}

		if #slot2_2.hiddenAttachments > 0 then
			table.insert(slot3, function (slot0_3)
				if slot0_2 < #slot1_1.stepOps then
					slot8_1:UpdatePaused(true)
				end

				slot1_0:DoAnim(WorldConst.AnimRadar, function ()
					if slot0_2 < #slot1_1.stepOps then
						slot8_1:UpdatePaused(false)
					end

					slot0_3()
				end)
			end)
		end

		seriesAsync(slot3, function ()
			slot2_2:Apply()

			return existCall(slot1_2)
		end)
	end

	slot10_1 = function(slot0)
		local slot1
		slot1 = slot1_1.path[slot0 + 1]

		slot1_0.wsDragProxy:Focus(slot3_1:GetCell(slot1.row, slot1.column).transform.position, slot1.duration, LeanTweenType.linear)
	end

	slot11_1 = 0

	slot10_1(slot11_1)

	slot12_1 = function(slot0, slot1)
		slot11_1 = slot11_1 + 1

		slot10_1(slot11_1)
		slot1_0.wsMapRight:UpdateCompassRotation(slot1_1.path[slot11_1 + 1])
		slot9_1(slot11_1)
	end

	slot13_1 = nil

	slot13_1 = function()
		slot8_1:RemoveListener(WSMapPath.EventArrivedStep, slot12_1)
		slot8_1:RemoveListener(WSMapPath.EventArrived, slot13_1)

		slot11_1 = slot11_1 + 1

		slot9_1(slot11_1, function ()
			if #slot1_1.locations > 0 then
				slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
					op = WorldConst.OpReqDiscover,
					locations = slot1_1.locations,
					hiddenCells = {},
					hiddenAttachments = {},
					routine = function (slot0)
						slot0:Apply()
						slot0_1:OpDone()
						slot2_1()
					end
				}))
			else
				slot0_1:OpDone()
				slot2_1()
			end
		end)
	end

	slot8_1:AddListener(WSMapPath.EventArrivedStep, slot12_1)
	slot8_1:AddListener(WSMapPath.EventArrived, slot13_1)

	for slot17, slot18 in ipairs(slot6:GetCarries()) do
		slot3_1:GetCarryItem(slot18):FollowPath(slot6:BuildCarryPath(slot18, slot1_1.pos, slot1_1.path))
	end

	slot1_0.wsMapRight:UpdateCompassRotation(slot1_1.path[1])
end

slot0.OpMoveAttachment = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot3_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot2_1 = slot1_0:DoTopBlock(slot2_1)
	slot3_1 = slot1_0.wsMap
	slot4 = slot3_1.map
	slot5 = slot1_1.attachment
	slot6_1 = slot3_1:GetAttachment(slot5.row, slot5.column, slot5.type)

	slot3_1:FlushMovingAttachment(slot6_1)

	slot7_1 = 0
	slot8_1 = slot3_1:MovePath(slot6_1, slot1_1.path, slot1_1.pos, slot5:GetDirType())

	slot9_1 = function(slot0, slot1)
		slot7_1 = slot7_1 + 1

		slot3_1:FlushMovingAttachmentOrder(slot6_1, slot1_1.path[slot7_1])
	end

	slot10_1 = nil

	slot10_1 = function()
		slot8_1:RemoveListener(WSMapPath.EventArrivedStep, slot9_1)
		slot8_1:RemoveListener(WSMapPath.EventArrived, slot10_1)
		slot0_1:OpDone()
		slot2_1()
	end

	slot8_1:AddListener(WSMapPath.EventArrivedStep, slot9_1)
	slot8_1:AddListener(WSMapPath.EventArrived, slot10_1)
end

slot0.OpReqRound = function(slot0)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqRound
	}))
end

slot0.OpReqRoundDone = function(slot0_1, slot1_1)
	slot0_1:OpActions(slot1_1.childOps, function ()
		slot1_1:Apply()
		slot0_1:OpInteractive(true)
	end)
end

slot0.OpActions = function(slot0_1, slot1, slot2)
	local slot4
	slot4 = slot0_1

	slot0_1.OpDone(slot4)
	seriesAsync(_.map(slot1 or {}, function (slot0_2)
		return function (slot0)
			slot0_1:OpAction(slot0_2, slot0)
		end
	end), slot2)
end

slot0.OpAction = function(slot0_1, slot1_1, slot2)
	local slot3
	slot0_1:OpDone()

	slot3 = {}

	if slot1_1.childOps then
		table.insert(slot3, function (slot0)
			slot0_1:OpActions(slot1_1.childOps, slot0)
		end)
	end

	if slot1_1.op == WorldConst.OpActionUpdate then
		table.insert(slot3, function (slot0)
			slot1_1:Apply()
			slot0()
		end)
	elseif slot1_1.op == WorldConst.OpActionFleetMove then
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpMoveFleet(slot1_1, function ()
				slot1_1:Apply()
				slot0_2()
			end)
		end)
	elseif slot1_1.op == WorldConst.OpActionAttachmentMove then
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpMoveAttachment(slot1_1, function ()
				slot1_1:Apply()
				slot0_2()
			end)
		end)
	elseif slot1_1.op == WorldConst.OpActionAttachmentAnim then
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpAttachmentAnim(slot1_1, function ()
				slot1_1:Apply()
				slot0_2()
			end)
		end)
	elseif slot1_1.op == WorldConst.OpActionFleetAnim then
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpFleetAnim(slot1_1, function ()
				slot1_1:Apply()
				slot0_2()
			end)
		end)
	elseif slot1_1.op == WorldConst.OpActionEventEffect then
		table.insert(slot3, function (slot0)
			slot0_1:OpTriggerEvent(slot1_1, slot0)
		end)
	elseif slot1_1.op == WorldConst.OpActionCameraMove then
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpMoveCameraTarget(slot1_1.attachment, 0.1, function ()
				slot1_1:Apply()
				slot0_2()
			end)
		end)
	elseif slot1_1.op == WorldConst.OpActionTrapGravityAnim then
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpTrapGravityAnim(slot1_1.attachment, function ()
				slot1_1:Apply()
				slot0_2()
			end)
		end)
	else
		assert(false)
	end

	seriesAsync(slot3, slot2)
end

slot0.OpEvent = function(slot0_1, slot1_1, slot2_1)
	local slot7, slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1
	slot0_1:OpDone()

	slot3_1 = nowWorld()
	slot4_1, slot5_1 = nil
	slot6_1 = slot2_1:GetEventEffect()
	slot7 = slot6_1.effect_type
	slot8_1 = slot6_1.effect_paramater
	slot9 = {}

	if slot7 == WorldMapAttachment.EffectEventStoryOption then
		local slot10_1, slot11_1
		slot10_1 = slot8_1[1]
		slot11_1 = slot6_1.autoflag[1]

		if slot11_1 and WorldConst.CheckWorldStorySkip(slot10_1) then
			table.insert(slot9, function (slot0)
				slot0(slot11_1)
			end)
		else
			table.insert(slot9, function (slot0)
				local slot1, slot2, slot3, slot4, slot5, slot6
				slot1 = slot0_1
				slot2 = slot1
				slot1 = slot1.OpStory
				slot3 = slot10_1
				slot4 = true
				slot5 = true

				if slot3_1.isAutoFight and true then
					slot6 = slot11_1 and {
						slot11_1
					}

					if not slot6 then
						slot6 = false
					end
				end

				slot1(slot2, slot3, slot4, slot5, slot6, slot0)
			end)
		end

		table.insert(slot9, function (slot0, slot1_2)
			local slot2
			assert(slot1_2, "without option in story:" .. slot8_1[1])

			slot2 = underscore.detect(slot8_1[2], function (slot0)
				return slot0[1] == slot1_2
			end)

			if slot2 then
				slot4_1 = slot2[2]

				slot0()
			else
				slot2_1.triggered = true

				slot0_1:OpInteractive()
			end
		end)
	elseif slot7 == WorldMapAttachment.EffectEventConsumeItem then
		if not slot3_1.isAutoFight then
			if not slot8_1[4] then
				table.insert(slot9, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("sub_item_warning"),
						items = {
							{
								type = DROP_TYPE_WORLD_ITEM,
								id = slot8_1[1],
								count = slot8_1[2]
							}
						},
						onYes = slot0,
						onNo = function ()
							slot2_1.triggered = true

							slot0_1:OpInteractive()
						end
					})
				end)
			end
		end

		table.insert(slot9, function (slot0)
			local slot1
			if slot3_1:GetInventoryProxy():GetItemCount(slot8_1[1]) < slot8_1[2] then
				slot1 = slot3_1

				slot1:TriggerAutoFight(false)

				slot2_1.triggered = true
				slot1 = slot0_1

				slot1:OpStory(slot8_1[3], true, false, false, function ()
					slot0_1:OpInteractive()
				end)
			else
				slot0()
			end
		end)
	elseif slot7 == WorldMapAttachment.EffectEventGuide then
		table.insert(slot9, function (slot0)
			local slot1
			if slot2_1:IsAttachmentFinish() then
				slot0()
			else
				slot1 = slot0_1

				slot1:OpGuide(slot8_1[1], slot8_1[2], function ()
					slot2_1.finishMark = slot2_1.data

					if slot1_0 then
						slot0_1:OpInteractive()
					end
				end)
			end
		end)
	elseif slot7 == WorldMapAttachment.EffectEventConsumeCarry then
		if _.any(slot6_1.effect_paramater[1] or {}, function (slot0)
			return not slot1_1:ExistCarry(slot0)
		end) then
			local slot11_1_1
			slot2_1.triggered = true

			slot3_1:TriggerAutoFight(false)

			slot11_1_1 = slot6_1.effect_paramater[2]

			if slot11_1_1 then
				table.insert(slot9, function (slot0)
					slot0_1:OpStory(slot11_1_1, true, false, false, slot0)
				end)
			end

			table.insert(slot9, function (slot0)
				slot0_1:OpInteractive()
			end)
		end
	elseif slot7 == WorldMapAttachment.EffectEventCatSalvage then
		if slot1_1:GetDisplayCommander() and not slot1_1:IsCatSalvage() then
			if not slot3_1.isAutoFight then
				table.insert(slot9, function (slot0_2)
					local slot1
					slot1 = slot0_1

					slot1:OpStory(slot8_1[1], true, true, false, function (slot0)
						if slot0 == slot8_1[2] then
							slot0_2()
						else
							slot2_1.triggered = true

							slot0_1:OpInteractive()
						end
					end)
				end)
			end
		else
			slot2_1.triggered = true

			if not slot3_1.isAutoFight then
				local slot10_1_1
				slot10_1_1 = pg.gameset.world_catsearch_failure.description[1]

				table.insert(slot9, function (slot0)
					slot0_1:OpStory(slot10_1_1, true, false, false, slot0)
				end)
			end

			table.insert(slot9, function (slot0)
				slot0_1:OpInteractive()
			end)
		end
	elseif slot7 == WorldMapAttachment.EffectEventMsgbox then
		table.insert(slot9, function (slot0)
			local slot1, slot3
			slot3_1:TriggerAutoFight(false)

			slot1 = pg.MsgboxMgr.GetInstance()
			slot3 = {
				content = i18n(slot8_1[1]),
				onYes = slot0,
				onNo = slot8_1[1] == 0 and slot0 or function ()
					slot2_1.triggered = true

					slot0_1:OpInteractive()
				end,
				hideNo = slot8_1[1] == 0
			}

			slot1:ShowMsgBox(slot3)
		end)
	elseif slot7 == WorldMapAttachment.EffectEventStoryBattle then
		table.insert(slot9, function (slot0)
			local slot1
			if slot2_1:IsAttachmentFinish() then
				slot0()
			else
				slot1 = slot1_0

				slot1:emit(WorldMediator.OnStartPerform, slot8_1[1], function ()
					slot2_1.finishMark = slot2_1.data
				end)
			end
		end)
	end

	seriesAsync(slot9, function ()
		slot0_1:OpReqEvent(slot1_0:NewMapOp({
			op = WorldConst.OpReqEvent,
			id = slot1_1.id,
			arg1 = slot4_1,
			arg2 = slot5_1,
			attachment = slot2_1,
			effect = slot6_1,
			locations = {
				{
					row = slot2_1.row,
					column = slot2_1.column
				}
			}
		}))
	end)
end

slot0.OpReqEvent = function(slot0, slot1)
	slot1_0:emit(WorldMediator.OnMapOp, slot1)
end

slot0.OpReqEventDone = function(slot0_1, slot1)
	slot0_1:OpTriggerEvent(slot1, function ()
		slot0_1:OpInteractive(true)
	end)
end

slot0.OpEventOp = function(slot0_1, slot1)
	local slot2
	slot0_1:OpDone()

	slot2 = slot1_0

	slot0_1:OpTriggerEvent(slot2:NewMapOp({
		op = WorldConst.OpActionEventOp,
		attachment = slot1,
		effect = slot1:GetOpEffect()
	}), function ()
		slot0_1:OpInteractive()
	end)
end

slot0.OpTriggerEvent = function(slot0_1, slot1_1, slot2)
	local slot5, slot3_1, slot4_1, slot7_1
	slot0_1:OpDone()

	slot3_1 = nowWorld()
	slot4_1 = {}
	slot5 = slot1_1.effect
	slot7_1 = slot5.effect_paramater

	switch(slot5.effect_type, {
		[WorldMapAttachment.EffectEventStory] = function ()
			local slot0, slot1_2
			slot0 = getProxy(WorldProxy)
			slot1_2 = slot7_1[1]

			if WorldConst.CheckWorldStorySkip(slot1_2) then
				table.insert(slot4_1, function (slot0)
					slot1_0:ReContinueMoveQueue()
					slot0()
				end)
			else
				table.insert(slot4_1, function (slot0)
					local slot1, slot2, slot3, slot4, slot5, slot6
					slot1 = slot0_1
					slot2 = slot1
					slot1 = slot1.OpStory
					slot3 = slot1_2
					slot4 = true
					slot5 = false
					slot6 = slot3_1.isAutoFight and {}

					slot1(slot2, slot3, slot4, slot5, slot6 or false, slot0)
				end)
			end

			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot0()
			end)
		end,
		[WorldMapAttachment.EffectEventTeleport] = function ()
			local slot1, slot2, slot0_2
			slot0_2 = slot1_1.attachment

			assert(slot0_2 and slot0_2.type == WorldMapAttachment.TypeEvent)

			slot1 = slot3_1:GetMap(slot1_1.destMapId)
			slot2 = slot1_1.effect.effect_paramater[1]

			if slot2[#slot2] == 1 then
				table.insert(slot4_1, function (slot0)
					slot1_0:ShowTransportMarkOverview({
						ids = {
							slot1_1.entranceId
						}
					}, slot0)
				end)
			end

			if slot1_0:GetInMap() and slot0_2.config.icon == "chuansong01" then
				table.insert(slot4_1, function (slot0)
					slot0_1:OpAttachmentAnim(slot1_0:NewMapOp({
						anim = "chuansong_open",
						attachment = slot0_2
					}), slot0)
				end)
			end

			table.insert(slot4_1, function (slot0)
				slot0_1:OpSwitchMap(slot1_1, slot0)
			end)
		end,
		[WorldMapAttachment.EffectEventTeleportBack] = WorldMapAttachment.EffectEventTeleport,
		[WorldMapAttachment.EffectEventShowMapMark] = function ()
			if not slot3_1.isAutoFight then
				table.insert(slot4_1, function (slot0)
					slot0_1:OpShowMarkOverview({
						ids = slot7_1
					}, slot0)
				end)
			end

			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot0()
			end)
		end,
		[WorldMapAttachment.EffectEventCameraMove] = function ()
			table.insert(slot4_1, function (slot0_3)
				local slot1
				slot1 = slot0_1

				slot1:OpMoveCamera(slot7_1[1], slot7_1[2], function ()
					slot1_1:Apply()
					slot0_3()
				end)
			end)
		end,
		[WorldMapAttachment.EffectEventShakePlane] = function ()
			table.insert(slot4_1, function (slot0_3)
				local slot1
				slot1 = slot0_1

				slot1:OpShakePlane(slot7_1[1], slot7_1[2], slot7_1[3], slot7_1[4], function ()
					slot1_1:Apply()
					slot0_3()
				end)
			end)
		end,
		[WorldMapAttachment.EffectEventBlink1] = function ()
			table.insert(slot4_1, function (slot0_3)
				local slot1
				slot1 = slot3_1

				slot1:TriggerAutoFight(false)

				slot1 = slot0_1

				slot1:OpActions(slot1_1.childOps, function ()
					slot1_1:Apply()
					slot0_3()
				end)
			end)
		end,
		[WorldMapAttachment.EffectEventBlink2] = WorldMapAttachment.EffectEventBlink1,
		[WorldMapAttachment.EffectEventFlash] = function ()
			table.insert(slot4_1, function (slot0_3)
				local slot2
				slot2 = slot0_1

				slot2:OpFlash(slot7_1[1], slot7_1[2], slot7_1[3], Color.New(slot7_1[4][1] / 255, slot7_1[4][2] / 255, slot7_1[4][3] / 255, slot7_1[4][4] / 255), function ()
					slot1_1:Apply()
					slot0_3()
				end)
			end)
		end,
		[WorldMapAttachment.EffectEventShipBuff] = function ()
			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot0()
			end)
		end,
		[WorldMapAttachment.EffectEventHelp] = function ()
			if not slot3_1.isAutoFight then
				table.insert(slot4_1, function (slot0)
					local slot1, slot2
					slot1 = WorldConst.BuildHelpTips(slot3_1:GetProgress())
					slot1.defaultpage = slot7_1[1]
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = slot1,
						onClose = slot0
					})
				end)
			end

			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot0()
			end)
		end,
		[WorldMapAttachment.EffectEventProgress] = function ()
			table.insert(slot4_1, function (slot0_3)
				local slot1
				slot1 = slot0_1

				slot1:OpActions(slot1_1.childOps, function ()
					slot1_1:Apply()
					slot0_3()
				end)
			end)
		end,
		[WorldMapAttachment.EffectEventReturn2World] = function ()
			table.insert(slot4_1, function (slot0_3)
				local slot1
				slot1 = slot3_1

				slot1:TriggerAutoFight(false)

				slot1 = slot0_1

				slot1:OpSetInMap(false, function ()
					slot1_1:Apply()
					slot0_3()
				end)
			end)
		end,
		[WorldMapAttachment.EffectEventShowPort] = function ()
			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot3_1:TriggerAutoFight(false)
				slot1_0:OpenPortLayer({
					page = slot7_1[1]
				})
				slot0()
			end)
		end,
		[WorldMapAttachment.EffectEventGlobalBuff] = function ()
			local slot0_2
			slot0_2 = {
				id = slot7_1[1],
				floor = slot7_1[2],
				before = slot3_1:GetGlobalBuff(slot7_1[1]):GetFloor()
			}

			if slot3_1.isAutoFight then
				slot3_1:AddAutoInfo("buffs", slot0_2)
			else
				table.insert(slot4_1, function (slot0)
					slot1_0:ShowSubView("GlobalBuff", {
						slot0_2,
						slot0
					})
				end)
			end

			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot0()
			end)
		end,
		[WorldMapAttachment.EffectEventSound] = function ()
			table.insert(slot4_1, function (slot0_3)
				local slot1
				slot1 = slot0_1

				slot1:OpPlaySound(slot7_1[1], function ()
					slot1_1:Apply()
					slot0_3()
				end)
			end)
		end,
		[WorldMapAttachment.EffectEventHelpLayer] = function ()
			table.insert(slot4_1, function (slot0)
				slot3_1:TriggerAutoFight(false)
				slot1_1:Apply()
				slot0_1:OpOpenLayer(Context.New({
					mediator = WorldHelpMediator,
					viewComponent = WorldHelpLayer,
					data = {
						titleId = slot7_1[1],
						pageId = slot7_1[2]
					},
					onRemoved = slot0
				}))
			end)
		end,
		[WorldMapAttachment.EffectEventFleetShipHP] = function ()
			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()

				if slot7_1[1] > 0 then
					slot0_1:OpShowAllFleetHealth(slot0)
				else
					slot0()
				end
			end)
		end,
		[WorldMapAttachment.EffectEventCatSalvage] = function ()
			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_catsearch_success"))
				slot0()
			end)
		end,
		[WorldMapAttachment.EffectEventTeleportEvent] = function ()
			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot1_0.wsDragProxy:Focus(slot1_0.wsMap:GetFleet().transform.position, nil, LeanTweenType.easeInOutSine, slot0)
			end)
		end,
		[WorldMapAttachment.EffectSideText] = function ()
			table.insert(slot4_1, function (slot0)
				slot1_1:Apply()
				slot1_0.wsMapTop:OnUpdateFlashTips(nil, nil, slot7_1[1])
				slot0()
			end)
		end
	}, function ()
		table.insert(slot4_1, function (slot0)
			slot1_1:Apply()
			slot0()
		end)
	end)
	seriesAsync(slot4_1, slot2)
end

slot0.OpReqRetreat = function(slot0, slot1)
	local slot3, slot4
	slot3 = nowWorld():GetActiveMap():GetCell(slot1.row, slot1.column)

	assert(slot3:ExistEnemy())

	slot4 = slot3:GetAliveAttachment()

	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqRetreat,
		id = slot1.id,
		attachment = slot4
	}))
end

slot0.OpReqRetreatDone = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot0_1:OpActions(slot1_1.childOps, slot0)
	end)
	seriesAsync(slot2, function ()
		slot1_1:Apply()
		slot0_1:OpInteractive()
	end)
end

slot0.OpTransport = function(slot0, slot1, slot2)
	slot0:OpDone()

	slot3 = nowWorld()
	slot4 = slot3:GetActiveMap()

	if not slot3:IsSystemOpen(WorldConst.SystemOutMap) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_systemClose"))
	elseif not slot2:IsMapOpen() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_map_not_open"))
	else
		slot0:OpReqTransport(slot4:GetFleet(), slot1, slot2)
	end
end

slot0.OpReqTransport = function(slot0, slot1, slot2, slot3)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqTransport,
		id = slot1.id,
		arg1 = slot3.id,
		arg2 = slot2.id,
		locations = {
			slot3:CalcTransportPos(nowWorld():GetActiveEntrance(), slot2)
		}
	}))
end

slot0.OpReqTransportDone = function(slot0_1, slot1_1)
	seriesAsync({}, function ()
		slot0_1:OpSwitchMap(slot1_1)
	end)
end

slot0.OpReqSub = function(slot0, slot1)
	assert(nowWorld():CanCallSubmarineSupport())

	slot1_0.subCallback = slot1

	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqSub,
		id = nowWorld():GetSubmarineFleet().id
	}))
end

slot0.OpReqSubDone = function(slot0, slot1_1)
	local slot2, slot4, slot5, slot7
	slot2 = nowWorld()
	slot4 = slot2.staminaMgr

	slot4:ConsumeStamina(slot2:CalcOrderCost(WorldConst.OpReqSub))

	slot7 = pg.TimeMgr.GetInstance()

	slot2:SetReqCDTime(WorldConst.OpReqSub, slot7:GetServerTime())

	slot4 = slot2:GetSubmarineFleet()
	slot4 = slot4:GetFlagShipVO()
	slot5 = slot1_0

	slot5:DoStrikeAnim(slot4:GetMapStrikeAnim(), slot4, function ()
		slot1_1:Apply()

		if slot1_0.subCallback then
			slot1_0.subCallback = nil

			slot1_0.subCallback()
		end
	end)
end

slot0.OpReqJumpOut = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {}

	if not slot2_1 then
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = pg.world_chapter_template_reset[slot1_1].tip,
				onYes = slot0,
				onNo = function ()
					slot0_1:OpDone()
				end
			})
		end)
	end

	seriesAsync(slot3, function ()
		slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
			op = WorldConst.OpReqJumpOut,
			skipDisplay = slot2_1
		}))
	end)
end

slot0.OpReqJumpOutDone = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	if not slot1_1.skipDisplay then
		table.insert(slot2, function (slot0)
			slot1_0:ShowTransportMarkOverview({
				ids = {
					slot1_1.entranceId
				}
			}, slot0)
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:OpSwitchMap(slot1_1)
	end)
end

slot0.OpReqSwitchFleet = function(slot0, slot1)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqSwitchFleet,
		id = slot1.id
	}))
end

slot0.OpReqSwitchFleetDone = function(slot0, slot1)
	local slot2
	slot2 = nowWorld()

	slot2:GetActiveMap():UpdateFleetIndex(table.indexof(slot2.fleets, slot2:GetFleet(slot1.id)))
	slot1_0.wsMap:UpdateRangeVisible(false)
	slot0:OpInteractive()
end

slot0.OpStory = function(slot0_1, slot1, slot2, slot3, slot4, slot5_1)
	local slot7
	slot7 = pg.NewStoryMgr.GetInstance()

	slot7:PlayForWorld(slot1, slot4, function (slot0, slot1)
		slot0_1:OpDone()
		existCall(slot5_1, slot1)
	end, slot2, false, tobool(slot4), slot3)
end

slot0.OpTriggerSign = function(slot0_1, slot1, slot2_1, slot3)
	local slot5, slot6, slot7, slot4_1
	assert(slot2_1:IsSign())
	slot0_1:OpDone()

	if slot2_1:IsAvatar() then
		slot4_1 = slot1_0.wsMap:GetAttachment(slot2_1.row, slot2_1.column, slot2_1.type)
		slot5 = slot1_0.wsMap:GetFleet()

		if slot2_1.column ~= slot5.fleet.column then
			slot6 = slot4_1:GetModelAngles()
			slot6.y = slot2_1.column < slot5.fleet.column and 0 or 180

			slot4_1:UpdateModelAngles(slot6)

			slot7 = slot5:GetModelAngles()
			slot7.y = 180 - slot6.y

			slot5:UpdateModelAngles(slot7)
		end
	end

	slot4_1 = {}

	_.each(slot2_1:GetEventEffects(), function (slot0_2)
		local slot2_2
		slot2_2 = slot0_2.effect_paramater

		if slot0_2.effect_type == WorldMapAttachment.EffectEventStoryOptionClient then
			local slot3_2, slot4_2
			slot3_2 = slot2_2[1]
			slot4_2 = slot0_2.autoflag[1]

			if slot4_2 and WorldConst.CheckWorldStorySkip(slot3_2) then
				table.insert(slot4_1, function (slot0)
					slot0(slot4_2)
				end)
			else
				table.insert(slot4_1, function (slot0)
					local slot1, slot2, slot3, slot4, slot5, slot6
					slot1 = slot0_1
					slot2 = slot1
					slot1 = slot1.OpStory
					slot3 = slot3_2
					slot4 = true
					slot5 = true

					if nowWorld().isAutoFight and true then
						slot6 = slot4_2 and {
							slot4_2
						}

						if not slot6 then
							slot6 = false
						end
					end

					slot1(slot2, slot3, slot4, slot5, slot6, slot0)
				end)
			end

			table.insert(slot4_1, function (slot0, slot1_3)
				local slot2
				assert(slot1_3, "without option in story:" .. slot2_2[1])

				slot2 = _.detect(slot2_2[2], function (slot0)
					return slot0[1] == slot1_3
				end)

				if slot2 and slot2[2] > 0 then
					slot0_1:OpTriggerEvent(slot1_0:NewMapOp({
						attachment = slot2_1,
						effect = pg.world_effect_data[slot2[2]]
					}), slot0)
				else
					slot0()
				end
			end)

			return
		end

		table.insert(slot4_1, function (slot0)
			slot0_1:OpTriggerEvent(slot1_0:NewMapOp({
				attachment = slot2_1,
				effect = slot0_2
			}), slot0)
		end)
	end)
	seriesAsync(slot4_1, slot3)
end

slot0.OpShowMarkOverview = function(slot0_1, slot1, slot2_1)
	slot1_0:emit(WorldMediator.OnOpenLayer, Context.New({
		mediator = WorldOverviewMediator,
		viewComponent = WorldOverviewLayer,
		data = {
			info = slot1
		},
		onRemoved = function ()
			slot0_1:OpDone()

			return existCall(slot2_1)
		end
	}))
end

slot0.OpFocusTargetEntrance = function(slot0, slot1_1)
	local slot2
	slot0:OpDone()

	slot2 = {}

	if slot1_0:GetInMap() then
		table.insert(slot2, function (slot0)
			slot1_0:QueryTransport(slot0)
		end)
	end

	seriesAsync(slot2, function ()
		slot1_0:EnterTransportWorld(slot1_1)
	end)
end

slot0.OpShowOrderPanel = function(slot0)
	local slot1
	slot0:OpDone()

	slot1 = nowWorld()

	slot1_0:ShowSubView("OrderPanel", {
		slot1:GetActiveEntrance(),
		slot1:GetActiveMap(),
		slot1_0.wsMapRight.wsCompass:GetAnchorEulerAngles()
	})
end

slot0.OpShowScannerPanel = function(slot0, slot1, slot2)
	slot0:OpDone()
	slot1_0:ShowSubView("ScannerPanel", {
		nowWorld():GetActiveMap(),
		slot1_0.wsDragProxy
	}, {
		slot1,
		slot2
	})
end

slot0.OpMoveCamera = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5
	slot3_1 = slot1_0:DoTopBlock(slot3_1)
	slot4 = {}

	if slot1 > 0 then
		for slot9, slot10_1 in ipairs(slot1_0.wsMap.map:FindAttachments(WorldMapAttachment.TypeEvent, slot1)) do
			table.insert(slot4, {
				focusPos = function ()
					return slot1_0.wsMap:GetAttachment(slot10_1.row, slot10_1.column, slot10_1.type).transform.position
				end,
				row = slot10_1.row,
				column = slot10_1.column
			})
		end
	else
		local slot5_1
		slot5_1 = slot1_0.wsMap
		slot5_1 = slot5_1:GetFleet()

		table.insert(slot4, {
			focusPos = function ()
				return slot5_1.transform.position
			end,
			row = slot5_1.fleet.row,
			column = slot5_1.fleet.column
		})
	end

	slot5 = {}

	for slot9, slot10_1_1 in ipairs(slot4) do
		table.insert(slot5, function (slot0)
			slot1_0.wsMapRight:UpdateCompossView(slot10_1_1.row, slot10_1_1.column)
			slot0()
		end)
		table.insert(slot5, function (slot0)
			slot1_0.wsDragProxy:Focus(slot10_1_1.focusPos(), nil, LeanTweenType.easeInOutSine, slot0)
		end)
		table.insert(slot5, function (slot0)
			slot1_0.wsTimer:AddInMapTimer(slot0, slot2_1, 1):Start()
		end)
	end

	seriesAsync(slot5, function ()
		slot0_1:OpDone()

		return existCall(slot3_1)
	end)
end

slot0.OpMoveCameraTarget = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot3_1 = slot1_0:DoTopBlock(slot3_1)

	if not slot1_1 then
		slot4 = slot1_0.wsMap:GetFleet()
		slot1_1 = {
			row = slot4.fleet.row,
			column = slot4.fleet.column
		}
	end

	slot4 = {}

	table.insert(slot4, function (slot0)
		slot1_0.wsMapRight:UpdateCompossView(slot1_1.row, slot1_1.column)
		slot0()
	end)
	table.insert(slot4, function (slot0)
		slot1_0.wsDragProxy:Focus(slot1_0.wsMap:GetCell(slot1_1.row, slot1_1.column).transform.position, nil, LeanTweenType.easeInOutSine, slot0)
	end)
	table.insert(slot4, function (slot0)
		slot1_0.wsTimer:AddInMapTimer(slot0, slot2_1, 1):Start()
	end)
	seriesAsync(slot4, function ()
		slot0_1:OpDone()

		return existCall(slot3_1)
	end)
end

slot0.OpShakePlane = function(slot0_1, slot1, slot2, slot3, slot4, slot5_1)
	local slot6
	slot6 = slot1_0.wsDragProxy

	slot6:ShakePlane(slot1, slot2, slot3, slot4, function ()
		slot0_1:OpDone()

		if slot5_1 then
			slot5_1()
		end
	end)
end

slot0.OpAttachmentAnim = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = slot1_1.attachment
	slot4_1 = slot1_0.wsMap
	slot4_1 = slot4_1:GetAttachment(slot3.row, slot3.column, slot3.type)

	seriesAsync({
		function (slot0)
			slot4_1:PlayModelAction(slot1_1.anim, slot1_1.duration, slot0)
		end
	}, function ()
		slot4_1:FlushModelAction()
		slot0_1:OpDone()
		slot2_1()
	end)
end

slot0.OpFleetAnim = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = slot1_0.wsMap.map
	slot4_1 = slot1_0.wsMap
	slot4_1 = slot4_1:GetFleet(slot3:GetFleet(slot1_1.id))

	seriesAsync({
		function (slot0)
			slot4_1:PlayModelAction(slot1_1.anim, slot1_1.duration, slot0)
		end
	}, function ()
		slot4_1:FlushModelAction()
		slot0_1:OpDone()
		slot2_1()
	end)
end

slot0.OpFlash = function(slot0_1, slot1, slot2, slot3, slot4, slot5_1)
	local slot7, slot9, slot6_1
	slot6_1 = slot1_0.rtTop
	slot6_1 = slot6_1:Find("flash")

	setActive(slot6_1, true)
	setImageColor(slot6_1, slot4)
	setImageAlpha(slot6_1, 0)

	slot7 = slot1_0.wsTimer

	slot7:AddInMapTween(LeanTween.alpha(slot6_1, slot4.a, slot1).uniqueId)

	slot7 = slot1_0.wsTimer
	slot9 = LeanTween.alpha(slot6_1, 0, slot3)
	slot9 = slot9:setDelay(slot1 + slot2)

	slot7:AddInMapTween(slot9:setOnComplete(System.Action(function ()
		setActive(slot6_1, false)
		slot0_1:OpDone()
		slot5_1()
	end)).uniqueId)
end

slot0.OpReqBox = function(slot0, slot1, slot2)
	assert(slot2 and slot2.type == WorldMapAttachment.TypeBox)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqBox,
		id = slot1.id,
		attachment = slot2
	}))
end

slot0.OpReqBoxDone = function(slot0, slot1)
	slot1:Apply()
	slot0:OpInteractive()
end

slot0.OpSetInMap = function(slot0, slot1, slot2)
	slot0:OpDone()
	slot1_0:SetInMap(slot1, slot2)
end

slot0.OpSwitchInMap = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot1_0:DisplayMap()
		slot1_0:DisplayMapUI()
		slot1_0:UpdateMapUI()

		return slot0()
	end)
	table.insert(slot2, function (slot0)
		slot1_0:EaseInMapUI(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot0_1:OpDone()

		return slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.OpSwitchOutMap = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot1_0:EaseOutMapUI(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot1_0:HideMap()
		slot1_0:HideMapUI()

		return slot0()
	end)
	table.insert(slot2, function (slot0)
		slot0_1:OpDone()

		return slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.OpSwitchInWorld = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot1_0:DisplayAtlas()
		slot1_0:DisplayAtlasUI()

		return slot0()
	end)
	table.insert(slot2, function (slot0)
		slot1_0:EaseInAtlasUI(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot0_1:OpDone()

		return slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.OpSwitchOutWorld = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot1_0:EaseOutAtlasUI(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot1_0:HideAtlas()
		slot1_0:HideAtlasUI()

		return slot0()
	end)
	table.insert(slot2, function (slot0)
		slot0_1:OpDone()

		return slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.OpRedeploy = function(slot0_1)
	local slot1, slot3, slot4, slot2_1
	slot0_1:OpDone()

	slot1 = nowWorld()
	slot2_1 = slot1:GetActiveMap()

	if underscore.any(slot2_1:GetNormalFleets(), function (slot0)
		return #slot0:GetCarries() > 0
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_redeploy_3"))

		return
	end

	if slot2_1:CheckFleetSalvage(true) then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("world_catsearch_fleetcheck"),
			onYes = function ()
				slot2_1.salvageAutoResult = true

				slot0_1:OpInteractive()
			end
		})
	else
		slot3, slot4 = slot1:BuildFormationIds()

		slot0_1:OpOpenScene(SCENE.WORLD_FLEET_SELECT, {
			type = slot3,
			fleets = slot4
		})
	end
end

slot0.OpKillWorld = function(slot0_1)
	local slot1, slot2
	slot1 = getProxy(ContextProxy)

	slot1:getContextByMediator(WorldMediator).onRemoved = function ()
		pg.m02:sendNotification(GAME.WORLD_KILL)
	end

	slot2 = slot1_0

	slot2:ExitWorld(function ()
		slot0_1:OpDone()
	end, true)
end

slot0.OpReqMaintenance = function(slot0, slot1)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqMaintenance,
		id = slot1
	}))
end

slot0.OpReqMaintenanceDone = function(slot0_1, slot1)
	local slot2, slot5, slot8
	slot1:Apply()

	slot2 = nowWorld()

	_.each(slot2:GetFleets(), function (slot0)
		slot0:ClearDamageLevel()

		slot4 = true

		for slot4, slot5 in ipairs(slot0:GetShips(slot4)) do
			slot5:Repair()
		end
	end)

	slot5 = slot2.staminaMgr

	slot5:ConsumeStamina(slot2:CalcOrderCost(WorldConst.OpReqMaintenance))

	slot8 = pg.TimeMgr.GetInstance()

	slot2:SetReqCDTime(WorldConst.OpReqMaintenance, slot8:GetServerTime())

	slot5 = slot1_0.wsMap

	slot5:UpdateRangeVisible(false)
	slot0_1:OpShowAllFleetHealth(function ()
		slot0_1:OpInteractive()
	end)
end

slot0.OpReqVision = function(slot0)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqVision
	}))
end

slot0.OpReqVisionDone = function(slot0, slot1)
	local slot2
	slot1:Apply()

	slot2 = nowWorld()

	slot2.staminaMgr:ConsumeStamina(slot2:CalcOrderCost(WorldConst.OpReqVision))
	slot2:SetReqCDTime(WorldConst.OpReqVision, pg.TimeMgr.GetInstance():GetServerTime())
	slot2:GetActiveMap():UpdateVisionFlag(true)
	slot1_0.wsMap:UpdateRangeVisible(false)
	slot0:OpInteractive()
end

slot0.OpReqPressingMap = function(slot0)
	local slot1
	slot1 = nowWorld():GetActiveMap()

	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqPressingMap,
		id = slot1:GetFleet().id,
		arg1 = slot1.id
	}))
end

slot0.OpReqPressingMapDone = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot6, slot5_1
	slot3 = slot2
	slot4 = slot1_1.arg1
	slot5_1 = nowWorld()

	if slot5_1:GetMap(slot4):CheckMapPressingDisplay() then
		table.insert(slot3, 1, function (slot0)
			slot1_0:BuildCutInAnim("WorldPressingWindow", slot0)
		end)
	end

	slot6 = slot5_1:GetPressingAward(slot4)

	if slot6 and slot6.flag then
		local slot8_1
		slot8_1 = pg.world_event_complete[slot6.id].event_reward_slgbuff

		if #slot8_1 > 1 then
			local slot9_1
			slot9_1 = {
				id = slot8_1[1],
				floor = slot8_1[2],
				before = slot5_1:GetGlobalBuff(slot8_1[1]):GetFloor()
			}

			if slot5_1.isAutoFight then
				slot5_1:AddAutoInfo("buffs", slot9_1)
			else
				table.insert(slot3, function (slot0)
					slot1_0:ShowSubView("GlobalBuff", {
						slot9_1,
						slot0
					})
				end)
			end

			table.insert(slot3, function (slot0)
				slot5_1:AddGlobalBuff(slot8_1[1], slot8_1[2])
				slot0()
			end)
		end
	end

	seriesAsync(slot3, function ()
		slot1_1:Apply()
		slot1_0.wsMap:UpdateRangeVisible(false)
		slot0_1:OpInteractive()
	end)
end

slot0.OpReqEnterPort = function(slot0)
	local slot1, slot2
	slot1 = nowWorld()
	slot2 = slot1:GetActiveMap():GetPort()

	if slot2:IsOpen(slot1:GetRealm(), slot1:GetProgress()) then
		slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
			op = WorldConst.OpReqEnterPort
		}))
	else
		pg.TipsMgr.GetInstance():ShowTips("port is not open: " .. slot2.id)
	end
end

slot0.OpReqEnterPortDone = function(slot0, slot1)
	slot1:Apply()
	slot1_0:OpenPortLayer()
end

slot0.OpReqCatSalvage = function(slot0, slot1)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqCatSalvage,
		id = slot1 or nowWorld():GetActiveMap():CheckFleetSalvage()
	}))
end

slot0.OpReqCatSalvageDone = function(slot0_1, slot1_1, slot2)
	local slot3, slot4_1
	slot3 = slot2
	slot4_1 = nowWorld()

	if not slot4_1.isAutoFight then
		table.insert(slot3, 1, function (slot0)
			pg.NewStoryMgr.GetInstance():Play(pg.gameset.world_catsearch_completed.description[slot4_1:GetFleet(slot1_1.id):GetRarityState() > 0 and 2 or 1], slot0, true)
		end)
	end

	seriesAsync(slot3, function ()
		slot1_1:Apply()
		slot0_1:OpInteractive()
	end)
end

slot0.OpReqSkipBattle = function(slot0, slot1)
	slot1_0:emit(WorldMediator.OnMapOp, slot1_0:NewMapOp({
		op = WorldConst.OpReqSkipBattle,
		id = slot1
	}))
end

slot0.OpReqSkipBattleDone = function(slot0, slot1)
	slot1:Apply()
	slot0:OpInteractive()
end

slot0.OpPlaySound = function(slot0, slot1, slot2)
	slot1_0:PlaySound(slot1, slot2)
end

slot0.OpGuide = function(slot0, slot1, slot2, slot3)
	local slot4
	slot0:OpDone()

	slot4 = WorldGuider.GetInstance()

	if slot4:PlayGuide(slot4:SpecialCheck(slot1), slot2 == 1 and true or false, slot3) then
		nowWorld():TriggerAutoFight(false)
	end
end

slot0.OpTaskGoto = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot2_1
	slot0_1:OpDone()

	slot2_1 = nowWorld()
	slot3 = slot2_1:GetTaskProxy():getTaskById(slot1)

	if slot3:GetFollowingAreaId() then
		slot0_1:OpShowMarkOverview({
			mode = "Task",
			taskId = slot1
		})
	else
		local slot6_1
		if slot2_1:GetActiveEntrance().id ~= slot3:GetFollowingEntrance() then
			local slot4_1, slot5_1
			slot4_1 = slot3:GetFollowingEntrance()
			slot5_1 = slot2_1:GetAtlas()
			slot5_1 = slot5_1:GetTaskDic(slot3.id)
			slot6 = slot1_0

			slot6:QueryTransport(function ()
				local slot0, slot1, slot2, slot3
				slot0 = slot1_0
				slot1 = slot0
				slot0 = slot0.EnterTransportWorld
				slot2 = {
					entrance = slot2_1:GetEntrance(slot4_1)
				}
				slot3 = slot5_1[slot4_1] and {
					"task_chapter"
				}
				slot2.mapTypes = slot3 or {
					"complete_chapter",
					"base_chapter"
				}

				slot0(slot1, slot2)
			end)

			return
		end

		slot4 = slot3.config.task_goto
		slot5 = slot3.config.following_random
		slot6_1 = slot2_1:GetActiveMap()

		if #slot5 > 0 and not _.any(slot5, function (slot0)
			return slot0 == slot6_1.id
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_task_goto0"))

			return
		end

		if not slot4[1] then
			return
		elseif slot4[1] == 1 then
			slot7 = {}

			for slot11, slot12_1 in ipairs(slot4[2]) do
				assert(pg.world_effect_data[slot12_1], "without effect: " .. slot12_1)
				table.insert(slot7, function (slot0)
					slot0_1:OpTriggerEvent(slot1_0:NewMapOp({
						op = WorldConst.OpActionTaskGoto,
						effect = pg.world_effect_data[slot12_1]
					}), slot0)
				end)
			end

			seriesAsync(slot7, function ()
				slot0_1:OpInteractive()
			end)
		elseif slot4[1] == 2 then
			slot7 = checkExist(slot2_1:GetActiveMap(), {
				"GetPort"
			})
			slot8 = slot2_1:GetRealm()

			if slot8 == checkExist(slot7, {
				"GetRealm"
			}) and checkExist(slot7, {
				"IsOpen",
				{
					slot8,
					slot2_1:GetProgress()
				}
			}) then
				slot0_1:OpRedeploy()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_redeploy_1"))

				return
			end
		elseif slot4[1] == 3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_task_goto3"))

			return
		else
			assert(false, "goto info error:" .. slot4[1])

			return
		end
	end
end

slot0.OpShowAllFleetHealth = function(slot0, slot1)
	slot0:OpDone()

	if slot1_0:GetInMap() then
		for slot5, slot6 in ipairs(slot1_0.wsMap.wsMapFleets) do
			slot6:DisplayHealth()
		end
	end

	return existCall(slot1)
end

slot0.OpAutoSubmitTask = function(slot0, slot1)
	slot1_0:emit(WorldMediator.OnAutoSubmitTask, slot1)
end

slot0.OpAutoSubmitTaskDone = function(slot0, slot1)
	slot0:OpInteractive()
end

slot0.OpTrapGravityAnim = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = slot1_0

	slot3:ClearMoveQueue()

	slot3 = slot1_0.wsMap
	slot3 = slot3:GetAttachment(slot1.row, slot1.column, slot1.type)

	slot3:TrapAnimDisplay(function ()
		slot0_1:OpDone()
		existCall(slot2_1)
	end)
end

slot0.OpAutoFightSeach = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot7, slot12, slot13, slot1_1, slot2_1
	slot0_1:OpDone()

	slot1_1 = nowWorld()
	slot2_1 = slot1_1:GetActiveMap()
	slot3 = slot2_1:GetFleet()
	slot4 = slot2_1:GetLongMoveRange(slot3)
	slot5 = nil
	slot6 = 0

	for slot10_1, slot11_1 in ipairs(slot4) do
		slot12 = slot2_1:GetCell(slot11_1.row, slot11_1.column)
		slot13 = slot12
		slot12 = slot12.GetEventAttachment(slot13)
		slot13 = slot12 and slot12:GetEventAutoPri()

		if slot13 and slot6 < slot13 and slot2_1:CheckEventAutoTrigger(slot12) then
			slot5 = slot11_1
			slot6 = slot13
		end
	end

	if slot5 then
		slot0_1:OpLongMoveFleet(slot3, slot5.row, slot5.column)
	elseif slot3:IsCatSalvage() then
		slot5 = slot4[1]

		slot0_1:OpLongMoveFleet(slot3, slot5.row, slot5.column)
	else
		local slot8_1
		slot7 = {}
		slot8_1 = false

		if slot1_1.isAutoSwitch then
			local slot9_1, slot10_1, slot11_1
			slot9_1 = {
				event_1 = {
					"auto_switch_wait",
					"world_planning_stop_event"
				},
				event_2 = {
					"auto_switch_wait_2",
					"world_planning_stop_event2"
				},
				event_3 = {
					nil,
					"world_planning_stop_event3"
				}
			}
			slot10_1 = slot2_1:FindAttachments(WorldMapAttachment.TypeEvent)

			slot11_1 = function(slot0)
				if slot0[1] and PlayerPrefs.GetInt(slot0[1], 0) == 0 then
					return false
				else
					local slot1_2
					slot1_2 = {}

					for slot5, slot6 in ipairs(pg.gameset[slot0[2]].description) do
						slot1_2[slot6] = true
					end

					return underscore.any(slot10_1, function (slot0)
						return slot0:IsAlive() and slot1_2[slot0.id]
					end)
				end
			end

			slot13 = PlayerPrefs.GetInt("auto_switch_mode", 0)

			switch(slot13, {
				[WorldSwitchPlanningLayer.MODE_DIFFICULT] = function ()
					slot8_1 = slot2_1.isPressing and not underscore.any({
						"event_1",
						"event_2"
					}, function (slot0)
						return slot11_1(slot9_1[slot0])
					end)
				end,
				[WorldSwitchPlanningLayer.MODE_SAFE] = function ()
					local slot0
					slot0 = PlayerPrefs.GetString("auto_switch_difficult_safe", "only") == "only" and World.ReplacementMapType(slot1_1:GetActiveEntrance(), slot2_1) == "base_chapter"
					slot8_1 = slot2_1.isPressing and (slot0 or not underscore.any({
						"event_1",
						"event_2"
					}, function (slot0)
						return slot11_1(slot9_1[slot0])
					end))
				end,
				[WorldSwitchPlanningLayer.MODE_TREASURE] = function ()
					slot8_1 = World.ReplacementMapType(slot1_1:GetActiveEntrance(), slot2_1) ~= "teasure_chapter" or not underscore.any({
						"event_1",
						"event_3"
					}, function (slot0)
						return slot11_1(slot9_1[slot0])
					end)
				end
			})
		end

		if slot8_1 then
			table.insert(slot7, function (slot0)
				slot0_1:OpAutoSwitchMap(slot0)
			end)
		end

		seriesAsync(slot7, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_tip_bigworld_suspend"))
			slot1_1:TriggerAutoFight(false)
			slot0_1:OpInteractive()
		end)
	end
end

slot0.OpAutoSwitchMap = function(slot0, slot1)
	local slot10, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot0:OpDone()

	slot2_1 = nowWorld()
	slot3_1 = slot2_1:GetAtlas()
	slot4_1 = slot2_1:GetActiveEntrance()
	slot5_1 = slot2_1:GetActiveMap()
	slot6_1 = false
	slot7_1, slot8_1 = nil
	slot10 = PlayerPrefs.GetInt("auto_switch_mode", 0)

	switch(slot10, {
		[WorldSwitchPlanningLayer.MODE_DIFFICULT] = function ()
			local slot0, slot1, slot5, slot7
			slot0 = underscore.values(slot3_1.entranceDic)

			slot5 = function(slot0)
				return slot0.id
			end

			table.sort(slot0, CompareFuncs({
				function (slot0)
					return slot0:GetBaseMap():GetDanger()
				end,
				slot5
			}))

			slot1 = PlayerPrefs.GetString("auto_switch_difficult_base", "all")

			for slot5, slot6 in ipairs(slot0) do
				if slot3_1.transportDic[slot6.id] then
					slot7 = slot6:GetBaseMap()

					if slot7:GetPressingLevel() > 0 and not slot7.isPressing and slot7:IsMapOpen() and WorldSwitchPlanningLayer.checkDifficultValid(slot1, slot7:GetDanger()) and not slot7_1 then
						slot8_1 = slot6
						slot7_1 = slot7

						break
					end
				end
			end
		end,
		[WorldSwitchPlanningLayer.MODE_SAFE] = function ()
			local slot2
			slot2 = PlayerPrefs.GetString("auto_switch_difficult_safe", "only")

			switch(slot2, {
				all = function ()
					local slot0, slot1, slot7
					slot0 = slot2_1:GetActiveEntrance()
					slot1 = {}

					for slot5, slot6 in pairs(slot3_1.entranceDic) do
						if slot6 ~= slot0 and slot3_1.transportDic[slot6.id] and slot6:GetBaseMap().isPressing and #slot6.config.complete_chapter > 0 then
							slot7 = slot2_1:GetMap(slot6.config.complete_chapter[1])

							if slot7:IsMapOpen() then
								table.insert(slot1, {
									slot6,
									slot7
								})
							end
						end
					end

					if #slot1 > 0 then
						slot8_1, slot7_1 = unpack(slot1[math.floor(math.random() * #slot1) + 1])
					end
				end,
				only = function ()
					local slot0, slot1
					slot8_1 = slot4_1
					slot0 = slot8_1:GetBaseMapId()
					slot1 = slot8_1.config.complete_chapter[1]

					assert(slot0 and slot1)

					if slot5_1.id == slot0 then
						slot7_1 = slot2_1:GetMap(slot1)
					elseif slot5_1.id == slot1 then
						slot7_1 = slot2_1:GetMap(slot0)
					else
						assert(false)
					end
				end
			})
		end,
		[WorldSwitchPlanningLayer.MODE_TREASURE] = function ()
			local slot1, slot2, slot6, slot8, slot9
			if World.ReplacementMapType(slot4_1, slot5_1) == "teasure_chapter" then
				slot6_1 = true

				return
			end

			slot1 = slot2_1
			slot1 = slot1:GetInventoryProxy()
			slot1 = underscore.map(underscore.filter(underscore.map(slot1:GetItemsByType(WorldItem.UsageWorldMap), function (slot0)
				return slot0.id
			end), function (slot0)
				return pg.world_item_data_template[slot0].usage_arg[1] ~= 1
			end), function (slot0)
				local slot1, slot2
				slot1 = slot2_1:FindTreasureEntrance(slot0)
				slot2 = nil

				for slot6, slot7 in ipairs(slot1.config.teasure_chapter) do
					if slot0 == slot7[1] then
						slot2 = slot7[2]

						break
					end
				end

				return {
					slot2_1:GetMap(slot2),
					slot1
				}
			end)

			slot6 = function(slot0)
				return slot0[1].id
			end

			table.sort(slot1, CompareFuncs({
				function (slot0)
					return slot0[1]:GetDanger()
				end,
				slot6
			}))

			slot2 = PlayerPrefs.GetString("auto_switch_difficult_treasure", "all")

			for slot6, slot7 in ipairs(slot1) do
				slot8, slot9 = unpack(slot7)

				if slot3_1.transportDic[slot9.id] and slot8:IsMapOpen() and WorldSwitchPlanningLayer.checkDifficultValid(slot2, slot8:GetDanger()) and not slot7_1 then
					slot8_1 = slot9
					slot7_1 = slot8

					break
				end
			end
		end
	})

	if slot6_1 then
		slot0:OpReqJumpOut(slot5_1.gid, true)
	elseif not slot7_1 then
		slot2_1:TriggerAutoSwitch(false)
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip1"))

		return existCall(slot1)
	elseif not slot7_1.isCost and slot2_1.staminaMgr:GetTotalStamina() < slot7_1.config.enter_cost then
		slot2_1:TriggerAutoSwitch(false)
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip2"))

		return existCall(slot1)
	else
		nowWorld():TriggerAutoSwitch(true)

		if slot7_1.active then
			nowWorld():TriggerAutoFight(true)
			slot0:OpSetInMap(true)
		else
			slot0:OpTransport(slot8_1, slot7_1)
		end
	end
end

return slot0
