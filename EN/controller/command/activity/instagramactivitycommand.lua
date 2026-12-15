slot0 = class("InstagramActivityCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(InstagramProxy)

	if ActivityConst.INSTAGRAM_OP_ACTIVE == slot2_1.cmd then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11701, {
			cmd = 1,
			id = slot2_1.arg1
		}, 11702, function (slot0)
			if slot0.result == 0 then
				slot3_1:UpdateMessage(Instagram.New(slot0.data))
				slot3_1:AddInstagramTimer()
				slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP_DONE, {
					cmd = slot2_1.cmd,
					id = slot2_1.arg1
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif ActivityConst.INSTAGRAM_OP_LIKE == slot2_1.cmd or ActivityConst.INSTAGRAM_OP_MARK_READ == slot2_1.cmd or ActivityConst.INSTAGRAM_OP_UPDATE == slot2_1.cmd or ActivityConst.INSTAGRAM_OP_SHARE == slot2_1.cmd then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11701, {
			id = slot2_1.arg1,
			cmd = slot2_1.cmd
		}, 11702, function (slot0)
			local slot1
			if slot0.result == 0 then
				if ActivityConst.INSTAGRAM_OP_MARK_READ == slot2_1.cmd then
					slot1 = nil
					slot1 = (pg.activity_ins_template[slot2_1.arg1].type ~= InstagramConst.INSTAGRAM_TYPE.OFFICIAL_ACCOUNT or slot3_1:GetOfficialAccounts()[slot2_1.arg1]) and slot3_1:GetMessageById(slot2_1.arg1)
					slot1.isRead = true

					slot3_1:UpdateMessage(slot1)
				elseif ActivityConst.INSTAGRAM_OP_SHARE ~= slot2_1.cmd then
					slot3_1:UpdateMessage(Instagram.New(slot0.data))
				end

				slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP_DONE, {
					cmd = slot2_1.cmd,
					id = slot2_1.arg1
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif ActivityConst.INSTAGRAM_OP_COMMENT == slot2_1.cmd then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11703, {
			id = slot2_1.arg1,
			discuss = slot2_1.arg2,
			index = slot2_1.arg3
		}, 11704, function (slot0)
			if slot0.result == 0 then
				slot3_1:UpdateMessage(Instagram.New(slot0.data))
				slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP_DONE, {
					cmd = slot2_1.cmd,
					id = slot2_1.arg1
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end
end

return slot0
