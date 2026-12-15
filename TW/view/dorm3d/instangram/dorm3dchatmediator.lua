local slot0_0
slot0_0 = class("Dorm3dChatMediator", import("view.base.ContextMediator"))
slot0_0.CHANGE_CARE = "Dorm3dChatMediator:CHANGE_CARE"
slot0_0.REPLY = "Dorm3dChatMediator:REPLY"
slot0_0.GET_REDPACKET = "Dorm3dChatMediator:GET_REDPACKET"
slot0_0.SET_CURRENT_TOPIC = "Dorm3dChatMediator:SET_CURRENT_TOPIC"
slot0_0.SET_CURRENT_BACKGROUND = "Dorm3dChatMediator:SET_CURRENT_BACKGROUND"
slot0_0.SET_READED = "Dorm3dChatMediator:SET_READED"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.CHANGE_CARE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP, {
			operation = Dorm3dChatProxy.APARTMENT_CHAT_SET_CARE,
			characterId = slot1,
			care = slot2
		})
	end)
	slot0_1:bind(slot0_0.REPLY, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP, {
			isRedPacket = false,
			operation = Dorm3dChatProxy.APARTMENT_CHAT_REPLY,
			characterId = slot1,
			topicId = slot2,
			wordId = slot3,
			replyId = slot4
		})
	end)
	slot0_1:bind(slot0_0.GET_REDPACKET, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP, {
			isRedPacket = true,
			operation = Dorm3dChatProxy.APARTMENT_CHAT_REPLY,
			characterId = slot1,
			topicId = slot2,
			wordId = slot3,
			replyId = slot4
		})
	end)
	slot0_1:bind(slot0_0.SET_CURRENT_TOPIC, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP, {
			operation = Dorm3dChatProxy.APARTMENT_CHAT_SET_TOPIC,
			characterId = slot1,
			topicId = slot2
		})
	end)
	slot0_1:bind(slot0_0.SET_CURRENT_BACKGROUND, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP, {
			operation = Dorm3dChatProxy.APARTMENT_CHAT_SET_SKIN,
			characterId = slot1,
			skinId = slot2
		})
	end)
	slot0_1:bind(slot0_0.SET_READED, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.APARTMENT_CHAT_OP, {
			operation = Dorm3dChatProxy.APARTMENT_CHAT_SET_READTIP,
			characterId = slot1,
			topicIdList = slot2
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.APARTMENT_CHAT_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody()

	if slot1:getName() == GAME.APARTMENT_CHAT_OP_DONE then
		local slot5_1, slot6_1
		slot4 = getProxy(Dorm3dChatProxy)
		slot5_1 = false
		slot6_1 = false

		if slot3_1.operation == slot4.APARTMENT_CHAT_REPLY then
			if slot3_1.awards ~= nil then
				slot0_1.viewComponent:SetEndAniEvent(slot0_1.viewComponent.redPacketGot, function ()
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
				end)
				slot0_1.viewComponent:UpdateRedPacketUI(slot3_1.redPacketId)
			end

			slot5_1 = true
		elseif slot3_1.operation == slot4.APARTMENT_CHAT_SET_SKIN then
			-- Nothing
		elseif slot3_1.operation == slot4.APARTMENT_CHAT_SET_CARE then
			-- Nothing
		elseif slot3_1.operation == slot4.APARTMENT_CHAT_SET_TOPIC then
			-- Nothing
		elseif slot3_1.operation == slot4.APARTMENT_CHAT_SET_READTIP then
			slot6_1 = true
		end

		if slot3_1.operation == slot4.APARTMENT_CHAT_REPLY then
			if slot3_1.awards ~= nil then
				slot0_1.viewComponent:ChangeFresh()
			else
				slot0_1.viewComponent:SetEndAniEvent(slot0_1.viewComponent.optionPanel, function ()
					slot0_1.viewComponent:UpdateChat(slot5_1, slot6_1)
				end)
				slot0_1.viewComponent.optionPanel:GetComponent(typeof(Animation)):Play("anim_newinstagram_option_out")
			end
		else
			slot0_1.viewComponent:UpdateChat(slot5_1, slot6_1)
		end
	end
end

return slot0_0
