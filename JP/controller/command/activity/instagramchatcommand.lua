slot0 = class("InstagramChatCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(InstagramChatProxy)

	if slot2_1.operation == ActivityConst.INSTAGRAM_CHAT_GET_DATA then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11710, {
			type = 0
		}, 11711, function (slot0)
			local slot1
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.groups) do
				table.insert(slot1, InstagramChat.New(slot6))
			end

			slot3_1:SetChatList(slot1)
			slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
				operation = slot2_1.operation
			})

			if slot2_1.callback then
				slot2_1.callback()
			end
		end)
	elseif slot2_1.operation == ActivityConst.INSTAGRAM_CHAT_REPLY then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11712, {
			chat_group_id = slot2_1.topicId,
			chat_id = slot2_1.wordId,
			value = slot2_1.replyId
		}, 11713, function (slot0)
			local slot1
			if slot0.result == 0 then
				slot3_1:SetTopicOperationTime(slot2_1.topicId, slot0.op_time)
				slot3_1:SetTopicReaded(slot2_1.topicId, 0)
				slot3_1:UpdateTopicDisplayWordList(slot2_1.topicId, slot2_1.wordId, slot2_1.replyId)

				if slot2_1.isRedPacket then
					slot1 = PlayerConst.addTranDrop(slot0.drop_list)

					slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
						operation = slot2_1.operation,
						awards = slot1,
						redPacketId = slot2_1.replyId
					})
				else
					slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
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
	elseif slot2_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_SKIN then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11714, {
			group_id = slot2_1.characterId,
			skin_id = slot2_1.skinId
		}, 11715, function (slot0)
			if slot0.result == 0 then
				slot3_1:SetChatSkin(slot2_1.characterId, slot2_1.skinId)
				slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_CARE then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11716, {
			group_id = slot2_1.characterId,
			value = slot2_1.care
		}, 11717, function (slot0)
			if slot0.result == 0 then
				slot3_1:GetCharacterChatById(slot2_1.characterId):SetCare(slot2_1.care)
				slot3_1:SortChatList()
				slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_TOPIC then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11718, {
			chat_group_id = slot2_1.topicId
		}, 11719, function (slot0)
			if slot0.result == 0 then
				slot3_1:SetCurrentTopic(slot2_1.topicId)
				slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_READTIP then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11720, {
			chat_group_id_list = slot2_1.topicIdList
		}, 11721, function (slot0)
			if slot0.result == 0 then
				if slot2_1.topicIdList and #slot2_1.topicIdList > 0 then
					for slot4, slot5 in ipairs(slot2_1.topicIdList) do
						slot3_1:SetTopicReaded(slot5, 1)
					end
				else
					slot3_1:SetAllTopicsReaded()
				end

				slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == ActivityConst.INSTAGRAM_CHAT_ACTIVATE_TOPIC then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(11722, {
			chat_group_id_list = slot2_1.topicIdList
		}, 11723, function (slot0)
			local slot6
			for slot4, slot5 in ipairs(slot0.result_list) do
				if slot5 == 0 then
					slot6 = nil

					if slot3_1:GetCharacterChatByTopicId(slot2_1.topicIdList[slot4]) then
						slot3_1:GetTopicById(slot2_1.topicIdList[slot4]):Activate(slot0.op_time)
					else
						slot3_1:CreateNewChat(slot2_1.topicIdList[slot4], slot0.op_time)
					end

					slot3_1:RemoveNotActiveTopicId(slot2_1.topicIdList[slot4])
				else
					pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot5] .. slot5)
				end
			end

			slot3_1:SortChatList()
			slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT_DONE, {
				operation = slot2_1.operation
			})

			if slot2_1.callback then
				slot2_1.callback()
			end
		end)
	end
end

return slot0
