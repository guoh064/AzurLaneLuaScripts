slot0 = class("FleetAIAction")

slot0.Ctor = function(slot0_1, slot1)
	slot0_1.actType = slot1.act_type
	slot0_1.line = {
		row = slot1.ai_pos.row,
		column = slot1.ai_pos.column
	}

	if slot1.target_pos and slot1.target_pos.row < 9999 and slot1.target_pos.column < 9999 then
		slot0_1.target = {
			row = slot1.target_pos.row,
			column = slot1.target_pos.column
		}
	end

	slot0_1.shipUpdate = _.map(slot1.ship_update, function (slot0)
		return {
			id = slot0.id,
			hpRant = slot0.hp_rant
		}
	end)
	slot0_1.cellUpdates = {}

	_.each(slot1.map_update, function (slot0)
		if slot0.item_type ~= ChapterConst.AttachNone and slot0.item_type ~= ChapterConst.AttachBorn and slot0.item_type ~= ChapterConst.AttachBorn_Sub and (slot0.item_type ~= ChapterConst.AttachStory or slot0.item_data ~= ChapterConst.StoryTrigger) then
			table.insert(slot0_1.cellUpdates, slot0.item_type == ChapterConst.AttachChampion and ChapterChampionPackage.New(slot0) or ChapterCell.New(slot0))
		end
	end)

	slot0_1.commanderSkillEffectId = slot1.commander_skill_effect_id
end

slot0.applyTo = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:getFleet(FleetType.Normal, slot0.line.row, slot0.line.column)

	if slot3 then
		return slot0:applyToFleet(slot1, slot3, slot2)
	end

	return false, "can not find any fleet at: [" .. slot0.line.row .. ", " .. slot0.line.column .. "]"
end

slot0.applyToFleet = function(slot0_1, slot1_1, slot2, slot3)
	local slot5, slot4_1
	if not slot2:isValid() then
		return false, "fleet " .. slot2.id .. " is invalid."
	end

	slot4_1 = 0

	if slot1_1:isPlayingWithBombEnemy() then
		if not slot3 then
			_.each(slot0_1.cellUpdates, function (slot0)
				local slot1, slot2
				slot1 = slot1_1:getChapterCell(slot0.row, slot0.column)

				if slot1.flag == ChapterConst.CellFlagActive and slot0.flag == ChapterConst.CellFlagDisabled then
					slot2 = pg.specialunit_template[slot1.attachmentId]

					assert(slot2, "specialunit_template not exist: " .. slot1.attachmentId)

					slot1_1.modelCount = slot1_1.modelCount + slot2.enemy_point
				end

				slot1_1:mergeChapterCell(slot0)

				slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyAttachment)
			end)
		end
	elseif slot0_1.target then
		slot5 = _.detect(slot0_1.cellUpdates, function (slot0)
			return slot0.row == slot0_1.target.row and slot0.column == slot0_1.target.column
		end)

		if not slot3 then
			if slot0_1.shipUpdate then
				_.each(slot0_1.shipUpdate, function (slot0)
					slot1_1:updateFleetShipHp(slot0.id, slot0.hpRant)
				end)

				slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyFleet)
			end

			if slot5 then
				if isa(slot5, ChapterChampionPackage) then
					slot1_1:mergeChampion(slot5)

					slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyChampion)
				else
					slot1_1:mergeChapterCell(slot5)

					slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyAttachment)
				end

				slot4_1 = bit.bor(slot4_1, ChapterConst.DirtyFleet)
			end
		end
	end

	return true, slot4_1
end

slot0.PlayAIAction = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot6, slot8, slot10, slot11
	slot4 = slot1_1:getFleetIndex(FleetType.Normal, slot0_1.line.row, slot0_1.line.column)

	assert(slot4)

	if slot1_1:isPlayingWithBombEnemy() then
		slot6 = slot1_1:getMapShip(slot1_1.fleets[slot4])

		slot2_1.viewComponent:doPlayStrikeAnim(slot6, slot6:GetMapStrikeAnim(), slot3_1)
	elseif slot0_1.actType == ChapterConst.ActType_Poison then
		slot3_1()
	else
		if slot0_1.target then
			local slot5_1, slot7_1, slot9_1
			slot5_1 = slot1_1.fleets[slot4]
			slot6 = _.detect(slot0_1.cellUpdates, function (slot0)
				return slot0.row == slot0_1.target.row and slot0.column == slot0_1.target.column
			end)

			assert(slot6, "can not find cell")

			if slot6.attachment == ChapterConst.AttachLandbase then
				if pg.land_based_template[slot6.attachmentId].type == ChapterConst.LBCoastalGun then
					slot8 = slot1_1:getMapShip(slot5_1)

					slot2_1.viewComponent:doPlayStrikeAnim(slot8, slot8:GetMapStrikeAnim(), slot3_1)
				else
					assert(false)
				end

				return
			end

			slot7_1 = "-" .. slot6.data / 100 .. "%"
			slot8 = slot0_1.commanderSkillEffectId
			slot9_1 = slot5_1:getSkill(slot8)

			assert(slot9_1, "can not find skill: " .. slot8)

			slot10 = slot5_1:findCommanderBySkillId(slot8)

			assert(slot10, "command can not find by skill id: " .. slot8)

			slot11 = slot2_1.viewComponent

			slot11:doPlayCommander(slot10, function ()
				local slot0, slot2, slot4, slot1_2
				if slot9_1:GetType() == FleetSkill.TypeAirStrikeDodge then
					slot2_1.viewComponent:easeAvoid(slot2_1.viewComponent.grid.cellFleets[slot5_1.id].tf.position, slot3_1)

					return
				elseif slot9_1:GetType() == FleetSkill.TypeAttack then
					slot0 = slot9_1
					slot1_2 = nil

					switch(slot0:GetArgs()[1], {
						airfight = function ()
							slot1_2 = "AirStrikeUI"
						end,
						torpedo = function ()
							slot1_2 = "SubTorpedoUI"
						end,
						cannon = function ()
							slot1_2 = "CannonUI"
						end
					})
					assert(slot1_2)

					slot2 = slot2_1.viewComponent
					slot4 = slot1_1

					slot2:doPlayStrikeAnim(slot4:getStrikeAnimShip(slot5_1, slot1_2), slot1_2, function ()
						slot2_1.viewComponent:strikeEnemy(slot0_1.target, slot7_1, slot3_1)
					end)

					return
				else
					slot1_2 = false

					assert(slot1_2)
				end
			end)

			return
		end

		slot3_1()
	end
end

return slot0
