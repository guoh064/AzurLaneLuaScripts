local slot0_0
slot0_0 = class("FriendMediator", import("..base.ContextMediator"))
slot0_0.SEARCH_FRIEND = "FriendMediator:SEARCH_FRIEND"
slot0_0.ADD_FRIEND = "FriendMediator:ADD_FRIEND"
slot0_0.ACCEPT_REQUEST = "FriendMediator:ACCEPT_REQUEST"
slot0_0.REFUSE_REQUEST = "FriendMediator:REFUSE_REQUEST"
slot0_0.DELETE_FRIEND = "FriendMediator:DELETE_FRIEND"
slot0_0.OPEN_RESUME = "FriendMediator:OPEN_RESUME"
slot0_0.OPEN_RESUME_BY_VO = "FriendMediator:OPEN_RESUME_BY_VO"
slot0_0.REFUSE_ALL_REQUEST = "FriendMediator:REFUSE_ALL_REQUEST"
slot0_0.OPEN_CHATROOM = "FriendMediator:OPEN_CHATROOM"
slot0_0.VISIT_BACKYARD = "FriendMediator:VISIT_BACKYRAD"
slot0_0.RELIEVE_BLACKLIST = "FriendMediator:RELIEVE_BLACKLIST"
slot0_0.GET_BLACK_LIST = "FriendMediator:GET_BLACK_LIST"
slot0_0.INFORM = "FriendMediator:INFORM"

slot0_0.register = function(slot0_1)
	local slot1
	slot1 = getProxy(FriendProxy)

	slot0_1.viewComponent:setFriendVOs(slot1:getAllFriends())
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
	slot0_1.viewComponent:setRequests(getProxy(NotificationProxy):getRequests())
	slot0_1.viewComponent:setBlackList(slot1:getBlackList())
	slot0_1:bind(slot0_0.GET_BLACK_LIST, function (slot0)
		slot0_1:sendNotification(GAME.GET_BLACK_LIST)
	end)
	slot0_1:bind(slot0_0.SEARCH_FRIEND, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.FRIEND_SEARCH, {
			type = slot1,
			keyword = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CHATROOM, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChatRoomMediator,
			viewComponent = ChatRoomLayer,
			data = {
				friendVO = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ADD_FRIEND, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.FRIEND_SEND_REQUEST, {
			id = slot1,
			msg = slot2
		})
	end)
	slot0_1:bind(slot0_0.ACCEPT_REQUEST, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FRIEND_ACCEPT_REQUEST, slot1)
	end)
	slot0_1:bind(slot0_0.REFUSE_ALL_REQUEST, function (slot0)
		slot0_1:sendNotification(GAME.FRIEND_REJECT_REQUEST, 0)
	end)
	slot0_1:bind(slot0_0.REFUSE_REQUEST, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.FRIEND_REJECT_REQUEST, slot1.id)

		if slot2 then
			slot0_1:sendNotification(GAME.FRIEND_ADD_BLACKLIST, slot1)
		end
	end)
	slot0_1:bind(slot0_0.DELETE_FRIEND, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FRIEND_DELETE, slot1)
	end)
	slot0_1:bind(slot0_0.OPEN_RESUME, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FRIEND_SEARCH, {
			type = SearchFriendCommand.SEARCH_TYPE_RESUME,
			keyword = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_RESUME_BY_VO, function (slot0, slot1)
		slot0_1:openResume(slot1)
	end)
	slot0_1:bind(slot0_0.VISIT_BACKYARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.VISIT_BACKYARD, slot1)
	end)
	slot0_1:bind(slot0_0.RELIEVE_BLACKLIST, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FRIEND_RELIEVE_BLACKLIST, slot1)
	end)
	slot0_1:bind(slot0_0.INFORM, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.INFORM, {
			playerId = slot1,
			info = slot2,
			content = slot3
		})
	end)
	slot0_1:updateChatNotification()
end

slot0_0.updateChatNotification = function(slot0)
	slot0.viewComponent:updateChatNotification(getProxy(FriendProxy):getNewMsgCount())
end

slot0_0.openResume = function(slot0, slot1)
	slot0:addSubLayers(Context.New({
		mediator = resumeMediator,
		viewComponent = resumeLayer,
		data = {
			player = slot1
		}
	}))
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.FRIEND_SEARCH_DONE,
		GAME.FRIEND_SEND_REQUEST_DONE,
		NotificationProxy.FRIEND_REQUEST_REMOVED,
		NotificationProxy.FRIEND_REQUEST_ADDED,
		FriendProxy.FRIEND_REMOVED,
		FriendProxy.FRIEND_ADDED,
		FriendProxy.FRIEND_UPDATED,
		GAME.VISIT_BACKYARD_DONE,
		GAME.FRIEND_RELIEVE_BLACKLIST_DONE,
		FriendProxy.RELIEVE_BLACKLIST,
		FriendProxy.BLACK_LIST_UPDATED,
		FriendProxy.ADD_INTO_BLACKLIST,
		GAME.INFORM_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.FRIEND_SEARCH_DONE then
		if slot3.type == SearchFriendCommand.SEARCH_TYPE_RESUME then
			slot0:openResume(slot3.list[1])
		else
			slot0.viewComponent:setSearchResult(slot3.list)
			slot0.viewComponent:updatePage(FriendScene.SEARCH_PAGE)

			if table.getCount(slot3.list) > 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("friend_search_succeed"))
			end
		end
	elseif slot2 == GAME.FRIEND_SEND_REQUEST_DONE then
		slot0.viewComponent:removeSearchResult(slot3)
		slot0.viewComponent:updatePage(FriendScene.SEARCH_PAGE)
	elseif slot2 == NotificationProxy.FRIEND_REQUEST_REMOVED or slot2 == NotificationProxy.FRIEND_REQUEST_ADDED then
		slot0.viewComponent:setRequests(getProxy(NotificationProxy):getRequests())
		slot0.viewComponent:updatePage(FriendScene.REQUEST_PAGE)
		slot0.viewComponent:updateRequestTip()
	elseif slot2 == FriendProxy.FRIEND_REMOVED or slot2 == FriendProxy.FRIEND_ADDED or slot2 == FriendProxy.FRIEND_UPDATED then
		slot0.viewComponent:setFriendVOs(getProxy(FriendProxy):getAllFriends())
		slot0.viewComponent:updatePage(FriendScene.FRIEND_PAGE)

		if slot2 == FriendProxy.FRIEND_UPDATED then
			slot0:updateChatNotification()
		end
	elseif slot2 == FriendProxy.RELIEVE_BLACKLIST or slot2 == FriendProxy.BLACK_LIST_UPDATED or slot2 == FriendProxy.ADD_INTO_BLACKLIST then
		slot0.viewComponent:setBlackList(getProxy(FriendProxy):getBlackList())
		slot0.viewComponent:updatePage(FriendScene.BLACKLIST_PAGE)
	elseif slot2 == GAME.VISIT_BACKYARD_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COURTYARD, {
			player = slot3.player,
			dorm = slot3.dorm,
			mode = CourtYardConst.SYSTEM_VISIT
		})
	elseif slot2 == GAME.INFORM_DONE then
		slot0.viewComponent:closeInfromPanel()

		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			hideNo = true,
			parent = slot0.contextData.parent,
			content = i18n("inform_sueecss_tip")
		})
	end
end

return slot0_0
