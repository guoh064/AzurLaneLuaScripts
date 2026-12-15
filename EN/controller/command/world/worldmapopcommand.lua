slot0 = class("WorldMapOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot2_1
	slot2_1 = slot1:getBody()

	assert(slot2_1.class == WorldMapOp, "command parameter should be type of WorldMapOp")

	slot6 = {
		act = slot2_1.op,
		group_id = slot2_1.id or 0,
		act_arg_1 = slot2_1.arg1,
		act_arg_2 = slot2_1.arg2,
		pos_list = slot2_1.locations or {}
	}

	pg.ConnectionMgr.GetInstance():Send(33103, slot6, 33104, function (slot0)
		local slot1, slot3, slot4, slot5
		if slot0.result == 0 then
			slot1 = getProxy(WorldProxy)

			assert(nowWorld():GetActiveMap(), "active map not exist.")

			slot2_1.drops = PlayerConst.addTranDrop(slot0.drop_list)
			slot2_1.updateAttachmentCells = slot1:NetBuildMapAttachmentCells(slot0.pos_list)
			slot2_1.fleetAttachUpdates = slot1:NetBuildFleetAttachUpdate(slot0.pos_list)
			slot2_1.terrainUpdates = slot1:NetBulidTerrainUpdate(slot0.land_list)
			slot2_1.fleetUpdates = slot1:NetBuildFleetUpdate(slot0.group_update)
			slot2_1.shipUpdates = slot1:NetBuildShipUpdate(slot0.ship_update)
			slot2_1.salvageUpdates = slot1:NetBuildSalvageUpdate(slot0.cmd_collection_list)

			WorldConst.DebugPrintAttachmentCell("Op is " .. slot2_1.op, slot2_1.updateAttachmentCells)
			slot1:NetUpdateAchievements(slot0.target_list)

			if slot2_1.op == WorldConst.OpReqMoveFleet then
				slot0_1:BuildFleetMove(slot0.move_path, slot2_1)
			elseif slot2_1.op == WorldConst.OpReqRetreat then
				slot2_1.childOps = slot0_1:BuildAIAction(slot0)
			elseif slot2_1.op == WorldConst.OpReqEvent then
				slot3 = slot2_1.effect
				slot4 = slot3.effect_type
				slot5 = slot3.effect_paramater

				if slot4 == WorldMapAttachment.EffectEventTeleport or slot4 == WorldMapAttachment.EffectEventTeleportBack then
					slot0_1:BuildTransfer(slot0, slot2_1)
				elseif slot4 == WorldMapAttachment.EffectEventProgress then
					slot2_1.childOps = slot0_1:BuildProgressAction(slot5[1])
				elseif slot4 == WorldMapAttachment.EffectEventBlink1 or slot4 == WorldMapAttachment.EffectEventBlink2 then
					slot2_1.childOps = slot0_1:BuildBlinkAction(slot2_1.attachment, slot2_1.updateAttachmentCells)
				end
			elseif slot2_1.op == WorldConst.OpReqTransport then
				slot0_1:BuildTransfer(slot0, slot2_1)
			elseif slot2_1.op == WorldConst.OpReqJumpOut then
				slot0_1:BuildTransfer(slot0, slot2_1)
			elseif slot2_1.op == WorldConst.OpReqRound then
				slot2_1.childOps = slot0_1:BuildAIAction(slot0)
			elseif slot2_1.op == WorldConst.OpReqBox then
				-- Nothing
			end
		else
			if slot0.result == 130 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_stamina_not_enough"))
			elseif slot2_1.op == WorldConst.OpReqRetreat then
				pg.TipsMgr.GetInstance():ShowTips(i18n("no_way_to_escape"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("world_map_op_error_", slot0.result))
			end

			if slot2_1.op == WorldConst.OpReqEvent then
				WorldConst.Print(slot2_1.attachment:DebugPrint())
			end
		end

		slot0_1:sendNotification(GAME.WORLD_MAP_OP_DONE, {
			result = slot0.result,
			mapOp = slot2_1
		})
	end)
end

slot0.BuildAIAction = function(slot0, slot1)
	local slot2, slot9
	slot2 = {}
	slot3 = getProxy(WorldProxy)

	for slot7, slot8 in ipairs(slot1.ai_act_list) do
		slot9 = {}
		slot9 = (slot8.type ~= WorldMapAttachment.TypeFleet or slot0:BuildFleetAction(slot8)) and (slot8.type ~= WorldMapAttachment.TypeTrap or slot0:BuildTrapAction(slot8)) and slot0:BuildAttachmentAction(slot8)
		slot9[#slot9].shipUpdates = slot3:NetBuildShipUpdate(slot8.ship_update)
		slot9[#slot9].fleetAttachUpdates = slot3:NetBuildFleetAttachUpdate(slot8.pos_list)
		slot2 = table.mergeArray(slot2, slot9)
	end

	return slot2
end

slot0.BuildTransfer = function(slot0, slot1, slot2)
	slot2.entranceId = slot1.enter_map_id
	slot2.destMapId = slot1.id.random_id
	slot2.destGridId = slot1.id.template_id
	slot2.staminaUpdate = {
		slot1.action_power,
		slot1.action_power_extra
	}
end

slot0.BuildFleetMove = function(slot0, slot1, slot2)
	local slot3, slot6
	slot3 = {}

	if #slot1 > 0 then
		slot4 = nowWorld():GetActiveMap()
		slot5 = slot4:GetFleet()
		slot6 = slot2.updateAttachmentCells
		slot2.updateAttachmentCells = {}
		slot3 = table.mergeArray(slot3, slot0:BuildFleetMoveAction(slot1, slot4, slot5.id, slot5.row, slot5.column, slot6, true))
	elseif slot2.trap == WorldBuff.TrapVortex then
		slot4 = WBank:Fetch(WorldMapOp)
		slot4.op = WorldConst.OpActionFleetAnim
		slot4.id = slot2.id
		slot4.anim = WorldConst.ActionYun
		slot4.duration = 2

		table.insert(slot3, slot4)
	end

	slot2.path = underscore.to_array(slot1)
	slot2.childOps = slot3
end

slot0.BuildFleetPath = function(slot0, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot5_1 = nowWorld()
	slot5_1 = slot5_1:GetActiveMap()
	slot6_1 = slot5_1:GetFleet(slot3_1.id)

	_.each(slot1_1, function (slot0)
		slot0.duration = slot0.duration * slot6_1:GetStepDurationRate()
	end)

	slot7_1 = {}
	slot8_1 = {}
	slot9_1 = {}
	slot10_1 = slot6_1:GetCarries()
	slot11_1 = _.map(slot10_1, function (slot0)
		return slot6_1:BuildCarryPath(slot0, slot2_1, slot1_1)
	end)

	_.each(slot1_1, function (slot0)
		local slot2, slot3, slot7, slot8, slot12, slot13, slot14, slot1_2
		slot1_2 = WBank:Fetch(WorldMapOp)
		slot1_2.op = WorldConst.OpActionMoveStep
		slot1_2.id = slot3_1.id
		slot1_2.pos = {
			row = slot0.row,
			column = slot0.column
		}
		slot1_2.updateAttachmentCells = {}
		slot1_2.hiddenCells = {}
		slot1_2.hiddenAttachments = {}

		if #slot10_1 > 0 then
			slot1_2.updateCarryItems = {}

			for slot5, slot6 in ipairs(slot10_1) do
				slot7 = slot11_1[#slot1_2.updateCarryItems + 1]
				slot8 = WPool:Get(WorldCarryItem)

				slot8:Setup(slot6.id)
				slot8:UpdateOffset(slot7[#slot7_1 + 1].row - slot0.row, slot7[#slot7_1 + 1].column - slot0.column)
				table.insert(slot1_2.updateCarryItems, slot8)
			end
		end

		slot2 = slot5_1.theme
		slot7 = slot0.column
		slot3 = slot5_1:GetFOVRange(slot6_1, slot0.row, slot7)

		for slot7 = slot0.row - slot3, slot0.row + slot3 do
			for slot11 = slot0.column - slot3, slot0.column + slot3 do
				slot12 = slot5_1:GetCell(slot7, slot11)
				slot13 = slot7 .. "_" .. slot11

				if slot12 and not slot12.discovered and WorldConst.InFOVRange(slot0.row, slot0.column, slot7, slot11, slot3) and not slot8_1[slot13] then
					slot8_1[slot13] = true

					table.insert(slot1_2.hiddenCells, slot12)
					table.insert(slot9_1, {
						row = slot12.row,
						column = slot12.column
					})
					_.each(slot12.attachments, function (slot0)
						if slot0:ShouldMarkAsLurk() then
							table.insert(slot1_2.hiddenAttachments, slot0)
						end
					end)

					slot14 = WorldMapCell.GetName(slot12.row, slot12.column)

					if slot4_1[slot14] then
						_.each(slot4_1[slot14].attachmentList, function (slot0)
							if slot0:ShouldMarkAsLurk() then
								table.insert(slot1_2.hiddenAttachments, slot0)
							end
						end)

						slot1_2.updateAttachmentCells[slot14] = slot4_1[slot14]
						slot4_1[slot14] = nil
					end
				end
			end
		end

		table.insert(slot7_1, slot1_2)
	end)

	slot3_1.stepOps = slot7_1
	slot3_1.path = slot1_1
	slot3_1.pos = {
		row = slot2_1.row,
		column = slot2_1.column
	}
	slot3_1.locations = slot9_1
end

slot0.BuildFleetAction = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = nowWorld():GetActiveMap()
	slot3 = slot2:FindFleet(slot1.ai_pos.row, slot1.ai_pos.column)

	assert(slot3, "fleet not exist at: " .. slot1.ai_pos.column .. ", " .. slot1.ai_pos.column)

	slot4 = getProxy(WorldProxy):NetBuildMapAttachmentCells(slot1.pos_list)
	slot5 = nil

	if #slot1.move_path > 0 then
		slot5 = slot0:BuildFleetMoveAction(slot1.move_path, slot2, slot3.id, slot3.row, slot3.column, slot4)
	else
		slot6 = WBank:Fetch(WorldMapOp)
		slot6.op = WorldConst.OpActionUpdate
		slot6.updateAttachmentCells = slot4
		slot5 = {
			slot6
		}
	end

	return slot5
end

slot0.BuildFleetMoveAction = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	local slot8, slot9, slot10, slot12, slot13, slot19, slot20, slot24
	slot8 = {}
	slot9 = slot7 and WorldMapCell.TerrainNone
	slot9 = slot9 or slot2:GetCell(slot4, slot5):GetTerrain()
	slot10 = slot2:GetCell(slot4, slot5).terrainStrong
	slot11 = {
		row = slot4,
		column = slot5
	}
	slot12 = 0
	slot13 = {}

	for slot17, slot18 in ipairs(slot1) do
		slot19 = slot2:GetCell(slot18.row, slot18.column)
		slot20 = slot19:GetTerrain()

		table.insert(slot13, {
			row = slot18.row,
			column = slot18.column,
			terrain = slot9,
			duration = WorldConst.GetTerrainMoveStepDuration(slot9)
		})

		slot21, slot22, slot23 = nil

		if slot9 == WorldMapCell.TerrainWind and slot12 + slot10 > #slot13 then
			slot21 = true
		elseif slot9 ~= slot20 then
			slot22 = true
		elseif slot20 == WorldMapCell.TerrainWind then
			slot23 = true
		end

		if slot17 == #slot1 or slot22 then
			slot12 = 0
			slot24 = WBank:Fetch(WorldMapOp)
			slot24.op = WorldConst.OpActionFleetMove
			slot24.id = slot3
			slot24.arg1 = slot18.row
			slot24.arg2 = slot18.column

			slot0:BuildFleetPath(slot13, slot11, slot24, slot6)

			if slot17 == #slot1 then
				slot24.updateAttachmentCells = slot6
			end

			table.insert(slot8, slot24)

			slot11 = {
				row = slot18.row,
				column = slot18.column
			}
			slot13 = {}
		elseif slot23 then
			slot12 = slot12 + slot10
		end

		if not slot21 then
			slot9 = slot20
			slot10 = slot19.terrainStrong
		end
	end

	return slot8
end

slot0.BuildAttachmentAction = function(slot0, slot1)
	local slot6, slot7, slot9
	slot3 = slot1.ai_pos.row
	slot4 = slot1.ai_pos.column
	slot6 = nowWorld():GetActiveMap():GetCell(slot3, slot4):FindAliveAttachment(WorldMapAttachment.TypeEnemyAI)

	assert(slot6, "attachment not exist at: " .. slot3 .. ", " .. slot4)

	slot7 = {}
	slot8 = WBank:Fetch(WorldMapOp)
	slot8.op = WorldConst.OpActionCameraMove
	slot8.attachment = slot6

	table.insert(slot7, slot8)

	slot9 = WBank:Fetch(WorldMapOp)
	slot9.updateAttachmentCells = getProxy(WorldProxy):NetBuildMapAttachmentCells(slot1.pos_list)

	if #slot1.move_path > 0 then
		slot9.op = WorldConst.OpActionAttachmentMove
		slot9.attachment = slot6

		slot0:BuildAttachmentActionPath(slot1.move_path, slot9)
	else
		slot9.op = WorldConst.OpActionUpdate
	end

	table.insert(slot7, slot9)

	return slot7
end

slot0.BuildAttachmentActionPath = function(slot0, slot1, slot2)
	slot3 = nowWorld()

	assert(slot3:GetActiveMap(), "active map not exist.")

	slot2.path = underscore.map(slot1, function (slot0)
		return {
			row = slot0.row,
			column = slot0.column,
			duration = WorldConst.GetTerrainMoveStepDuration(WorldMapCell.TerrainNone)
		}
	end)
	slot2.pos = {
		row = slot2.attachment.row,
		column = slot2.attachment.column
	}
end

slot0.BuildTrapAction = function(slot0, slot1)
	slot3 = slot1.ai_pos.row
	slot4 = slot1.ai_pos.column
	slot6 = nowWorld():GetActiveMap():GetCell(slot3, slot4):FindAliveAttachment(WorldMapAttachment.TypeTrap)

	assert(slot6, "attachment not exist at: " .. slot3 .. ", " .. slot4)

	slot7 = {}
	slot8 = WBank:Fetch(WorldMapOp)
	slot8.op = WorldConst.OpActionCameraMove
	slot8.attachment = slot6

	table.insert(slot7, slot8)

	slot9 = WBank:Fetch(WorldMapOp)
	slot9.op = WorldConst.OpActionTrapGravityAnim
	slot9.attachment = slot6

	table.insert(slot7, slot9)

	return slot7
end

slot0.BuildBlinkAction = function(slot0, slot1_1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot3 = {}
	slot4 = slot1_1:GetSpEventType()
	slot5 = slot2[WorldMapCell.GetName(slot1_1.row, slot1_1.column)]
	slot6 = nil

	for slot10, slot11 in pairs(slot2) do
		if _.any(slot11.attachmentList, function (slot0)
			return slot0.type == slot1_1.type and slot0.id == slot1_1.id
		end) then
			slot6 = slot11

			break
		end
	end

	if slot4 == WorldMapAttachment.SpEventHaibao then
		slot7 = WBank
		slot7 = slot7:Fetch(WorldMapOp)
		slot7.op = WorldConst.OpActionAttachmentAnim
		slot7.attachment = slot1_1
		slot7.anim = WorldConst.ActionVanish
		slot7.updateAttachmentCells = {
			[WorldMapCell.GetName(slot5.pos.row, slot5.pos.column)] = slot5,
			[WorldMapCell.GetName(slot6.pos.row, slot6.pos.column)] = slot6
		}
		slot2[WorldMapCell.GetName(slot5.pos.row, slot5.pos.column)] = nil
		slot2[WorldMapCell.GetName(slot6.pos.row, slot6.pos.column)] = nil

		table.insert(slot3, slot7)

		slot8 = WBank
		slot8 = slot8:Fetch(WorldMapOp)
		slot8.op = WorldConst.OpActionAttachmentAnim
		slot8.attachment = _.detect(slot6.attachmentList, function (slot0)
			return slot0.type == slot1_1.type and slot0.id == slot1_1.id
		end)
		slot8.anim = WorldConst.ActionAppear

		table.insert(slot3, slot8)
	elseif slot4 == WorldMapAttachment.SpEventFufen then
		slot7 = nowWorld():GetActiveMap()
		slot8, slot9 = slot7:FindAIPath({
			row = slot1_1.row,
			column = slot1_1.column
		}, {
			row = slot6.pos.row,
			column = slot6.pos.column
		})

		if slot8 < PathFinding.PrioObstacle then
			slot10 = WBank:Fetch(WorldMapOp)
			slot10.op = WorldConst.OpActionAttachmentMove
			slot10.attachment = slot1_1

			slot0:BuildAttachmentActionPath(slot9, slot10)
			table.insert(slot3, slot10)
		end
	end

	return slot3
end

slot0.BuildProgressAction = function(slot0, slot1)
	local slot3, slot2_1, slot4_1
	slot2_1 = {}
	slot3 = nowWorld()
	slot4_1 = slot3:GetRealm()

	if slot3:GetProgress() < slot1 then
		_.each(WorldConst.FindStageTemplates(slot1), function (slot0)
			if slot0 and #slot0.stage_effect[slot4_1] > 0 then
				_.each(slot0.stage_effect[slot4_1], function (slot0)
					local slot1, slot2
					slot1 = pg.world_effect_data[slot0]

					assert(slot1, "world_effect_data not exist: " .. slot0)

					slot2 = WBank:Fetch(WorldMapOp)
					slot2.op = WorldConst.OpActionEventEffect
					slot2.effect = slot1

					table.insert(slot2_1, slot2)
				end)
			end
		end)
	end

	return slot2_1
end

return slot0
