slot0 = class("Dorm3dInsPhoneOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot5, slot2_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3 = getProxy(Dorm3dInsProxy)
	slot4_1 = _.detect(slot3:GetPhoneListByGroup(slot2_1.groupId), function (slot0)
		return slot0.id == slot2_1.id
	end)

	if not slot4_1 then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(28026, {
		type = 2,
		ship_id = slot2_1.groupId,
		id_list = {
			slot2_1.id
		}
	}, 28027, function (slot0)
		if slot0.result == 0 then
			slot4_1:MarkRead()
			slot0_1:sendNotification(GAME.DORM3D_INS_PHONE_OP_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
