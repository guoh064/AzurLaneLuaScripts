slot0 = class("Dorm3dChatCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(Dorm3dChatProxy)

	if slot2_1.operation == Dorm3dChatProxy.APARTMENT_CHAT_REPLY then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(28028, {
			type = 1,
			ship_id = slot2_1.characterId,
			id = slot2_1.topicId,
			chat_id = slot2_1.wordId,
			value = slot2_1.replyId
		}, 28029, function (slot0)
			local slot1
			if slot0.result == 0 then
				slot3_1:SetTopicReaded(slot2_1.topicId, 0)
				slot3_1:UpdateTopicDisplayWordList(slot2_1.topicId, slot2_1.wordId, slot2_1.replyId)

				if slot2_1.isRedPacket then
					slot1 = PlayerConst.addTranDrop(slot0.drop_list)

					slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP_DONE, {
						operation = slot2_1.operation,
						awards = slot1,
						redPacketId = slot2_1.replyId
					})
				else
					slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP_DONE, {
						operation = slot2_1.operation
					})
				end

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == Dorm3dChatProxy.APARTMENT_CHAT_SET_SKIN then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(28030, {
			ship_id = slot2_1.characterId,
			back_id = slot2_1.skinId
		}, 28031, function (slot0)
			if slot0.result == 0 then
				slot3_1:SetChatSkin(slot2_1.characterId, slot2_1.skinId)
				slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == Dorm3dChatProxy.APARTMENT_CHAT_SET_CARE then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(28032, {
			ship_id = slot2_1.characterId,
			value = slot2_1.care
		}, 28033, function (slot0)
			if slot0.result == 0 then
				slot3_1:GetCharacterChatById(slot2_1.characterId):SetCare(slot2_1.care)
				slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == Dorm3dChatProxy.APARTMENT_CHAT_SET_TOPIC then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(28034, {
			ship_id = slot2_1.characterId,
			comm_id = slot2_1.topicId
		}, 28035, function (slot0)
			if slot0.result == 0 then
				slot3_1:SetCurrentTopic(slot2_1.topicId)
				slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == Dorm3dChatProxy.APARTMENT_CHAT_SET_READTIP then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(28026, {
			type = 1,
			ship_id = slot2_1.characterId,
			id_list = slot2_1.topicIdList
		}, 28027, function (slot0)
			if slot0.result == 0 then
				if slot2_1.topicIdList and #slot2_1.topicIdList > 0 then
					for slot4, slot5 in ipairs(slot2_1.topicIdList) do
						slot3_1:SetTopicReaded(slot5, 1)
					end
				end

				slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == Dorm3dChatProxy.APARTMENT_CHAT_TRIGGER_EVENT then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(28023, {
			event_list = slot2_1.eventList
		}, 28024, function (slot0)
			if slot0.result == 0 then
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
