local slot0_0
slot0_0 = class("InstagramMediator", import("...base.ContextMediator"))
slot0_0.ON_LIKE = "InstagramMediator:ON_LIKE"
slot0_0.ON_SHARE = "InstagramMediator:ON_SHARE"
slot0_0.ON_COMMENT = "InstagramMediator:ON_COMMENT"
slot0_0.ON_REPLY_UPDATE = "InstagramMediator:ON_REPLY_UPDATE"
slot0_0.ON_READED = "InstagramMediator:ON_READED"
slot0_0.ON_COMMENT_LIST_UPDATE = "InstagramMediator:ON_COMMENT_LIST_UPDATE"
slot0_0.ON_REFRESH_TIP = "InstagramMediator:ON_REFRESH_TIP"
slot0_0.CLOSE_ALL = "InstagramMediator:CLOSE_ALL"
slot0_0.CLOSE_DETAIL = "InstagramMediator:CLOSE_DETAIL"
slot0_0.BACK_PRESSED = "InstagramMediator:BACK_PRESSED"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_READED, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP, {
			arg2 = 0,
			cmd = ActivityConst.INSTAGRAM_OP_MARK_READ,
			arg1 = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_LIKE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP, {
			arg2 = 0,
			cmd = ActivityConst.INSTAGRAM_OP_LIKE,
			arg1 = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SHARE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP, {
			arg2 = 0,
			cmd = ActivityConst.INSTAGRAM_OP_SHARE,
			arg1 = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMENT, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP, {
			cmd = ActivityConst.INSTAGRAM_OP_COMMENT,
			arg1 = slot1,
			arg2 = slot3,
			arg3 = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_REPLY_UPDATE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_INSTAGRAM_OP, {
			arg2 = 0,
			cmd = ActivityConst.INSTAGRAM_OP_UPDATE,
			arg1 = slot1,
			callback = function ()
				slot0_1.viewComponent:UpdateCommentList()
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMENT_LIST_UPDATE, function (slot0, slot1, slot2)
		slot0_1.viewComponent:UpdateInstagram(slot2, false)

		if slot0_1.contextData.instagram then
			slot0_1.viewComponent:emit(slot0_0.ON_REPLY_UPDATE, slot1, slot2)
		end
	end)
	slot0_1:bind(slot0_0.CLOSE_ALL, function (slot0)
		slot0_1:sendNotification(InstagramMainMediator.CLOSE_ALL)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACT_INSTAGRAM_OP_DONE,
		slot0_0.CLOSE_DETAIL,
		slot0_0.BACK_PRESSED,
		MusicPlayer.NO_PLAY_MUSIC_NOTIFICATION
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	slot4 = function()
		slot0_1.viewComponent:SetProxy(getProxy(InstagramProxy))
		slot0_1.viewComponent:UpdateInstagram(slot3_1.id)
		slot0_1.viewComponent:UpdateSelectedInstagram(slot3_1.id)
		slot0_1:sendNotification(InstagramMainMediator.CHANGE_JUUS_TIP)
	end

	if slot2 == GAME.ACT_INSTAGRAM_OP_DONE then
		slot0_1.viewComponent:SetProxy(getProxy(InstagramProxy))

		if slot3_1.cmd == ActivityConst.INSTAGRAM_OP_SHARE then
			pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeInstagram)
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_LIKE then
			slot4()
			slot0_1.viewComponent:UpdateLikeBtn()
			pg.TipsMgr.GetInstance():ShowTips(i18n("ins_click_like_success"))
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_COMMENT then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ins_push_comment_success"))
			slot4()
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_ACTIVE or slot3_1.cmd == ActivityConst.INSTAGRAM_OP_UPDATE then
			slot0_1.viewComponent:InitList()
			slot4()
		elseif slot3_1.cmd == ActivityConst.INSTAGRAM_OP_MARK_READ then
			slot4()
		end
	elseif slot2 == slot0_0.CLOSE_DETAIL then
		slot0_1.viewComponent:CloseDetail()
	elseif slot2 == slot0_0.BACK_PRESSED then
		slot0_1.viewComponent:onBackPressed()
	elseif slot2 == MusicPlayer.NO_PLAY_MUSIC_NOTIFICATION then
		onNextTick(function ()
			slot0_1.viewComponent:FlushMusicPlayer()
		end)
	end
end

return slot0_0
