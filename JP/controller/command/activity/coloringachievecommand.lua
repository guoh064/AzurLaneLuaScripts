slot0 = class("ColoringAchieveCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.id
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(26002, {
		act_id = slot2.activityId,
		id = slot4_1
	}, 26003, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)
			slot2 = getProxy(ColoringProxy)
			slot3 = slot2:getColorGroup(slot4_1)

			slot3:setDrops(slot1)
			slot3:setState(ColorGroup.StateAchieved)
			slot2:checkState()
			slot0_1:sendNotification(GAME.COLORING_ACHIEVE_DONE, {
				drops = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("coloring_achieve", slot0.result))
		end
	end)
end

return slot0
