local slot0_0
slot0_0 = class("FriendInfoMediator", import("..base.ContextMediator"))
slot0_0.OPEND_FRIEND = "FriendInfoMediator:OPEND_FRIEND"
slot0_0.OPEN_RESUME = "FriendInfoMediator:OPEN_RESUME"
slot0_0.OPEN_BACKYARD = "FriendInfoMediator:OPEN_BACKYARD"
slot0_0.TOGGLE_BLACK = "FriendInfoMediator:TOGGLE_BLACK"
slot0_0.INFORM = "FriendInfoMediator:INFORM"
slot0_0.INFORM_BACKYARD = "FriendInfoMediator:INFORM_BACKYARD"
slot0_0.OPEN_ISLAND_CARD = "FriendInfoMediator:OPEN_ISLAND_CARD"

slot0_0.register = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.contextData.friend

	assert(slot1_1, "friend is nil")
	slot0_1.viewComponent:setFriend(slot1_1)
	slot0_1:bind(slot0_0.OPEN_ISLAND_CARD, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = IslandOtherCardMediator,
			viewComponent = IslandOtherCardLayer,
			data = {
				userId = slot0_1.contextData.friend.id
			}
		}))
	end)
	slot0_1:bind(slot0_0.INFORM_BACKYARD, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.INFORM_THEME_TEMPLATE, {
			uid = slot1,
			content = slot2,
			tid = slot3,
			playerName = slot4
		})
	end)
	slot0_1:bind(slot0_0.OPEND_FRIEND, function (slot0)
		local slot1
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideNo = true,
			yesText = "text_apply",
			limit = 20,
			type = MSGBOX_TYPE_INPUT,
			placeholder = i18n("friend_request_msg_placeholder"),
			title = i18n("friend_request_msg_title"),
			onYes = function (slot0)
				slot0_1:sendNotification(GAME.FRIEND_SEND_REQUEST, {
					id = slot1_1.id,
					msg = slot0
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.OPEN_RESUME, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = resumeMediator,
			viewComponent = resumeLayer,
			data = {
				player = slot1_1,
				parent = slot0_1.contextData.parent
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_BACKYARD, function (slot0)
		slot0_1:sendNotification(GAME.VISIT_BACKYARD, slot1_1.id)
	end)
	slot0_1:bind(slot0_0.TOGGLE_BLACK, function (slot0)
		local slot2, slot4
		slot2 = slot1_1.id

		if getProxy(FriendProxy):getBlackPlayerById(slot2) ~= nil then
			slot0_1:sendNotification(GAME.FRIEND_RELIEVE_BLACKLIST, slot2)
		else
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = false,
				content = i18n("friend_confirm_add_blacklist", slot1_1.name),
				onYes = function ()
					slot0_1:sendNotification(GAME.FRIEND_ADD_BLACKLIST, slot1_1)
				end
			})
		end
	end)
	slot0_1:bind(slot0_0.INFORM, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.INFORM, {
			playerId = slot1,
			info = slot2,
			content = slot3
		})
	end)

	slot2 = getProxy(FriendProxy)

	if not slot2:getBlackList() then
		slot0_1:sendNotification(GAME.GET_BLACK_LIST)
	end

	slot0_1.viewComponent:setFriendProxy(slot2)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.VISIT_BACKYARD_DONE,
		GAME.GET_BLACK_LIST_DONE,
		GAME.FRIEND_ADD_BLACKLIST_DONE,
		GAME.FRIEND_RELIEVE_BLACKLIST_DONE,
		GAME.INFORM_DONE,
		GAME.INFORM_THEME_TEMPLATE_DONE,
		GAME.FINISH_STAGE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.VISIT_BACKYARD_DONE then
		slot0.viewComponent:emit(BaseUI.ON_CLOSE)
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COURTYARD, {
			player = slot3.player,
			dorm = slot3.dorm,
			mode = CourtYardConst.SYSTEM_VISIT
		})
	elseif slot2 == GAME.GET_BLACK_LIST_DONE or slot2 == GAME.FRIEND_ADD_BLACKLIST_DONE or slot2 == GAME.FRIEND_RELIEVE_BLACKLIST_DONE then
		slot0.viewComponent:updateBlack()
	elseif slot2 == GAME.INFORM_DONE or slot2 == GAME.INFORM_THEME_TEMPLATE_DONE then
		slot0.viewComponent:closeInfromPanel()

		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			hideNo = true,
			parent = slot0.contextData.parent,
			content = i18n("inform_sueecss_tip")
		})
	elseif slot2 == GAME.FINISH_STAGE then
		slot0.viewComponent:closeView()
	end
end

return slot0_0
