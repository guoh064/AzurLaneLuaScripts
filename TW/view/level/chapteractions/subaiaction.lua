slot0 = class("SubAIAction")

slot0.Ctor = function(slot0_1, slot1)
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

	slot0_1.movePath = _.map(slot1.move_path, function (slot0)
		return {
			row = slot0.row,
			column = slot0.column
		}
	end)
	slot0_1.cellUpdates = {}

	_.each(slot1.map_update, function (slot0)
		if slot0.item_type ~= ChapterConst.AttachNone and slot0.item_type ~= ChapterConst.AttachBorn and slot0.item_type ~= ChapterConst.AttachBorn_Sub and (slot0.item_type ~= ChapterConst.AttachStory or slot0.item_data ~= ChapterConst.StoryTrigger) then
			table.insert(slot0_1.cellUpdates, slot0.item_type == ChapterConst.AttachChampion and ChapterChampionPackage.New(slot0) or ChapterCell.New(slot0))
		end
	end)
end

slot0.applyTo = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:getFleet(FleetType.Submarine, slot0.line.row, slot0.line.column)

	if slot3 then
		return slot0:applyToFleet(slot1, slot3, slot2)
	end

	return false, "can not find any submarine at: [" .. slot0.line.row .. ", " .. slot0.line.column .. "]"
end

slot0.applyToFleet = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot5
	slot4 = 0

	if not slot2:isValid() then
		return false, "fleet " .. slot2.id .. " is invalid."
	end

	if slot0_1.target then
		if slot2.restAmmo <= 0 then
			return false, "lack ammo of fleet."
		end

		slot5 = _.detect(slot0_1.cellUpdates, function (slot0)
			return slot0.row == slot0_1.target.row and slot0.column == slot0_1.target.column
		end)

		if not slot5 then
			return false, "can not find cell update at: [" .. slot0_1.target.row .. ", " .. slot0_1.target.column .. "]"
		end

		if not slot3 then
			if isa(slot5, ChapterChampionPackage) then
				slot1_1:mergeChampion(slot5)

				slot4 = bit.bor(slot4, ChapterConst.DirtyChampion)
			else
				slot1_1:mergeChapterCell(slot5)

				slot4 = bit.bor(slot4, ChapterConst.DirtyAttachment)
			end

			slot2.restAmmo = slot2.restAmmo - 1
			slot4 = bit.bor(slot4, ChapterConst.DirtyFleet)
		end
	elseif #slot0_1.movePath > 0 then
		if _.any(slot0_1.movePath, function (slot0)
			local slot1
			slot1 = slot1_1:getChapterCell(slot0.row, slot0.column)

			return not slot1 or not slot1:IsWalkable()
		end) then
			return false, "invalide move path"
		end

		if not slot3 then
			slot5 = slot0_1.movePath[#slot0_1.movePath]
			slot2.line = {
				row = slot5.row,
				column = slot5.column
			}
			slot4 = bit.bor(slot4, ChapterConst.DirtyFleet)
		end
	end

	return true, slot4
end

slot0.PlayAIAction = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot6, slot7, slot10
	slot4 = slot1:getFleetIndex(FleetType.Submarine, slot0_1.line.row, slot0_1.line.column)

	if slot4 then
		if slot0_1.target then
			local slot9_1
			slot6 = _.detect(slot0_1.cellUpdates, function (slot0)
				return slot0.row == slot0_1.target.row and slot0.column == slot0_1.target.column
			end)
			slot7 = slot1:GetRawChapterCell(slot6.row, slot6.column)
			slot9_1 = "-" .. (slot6.data - (slot7 and slot7.data or 0)) / 100 .. "%"
			slot10 = slot1.fleets[slot4]:getShips(false)[1]

			slot2_1.viewComponent:doPlayStrikeAnim(slot10, slot10:GetMapStrikeAnim(), function ()
				slot2_1.viewComponent:strikeEnemy(slot0_1.target, slot9_1, slot3_1)
			end)

			return
		end

		if #slot0_1.movePath > 0 then
			slot2_1.viewComponent.grid:moveSub(slot4, slot0_1.movePath, nil, slot3_1)
		else
			slot3_1()
		end
	end
end

return slot0
