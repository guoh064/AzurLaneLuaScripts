slot0 = class("TransportAIAction")

slot0.Ctor = function(slot0, slot1)
	local slot2
	slot0.line = {
		row = slot1.ai_pos.row,
		column = slot1.ai_pos.column
	}
	slot0.movePath = _.map(slot1.move_path, function (slot0)
		return {
			row = slot0.row,
			column = slot0.column
		}
	end)
	slot2 = _.detect(slot1.map_update, function (slot0)
		return slot0.item_type == ChapterConst.AttachTransport
	end)
	slot0.hp = slot2 and slot2.item_data
end

slot0.applyTo = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:getFleet(FleetType.Transport, slot0.line.row, slot0.line.column)

	if slot3 then
		return slot0:applyToFleet(slot1, slot3, slot2)
	end

	return false, "can not find any transport at: [" .. slot0.line.row .. ", " .. slot0.line.column .. "]"
end

slot0.applyToFleet = function(slot0, slot1_1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = 0

	if not slot2:isValid() then
		return false, "fleet " .. slot2.id .. " is invalid."
	end

	slot5 = 0

	if #slot0.movePath > 0 then
		if _.any(slot0.movePath, function (slot0)
			local slot1
			slot1 = slot1_1:getChapterCell(slot0.row, slot0.column)

			return not slot1 or not slot1:IsWalkable()
		end) then
			return false, "invalide move path"
		end

		if not slot3 then
			slot6 = slot0.movePath[#slot0.movePath]
			slot2.line = {
				row = slot6.row,
				column = slot6.column
			}
			slot5 = bit.bor(slot5, ChapterConst.DirtyFleet, ChapterConst.DirtyAttachment, ChapterConst.DirtyChampionPosition)
		end
	end

	if slot0.hp and not slot3 then
		slot2:setRestHp(slot0.hp)

		slot5 = bit.bor(slot5, ChapterConst.DirtyFleet)
		slot6 = slot1_1:getChapterCell(slot2.line.row, slot2.line.column)

		if slot6 and slot6.attachment == ChapterConst.AttachBox and slot6.flag ~= ChapterConst.CellFlagDisabled and pg.box_data_template[slot6.attachmentId].type == ChapterConst.BoxTorpedo then
			slot6.flag = ChapterConst.CellFlagDisabled

			slot1_1:clearChapterCell(slot6.row, slot6.column)

			slot5 = bit.bor(slot5, ChapterConst.DirtyAttachment)
		end
	end

	return true, slot5
end

slot0.PlayAIAction = function(slot0, slot1, slot2, slot3)
	local slot4, slot6
	slot4 = slot1:getFleetIndex(FleetType.Transport, slot0.line.row, slot0.line.column)

	if slot4 then
		if #slot0.movePath > 0 then
			slot2.viewComponent.grid:moveTransport(slot4, slot0.movePath, Clone(slot0.movePath), slot3)
		else
			slot5 = slot1.fleets[slot4]
			slot6 = slot1:getChapterCell(slot5.line.row, slot5.line.column)

			if slot6 and slot6.attachment == ChapterConst.AttachBox and slot6.flag ~= ChapterConst.CellFlagDisabled and pg.box_data_template[slot6.attachmentId].type == ChapterConst.BoxTorpedo then
				slot2.viewComponent:doPlayTorpedo(slot3)

				return
			end

			slot3()
		end
	end
end

return slot0
