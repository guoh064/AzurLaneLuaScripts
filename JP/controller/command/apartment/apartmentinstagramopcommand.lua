slot0 = class("ApartmentInstagramOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4, slot5, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1.op
	slot4 = getProxy(Dorm3dInsProxy)
	slot5 = _.detect(slot4:GetInstagramList(slot2_1.shipId), function (slot0)
		return slot0.id == slot2_1.id
	end)

	if not slot5 then
		return
	end

	if slot3 == Instagram3Dorm.OP_DISCUSS then
		slot0:HandleDiscuss(slot5, slot2_1)
	elseif slot3 == Instagram3Dorm.OP_READ then
		slot0:HandleRead(slot5, slot2_1)
	elseif slot3 == Instagram3Dorm.OP_LIKE then
		slot0:HandleLike(slot5, slot2_1)
	elseif slot3 == Instagram3Dorm.OP_SHARE then
		slot0:HandleShare(slot5, slot2_1)
	elseif slot3 == Instagram3Dorm.OP_EXIT then
		slot0:HandleExit(slot5, slot2_1)
	end
end

slot0.HandleDiscuss = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(28028, {
		ship_id = slot2_1.shipId,
		type = slot2_1.op,
		id = slot2_1.id,
		chat_id = slot2_1.commentId,
		value = slot2_1.index
	}, 28029, function (slot0)
		if slot0.result == 0 then
			slot1_1:MarkReply(slot2_1.commentId, slot2_1.index)
			slot0_1:sendNotification(GAME.APARTMENT_INS_OP_DONE, {
				op = slot2_1.op
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleRead = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(28026, {
		ship_id = slot2_1.shipId,
		type = slot2_1.op,
		id_list = {
			slot2_1.id
		}
	}, 28027, function (slot0)
		if slot0.result == 0 then
			slot1_1:MarkRead()
			slot0_1:sendNotification(GAME.APARTMENT_INS_OP_DONE, {
				op = slot2_1.op
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleLike = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(28026, {
		ship_id = slot2_1.shipId,
		type = slot2_1.op,
		id_list = {
			slot2_1.id
		}
	}, 28027, function (slot0)
		if slot0.result == 0 then
			slot1_1:MarkLike()
			slot0_1:sendNotification(GAME.APARTMENT_INS_OP_DONE, {
				op = slot2_1.op
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleShare = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(28026, {
		ship_id = slot2_1.shipId,
		type = slot2_1.op,
		id_list = {
			slot2_1.id
		}
	}, 28027, function (slot0)
		if slot0.result == 0 then
			pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeInstagram)
			slot0_1:sendNotification(GAME.APARTMENT_INS_OP_DONE, {
				op = slot2_1.op
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleExit = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(28026, {
		ship_id = slot2_1.shipId,
		type = slot2_1.op,
		id_list = {
			slot2_1.id
		}
	}, 28027, function (slot0)
		if slot0.result == 0 then
			slot1_1:SetExitTime(pg.TimeMgr.GetInstance():GetServerTime())
			slot0_1:sendNotification(GAME.APARTMENT_INS_OP_DONE, {
				op = slot2_1.op
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
