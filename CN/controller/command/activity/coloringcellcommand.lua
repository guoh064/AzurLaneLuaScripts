slot0 = class("ColoringCellCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.id
	slot5_1 = slot2.cells
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(26004, {
		act_id = slot2.activityId,
		id = slot4_1,
		cell_list = slot5_1
	}, 26005, function (slot0)
		local slot1, slot5
		if slot0.result == 0 then
			local slot2_2, slot3_2, slot4_2
			slot1 = getProxy(ColoringProxy)
			slot2_2 = slot1:getColorItems()
			slot3_2 = slot1:getColorGroup(slot4_1)
			slot4_2 = slot3_2:getConfig("color_id_list")

			_.each(slot5_1, function (slot0)
				local slot1
				slot3_2:setFill(slot0.row, slot0.column, slot0.color)

				if not slot3_2:canBeCustomised() and slot0.color > 0 then
					slot1 = slot4_2[slot0.color]
					slot2_2[slot1] = math.max(slot2_2[slot1] - 1, 0)
				end
			end)

			slot5 = slot1:checkState()

			slot0_1:sendNotification(GAME.COLORING_CELL_DONE, {
				cells = slot5_1,
				stateChange = slot5
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(errorTip("coloring_cell", slot0.result))
	end)
end

return slot0
