local slot0_0
slot0_0 = class("IslandBaseMediator", import("view.base.ContextMediator"))
slot0_0.SET_UP = "IslandBaseScene:SET_UP"
slot0_0.SWITCH_MAP = "IslandBaseMediator:SWITCH_MAP"
slot0_0.RECORD_PLAYER_POS = "IslandBaseMediator:RECORD_PLAYER_POS"
slot0_0.ANIMATION_OP = "IslandBaseMediator:ANIMATION_OP"
slot0_0.SEND_CHAT = "IslandBaseMediator:SEND_CHAT"
slot0_0.CHANGE_CHAT_ROOM = "IslandBaseMediator:CHANGE_CHAT_ROOM"
slot0_0.OPEN_FRIEND_INFO = "IslandBaseMediator:OPEN_FRIEND_INFO"
slot0_0.GO_FISHING = "IslandBaseMediator:GO_FISHING"
slot0_0.FISHING_RESULT = "IslandBaseMediator:FISHING_RESULT"
slot0_0.EXCHANGE_LURE = "IslandBaseMediator:EXCHANGE_LURE"
slot0_0.TRADE_OP = "IslandBaseMediator:TRADE_OP"
slot0_0.REQ_TRADE_RANK = "IslandBaseMediator:REQ_TRADE_RANK"
slot0_0.TRADE_INVITATION = "IslandBaseMediator:TRADE_INVITATION"
slot0_0.ENTER_ISLAND = "IslandBaseMediator:ENTER_ISLAND"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.EXCHANGE_LURE, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.ISLAND_EXCHANGE_LURE, {
			lureId = slot1,
			fishPointId = slot2,
			callback = slot3
		})
	end)
	slot0_1:bind(slot0_0.FISHING_RESULT, function (slot0, slot1, slot2, slot3, slot4, slot5, slot6)
		local slot7
		slot7 = slot0_1.viewComponent:GetIsland()

		slot0_1:sendNotification(GAME.ISLAND_FISHING_REUSLT, {
			fishId = slot3,
			fishPointId = slot2,
			weight = slot4,
			cupType = slot5,
			islandId = slot7.id,
			op = slot1,
			callback = slot6
		})
	end)
	slot0_1:bind(slot0_0.GO_FISHING, function (slot0, slot1, slot2, slot3)
		local slot4
		slot4 = slot0_1.viewComponent:GetIsland()

		slot0_1:sendNotification(GAME.ISLAND_GO_FISHING, {
			poolId = slot1,
			baitId = slot2,
			islandId = slot4.id,
			callback = slot3
		})
	end)
	slot0_1:bind(slot0_0.ENTER_ISLAND, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_ENTER, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.TRADE_INVITATION, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.ISLAND_INVITE_TRADE, {
			list = slot1,
			mapId = slot2,
			price = slot3
		})
	end)
	slot0_1:bind(slot0_0.REQ_TRADE_RANK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_GET_FRIEND_TRADE_RANK, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.TRADE_OP, function (slot0, slot1, slot2, slot3)
		local slot4
		slot4 = slot0_1.viewComponent:GetIsland()

		if not slot4:GetTradeAgency():CanPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_trade_price_unrefresh"))

			return
		end

		slot0_1:sendNotification(GAME.ISLAND_TRADE, {
			islandId = slot4.id,
			op = slot1,
			num = slot2,
			price = slot3
		})
	end)
	slot0_1:bind(slot0_0.OPEN_FRIEND_INFO, function (slot0, slot1, slot2, slot3)
		slot0_1.friendInfoPosition = slot2
		slot0_1.friendInfoMsg = slot3

		slot0_1:sendNotification(GAME.FRIEND_SEARCH, {
			type = SearchFriendCommand.SEARCH_TYPE_RESUME,
			keyword = slot1
		})
	end)
	slot0_1:bind(slot0_0.CHANGE_CHAT_ROOM, function (slot0, slot1)
		if not slot1 then
			return
		end

		if slot1 <= 0 or slot1 == "" then
			return
		end

		slot0_1:sendNotification(GAME.CHANGE_CHAT_ROOM, slot1)
	end)
	slot0_1:bind(slot0_0.SEND_CHAT, function (slot0, slot1, slot2)
		local slot3
		slot3 = slot0_1.viewComponent:GetIsland()

		slot0_1:sendNotification(GAME.ISLAND_SEND_CHAT, {
			channel = slot1,
			islandId = slot3.id,
			msg = slot2
		})
	end)
	slot0_1:bind(slot0_0.ANIMATION_OP, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ISLAND_ANIMATION_OP, {
			islandId = slot0_1.viewComponent:GetIsland().id,
			targetId = slot1,
			actionId = slot2
		})
	end)
	slot0_1:bind(slot0_0.SET_UP, function (slot0)
		slot0_1:SetUp()
	end)
	slot0_1:bind(slot0_0.SWITCH_MAP, function (slot0, slot1_2, slot2_2)
		local slot3
		slot3 = slot0_1.viewComponent:GetIsland()

		if not slot3:GetAblityAgency():IsUnlockMap(slot1_2) and slot1_2 ~= IslandConst.CheaterTavernMapId then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_lock_map_tip"))

			return
		end

		slot0_1:sendNotification(GAME.ISLAND_ENTER_MAP, {
			islandId = slot3.id,
			mapId = slot1_2,
			callback = function ()
				local slot0
				slot0 = pg.island_world_objects[slot2_2]

				if slot0 then
					slot0_1:RecordPlayerPosition(slot1_2, BuildVector3(slot0.param.position), BuildVector3(slot0.param.rotation))
				end

				slot0_1:SwitchScene(slot1_2, slot2_2)
			end
		})
	end)
	slot0_1:bind(slot0_0.RECORD_PLAYER_POS, function (slot0)
		local slot1, slot2, slot3, slot4
		if not _IslandCore then
			return
		end

		slot1 = _IslandCore:GetController().mapId
		slot2 = _IslandCore:GetView().player

		if not slot2 or not slot2._tf then
			return
		end

		slot3, slot4 = slot2:LastGroundedPosition()

		slot0_1:RecordPlayerPosition(slot1, slot3, slot4)
	end)
	slot0_1:_register()
end

slot0_0.RecordPlayerPosition = function(slot0, slot1, slot2, slot3)
	if not _IslandCore then
		return
	end

	if not _IslandCore:GetController():IsSelfIsland() then
		return
	end

	slot0:sendNotification(GAME.ISLAND_RECORD_LAST_EXIT_POS, {
		islandId = slot0.viewComponent:GetIsland().id,
		mapId = slot1,
		position = slot2,
		rotation = slot3
	})
end

slot0_0.listNotificationInterests = function(slot0)
	local slot1
	slot1 = {
		ChatProxy.NEW_MSG,
		FriendProxy.FRIEND_NEW_MSG,
		GuildProxy.NEW_MSG_ADDED,
		IslandProxy.CHAT_MSG_UPDATE,
		GAME.CHANGE_CHAT_ROOM_DONE,
		GAME.FRIEND_SEARCH_DONE,
		GAME.ON_APPLICATION_PAUSE,
		GAME.ISLAND_ON_HOME,
		GAME.ISLAND_ON_RECONNECT,
		GAME.ISLAND_CORE_STATE_CHANGED,
		GAME.ISLAND_TRADE_DONE,
		IslandTradegency.WEEK_NUM_UPDATE,
		IslandTradegency.INVITE_LIST_UPDATE,
		GAME.ISLAND_SELECT_GIFT_DONE,
		GAME.PLAY_ROOM_LOAD_MINIGAME_SCENE,
		GAME.PLAY_ROOM_ALL_LOAD_OVER,
		GAME.PLAY_ROOM_ENTER_LOAD,
		PlayRoomProxy.CHAT_MSG_UPDATE,
		GAME.OPEN_FRIEND_INFO_DONE
	}

	for slot6, slot7 in ipairs(slot0:_listNotificationInterests()) do
		if not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == ChatProxy.NEW_MSG or slot2 == FriendProxy.FRIEND_NEW_MSG or slot2 == GuildProxy.NEW_MSG_ADDED or slot2 == IslandProxy.CHAT_MSG_UPDATE then
		slot0_1.viewComponent:emitCore(ISLAND_EVT.CHAT_MSG_UPDATE)

		if slot2 == IslandProxy.CHAT_MSG_UPDATE and slot3_1.islandId == slot0_1.viewComponent:GetIsland().id then
			slot0_1.viewComponent:emitCore(ISLAND_EVT.SHOW_CHAT_MSG, slot3_1.msg)
		end
	elseif slot2 == GAME.CHANGE_CHAT_ROOM_DONE then
		slot0_1.viewComponent:emitCore(ISLAND_EVT.CHAT_ROOM_UPDATE)
	elseif slot2 == GAME.OPEN_FRIEND_INFO_DONE then
		slot0_1.friendInfoPosition = slot3_1
	elseif slot2 == GAME.FRIEND_SEARCH_DONE and slot3_1.list[1] and slot3_1.type == SearchFriendCommand.SEARCH_TYPE_RESUME then
		slot0_1:addSubLayers(Context.New({
			viewComponent = IslandFriendInfoLayer,
			mediator = FriendInfoMediator,
			data = {
				friend = slot3_1.list[1],
				msg = slot0_1.friendInfoMsg,
				pos = slot0_1.friendInfoPosition
			}
		}))

		slot0_1.friendInfoPosition = nil
		slot0_1.friendInfoMsg = nil
	elseif slot2 == GAME.ON_APPLICATION_PAUSE then
		if not slot3_1 and _IslandCore and not slot0_1.exitProcessing then
			slot0_1:sendNotification(GAME.ISLAND_RECONNECT, {
				islandId = _IslandCore:GetController():GetIsland().id
			})
		end
	elseif slot2 == GAME.ISLAND_ON_HOME then
		slot0_1.viewComponent:emit(BaseUI.ON_HOME)
	elseif slot2 == GAME.ISLAND_ON_RECONNECT then
		if slot0_1.exitProcessing then
			return
		end

		slot4 = function()
			local slot0, slot1
			slot0_1.exitProcessing = true
			slot1 = _IslandCore
			slot1 = slot1:GetController()
			slot3_1.id = slot1:GetIsland().id
			slot0 = slot0_1.viewComponent

			slot0:ExitProcess("", function ()
				slot0_1.exitProcessing = false

				slot0_1:sendNotification(GAME.ISLAND_CHANGE_ENTER, slot3_1)
			end)
		end

		if _IslandCore and _IslandCore.state == IslandCore.STATE_INIT_FINISH then
			if isa(_IslandCore, IslandMinigameCore) then
				slot0_1.viewComponent:GetIsland():GetCheaterTavernAgency():SetIsConnecting(false)
			end

			slot4()
		else
			slot0_1.coreInitCallback = slot4
		end
	elseif slot2 == GAME.ISLAND_SELECT_GIFT_DONE then
		slot0_1.viewComponent:HandleAwardDisplay(slot3_1.dropData, slot3_1.callback, IslandAwardDisplayPage.TYPE_SIGN_GIFT)
	elseif slot2 == GAME.ISLAND_CORE_STATE_CHANGED then
		if slot3_1 == IslandCore.STATE_INIT_FINISH and slot0_1.coreInitCallback then
			slot0_1.coreInitCallback()

			slot0_1.coreInitCallback = nil
		end
	elseif slot2 == GAME.ISLAND_TRADE_DONE then
		slot0_1.viewComponent:HandleAwardDisplay(slot3_1.dropData, slot3_1.callback)
	elseif slot2 == GAME.PLAY_ROOM_LOAD_MINIGAME_SCENE then
		slot4 = slot3_1.mapId
		slot0_1.isReconected = slot3_1.isReconecting

		if slot0_1.viewComponent:GetIsland():GetMapId() ~= slot4 then
			slot0_1:LoadMiniGameScene(slot4)

			slot0_1.needChangeMap = true
		else
			slot0_1.needChangeMap = false

			Timer.New(function ()
				pg.m02:sendNotification(GAME.PLAY_ROOM_LOAD_SCENE_COMPLETE)
			end, 2, 0):Start()
		end
	elseif slot2 == GAME.PLAY_ROOM_ALL_LOAD_OVER then
		slot0_1:ChangeMiniGameScene()
	end

	slot0_1:_handleNotification(slot1)
	slot0_1.viewComponent:emit(slot2, slot3_1)
end

slot0_0.LoadMiniGameScene = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0.viewComponent:GetIsland()

	slot2:SetMapId(slot1)

	slot4 = _IslandCore:GetView():GetSubView(IslandOpView)
	slot0.miniGameCore = IslandMinigameCore.New(slot0.viewComponent:GetPoolMgr(), slot2, slot4 and slot4.showBalance or 0)

	slot0.miniGameCore:SetIslandViewCoponent(slot0.viewComponent)
	slot0.miniGameCore:SetIsReconected(slot0.isReconected)
end

slot0_0.ChangeMiniGameScene = function(slot0_1)
	local slot1
	slot1 = pg.SceneAnimMgr.GetInstance()

	slot1:CommonSceneChange("Dorm3DLoading", function (slot0)
		if slot0_1.needChangeMap then
			slot0_1:UnloadScene()

			_IslandCore = slot0_1.miniGameCore
		end

		_IslandCore:OnChangeMiniGameScene(slot0_1.needChangeMap, slot0_1.isReConnected)
		slot0()
	end)
end

slot0_0.SetUp = function(slot0, slot1)
	slot2 = slot0.viewComponent:GetIsland()
	_IslandCore = IslandCore.New(slot0.viewComponent:GetPoolMgr(), slot2, slot1)

	slot0.viewComponent:OnSetUpCore(slot2.mapID, slot2.spawnPointId)
end

slot0_0.SwitchScene = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.viewComponent:GetIsland()

	slot3:SetMapId(slot1)

	if slot2 then
		slot3:SetSpawnPointId(slot2)
	end

	slot0:SetUp(slot0:UnloadScene())
end

slot0_0.UnloadScene = function(slot0, slot1)
	local slot3
	slot0.viewComponent:OnUnloadScene()

	if _IslandCore then
		if isa(_IslandCore, IslandMinigameCore) then
			_IslandCore:Dispose(slot1)

			_IslandCore = nil

			return _IslandCore.showBalance
		else
			slot3 = _IslandCore:GetView():GetSubView(IslandOpView)

			_IslandCore:Dispose(slot1)

			_IslandCore = nil

			return slot3 and slot3.showBalance or 1
		end
	end

	return 1
end

slot0_0.remove = function(slot0)
	slot0:UnloadScene(true)
	slot0:_remove()
	IslandHelper.RunGC(true)
end

slot0_0._register = function(slot0)
end

slot0_0._listNotificationInterests = function(slot0)
	return {}
end

slot0_0._handleNotification = function(slot0, slot1)
end

slot0_0._remove = function(slot0)
end

return slot0_0
