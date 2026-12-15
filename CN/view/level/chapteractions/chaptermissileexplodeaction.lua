slot0 = class("ChapterMissileExplodeAction")

slot0.Ctor = function(slot0, slot1)
	slot0.actType = slot1.act_type
	slot0.line = {
		row = slot1.ai_pos.row,
		column = slot1.ai_pos.column
	}
	slot0.shipUpdate = _.map(slot1.ship_update, function (slot0)
		return {
			id = slot0.id,
			hpRant = slot0.hp_rant
		}
	end)
	slot0.cellFlagUpdates = _.map(slot1.cell_flag_list, function (slot0)
		return {
			row = slot0.pos.row,
			column = slot0.pos.column,
			flag_list = _.map(slot0.flag_list, function (slot0)
				return slot0
			end)
		}
	end)
	slot0.cellUpdates = _.map(slot1.map_update, function (slot0)
		if slot0.item_type ~= ChapterConst.AttachNone and slot0.item_type ~= ChapterConst.AttachBorn and slot0.item_type ~= ChapterConst.AttachBorn_Sub and (slot0.item_type ~= ChapterConst.AttachStory or slot0.item_data ~= ChapterConst.StoryTrigger) then
			return slot0.item_type == ChapterConst.AttachChampion and ChapterChampionPackage.New(slot0) or ChapterCell.New(slot0)
		end
	end)
end

slot0.SetTargetLine = function(slot0, slot1)
	slot0.targetLine = slot1
	slot0.flagStrategy = true
end

slot0.applyTo = function(slot0, slot1_1, slot2)
	local slot4
	if not slot2 then
		local slot3_1
		slot3_1 = 0
		slot4 = 0

		if #slot0.cellFlagUpdates > 0 then
			_.each(slot0.cellFlagUpdates, function (slot0)
				local slot1
				slot1 = slot1_1:getChapterCell(slot0.row, slot0.column)

				if slot1 then
					slot1:updateFlagList(slot0)
				else
					slot1 = ChapterCell.New(slot0)
				end

				slot1_1:updateChapterCell(slot1)
			end)

			slot3_1 = bit.bor(slot3_1, ChapterConst.DirtyCellFlag, ChapterConst.DirtyWeather)
		end

		if #slot0.cellUpdates > 0 then
			_.each(slot0.cellUpdates, function (slot0)
				if isa(slot0, ChapterChampionPackage) then
					slot3_1 = bit.bor(slot3_1, slot1_1:mergeChampion(slot0) and ChapterConst.DirtyChampionPosition or ChapterConst.DirtyChampion)
				else
					slot1_1:mergeChapterCell(slot0)

					slot3_1 = bit.bor(slot3_1, ChapterConst.DirtyAttachment)
				end
			end)

			slot4 = bit.bor(slot4, ChapterConst.DirtyAutoAction)
		end

		if #slot0.shipUpdate > 0 then
			_.each(slot0.shipUpdate, function (slot0)
				slot1_1:updateFleetShipHp(slot0.id, slot0.hpRant)
			end)

			slot3_1 = bit.bor(slot3_1, ChapterConst.DirtyFleet)
		end

		return true, slot3_1, slot4
	end

	return true
end

slot0.PlayAIAction = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4_1
	slot4_1 = nil

	if slot0_1.targetLine then
		slot4_1 = {
			slot0_1.targetLine
		}
	else
		local slot5_1
		slot5_1 = function(slot0)
			local slot1, slot2
			slot1 = slot1_1
			slot2 = slot1
			slot1 = slot1.GetRawChapterCell(slot2, slot0.row, slot0.column)

			return slot1 and table.contains(slot1:GetFlagList(), ChapterConst.FlagMissleAiming) and not table.contains(slot0.flag_list, ChapterConst.FlagMissleAiming)
		end

		slot4_1 = _.filter(slot0_1.cellFlagUpdates, function (slot0)
			return slot5_1(slot0)
		end)
	end

	seriesAsync({
		function (slot0_2)
			local slot1
			if not slot0_1.flagStrategy then
				return slot0_2()
			end

			slot1 = slot2_1.viewComponent

			slot1:doPlayAnim("MissileStrikeBar", function (slot0)
				setActive(slot0, false)
				slot0_2()
			end)
		end,
		function (slot0)
			table.ParallelIpairsAsync(slot4_1, function (slot0, slot1, slot2)
				slot2_1.viewComponent.grid:PlayMissileExplodAnim(slot1, slot2)
			end, slot0)
		end,
		function (slot0)
			table.ParallelIpairsAsync(slot0_1.cellUpdates, function (slot0, slot1, slot2)
				local slot3
				if ChapterConst.IsBossCell(slot1) then
					slot2_1.viewComponent.grid:PlayShellFx(slot1)
					slot2()
				else
					slot3 = slot1_1:GetRawChapterCell(slot1.row, slot1.column)

					slot2_1.viewComponent:strikeEnemy(slot1, "-" .. (slot1.data - (slot3 and slot3.data or 0)) / 100 .. "%", slot2)
				end
			end, slot0)
		end,
		function (slot0)
			slot2_1.viewComponent.levelStageView:SwitchBottomStagePanel(false)
			slot2_1.viewComponent.grid:HideMissileAimingMark()
			slot0()
		end,
		slot3
	})
end

return slot0
