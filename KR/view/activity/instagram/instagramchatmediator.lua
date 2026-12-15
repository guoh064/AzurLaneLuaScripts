local slot0_0
slot0_0 = class("InstagramChatMediator", import("...base.ContextMediator"))
slot0_0.CHANGE_CARE = "InstagramChatMediator:CHANGE_CARE"
slot0_0.REPLY = "InstagramChatMediator:REPLY"
slot0_0.GET_REDPACKET = "InstagramChatMediator:GET_REDPACKET"
slot0_0.SET_CURRENT_TOPIC = "InstagramChatMediator:SET_CURRENT_TOPIC"
slot0_0.SET_CURRENT_BACKGROUND = "InstagramChatMediator:SET_CURRENT_BACKGROUND"
slot0_0.SET_READED = "InstagramChatMediator:SET_READED"
slot0_0.CLOSE_ALL = "InstagramChatMediator:CLOSE_ALL"
slot0_0.ON_OFFICIAL_ACCOUNTS_OPERATE = "InstagramChatMediator:ON_OFFICIAL_ACCOUNTS_OPERATE"
slot0_0.BACK_PRESSED = "InstagramChatMediator:BACK_PRESSED"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.CHANGE_CARE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT, {
			operation = ActivityConst.INSTAGRAM_CHAT_SET_CARE,
			characterId = slot1,
			care = slot2
		})
	end)
	slot0_1:bind(slot0_0.REPLY, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT, {
			isRedPacket = false,
			operation = ActivityConst.INSTAGRAM_CHAT_REPLY,
			topicId = slot1,
			wordId = slot2,
			replyId = slot3
		})
	end)
	slot0_1:bind(slot0_0.GET_REDPACKET, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT, {
			isRedPacket = true,
			operation = ActivityConst.INSTAGRAM_CHAT_REPLY,
			topicId = slot1,
			wordId = slot2,
			replyId = slot3
		})
	end)
	slot0_1:bind(slot0_0.SET_CURRENT_TOPIC, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT, {
			operation = ActivityConst.INSTAGRAM_CHAT_SET_TOPIC,
			topicId = slot1
		})
	end)
	slot0_1:bind(slot0_0.SET_CURRENT_BACKGROUND, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT, {
			operation = ActivityConst.INSTAGRAM_CHAT_SET_SKIN,
			characterId = slot1,
			skinId = slot2
		})
	end)
	slot0_1:bind(slot0_0.SET_READED, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_CHAT, {
			operation = ActivityConst.INSTAGRAM_CHAT_SET_READTIP,
			topicIdList = slot1
		})
	end)
	slot0_1:bind(slot0_0.CLOSE_ALL, function (slot0)
		slot0_1:sendNotification(InstagramMainMediator.CLOSE_ALL)
	end)
	slot0_1:bind(slot0_0.ON_OFFICIAL_ACCOUNTS_OPERATE, function (slot0, slot1, slot2, slot3, slot4)
		local slot8, slot9
		slot8 = {}
		slot9 = slot1 or 0
		slot8.cmd = slot9
		slot9 = slot2 or 0
		slot8.arg1 = slot9
		slot9 = slot3 or 0
		slot8.arg2 = slot9
		slot8.arg3 = slot4 or 0

		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP, slot8)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACT_INSTAGRAM_CHAT_DONE,
		GAME.ACT_INSTAGRAM_OP_DONE,
		slot0_0.BACK_PRESSED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.ACT_INSTAGRAM_CHAT_DONE then
		local slot5_1, slot6_1
		slot4 = getProxy(InstagramChatProxy)
		slot5_1 = false
		slot6_1 = false

		if slot3_1.operation == ActivityConst.INSTAGRAM_CHAT_REPLY then
			if slot3_1.awards ~= nil then
				slot0_1.viewComponent:SetEndAniEvent(slot0_1.viewComponent.redPacketGot, function ()
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
				end)
				slot0_1.viewComponent:UpdateRedPacketUI(slot3_1.redPacketId)
			end

			slot5_1 = true
		elseif slot3_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_SKIN then
			-- Nothing
		elseif slot3_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_CARE then
			-- Nothing
		elseif slot3_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_TOPIC then
			-- Nothing
		elseif slot3_1.operation == ActivityConst.INSTAGRAM_CHAT_SET_READTIP then
			slot0_1:sendNotification(InstagramMainMediator.CHANGE_CHAT_TIP)

			slot6_1 = true
		end

		if slot3_1.operation == ActivityConst.INSTAGRAM_CHAT_REPLY then
			if slot3_1.awards ~= nil then
				slot0_1.viewComponent:ChangeFresh()
			else
				slot0_1.viewComponent:SetEndAniEvent(slot0_1.viewComponent.optionPanel, function ()
					slot0_1.viewComponent:UpdateCharaList(slot5_1, slot6_1)
				end)
				slot0_1.viewComponent.optionPanel:GetComponent(typeof(Animation)):Play("anim_newinstagram_option_out")
			end
		else
			slot0_1.viewComponent:UpdateCharaList(slot5_1, slot6_1)
		end

		return
	end

	if slot2 == GAME.ACT_INSTAGRAM_OP_DONE then
		if slot3_1.cmd == ActivityConst.INSTAGRAM_OP_SHARE then
			pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeInstagram)
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_LIKE then
			slot0_1.viewComponent:UpdateLinkBtn(slot3_1.id)
			pg.TipsMgr.GetInstance():ShowTips(i18n("ins_click_like_success"))
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_COMMENT then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ins_push_comment_success"))
			slot0_1.viewComponent:UpdateCommentList(slot3_1.id)
			slot0_1.viewComponent:AddOfficialAccountsTimer()
			slot0_1.viewComponent:ReadOfficialAccountComment()
			slot0_1.viewComponent:RefreshOfficialAccountTips()
			slot0_1:sendNotification(InstagramMainMediator.CHANGE_CHAT_TIP)
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_ACTIVE or slot3_1.cmd == ActivityConst.INSTAGRAM_OP_UPDATE then
			slot0_1.viewComponent:UpdateCommentList(slot3_1.id)
			slot0_1.viewComponent:AddOfficialAccountsTimer()
			slot0_1.viewComponent:ReadOfficialAccountComment()
			slot0_1.viewComponent:RefreshOfficialAccountTips()
			slot0_1:sendNotification(InstagramMainMediator.CHANGE_CHAT_TIP)
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_MARK_READ then
			slot0_1.viewComponent:RefreshOfficialAccountTips()
			slot0_1:sendNotification(InstagramMainMediator.CHANGE_CHAT_TIP)
		end
	elseif slot2 == slot0_0.BACK_PRESSED then
		slot0_1.viewComponent:onBackPressed()
	end
end

return slot0_0
