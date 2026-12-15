local slot0_0
slot0_0 = class("PlayRoomCommonMediator", import("view.base.ContextMediator"))
slot0_0.ON_CLICK_MATCH = "PlayRoomCommonMediator::ON_CLICK_MATCH"
slot0_0.REFRESH_ROOM_INFO = "PlayRoomCommonMediator::REFRESH_ROOM_INFO"
slot0_0.PLAY_ROOM_MATCH_STOP = "PlayRoomCommonMediator::PLAY_ROOM_MATCH_STOP"
slot0_0.ON_CLICK_READY = "PlayRoomCommonMediator::ON_CLICK_READY"
slot0_0.ON_MATCH_CLICK_READY = "PlayRoomCommonMediator::ON_MATCH_CLICK_READY"
slot0_0.ON_CLICK_QUICK_MATCH = "PlayRoomCommonMediator::ON_CLICK_QUICK_MATCH"

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)
	slot0:AppendPlayRoomNotificationHandleDic()
end

slot0_0.onRegister = function(slot0)
	slot0_0.super.onRegister(slot0)
	slot0:registerPlayRoom()
end

slot0_0.AppendPlayRoomNotificationHandleDic = function(slot0)
	slot1 = slot0:initNotificationHandleDicPlayRoom()

	if slot0.handleDic == nil then
		return
	end

	for slot5, slot6 in pairs(slot1) do
		if slot0.handleDic[slot5] == nil then
			slot0.handleDic[slot5] = slot6
		end
	end
end

slot0_0.registerPlayRoom = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CLICK_MATCH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_CREATE_ROOM, slot1)
	end)
	slot0_1:bind(slot0_0.REFRESH_ROOM_INFO, function (slot0)
		slot0_1:sendNotification(GAME.PLAY_ROOM_REFRESH_ROOM_INFO)
	end)
	slot0_1:bind(slot0_0.PLAY_ROOM_MATCH_STOP, function (slot0)
		slot0_1:sendNotification(GAME.PLAY_ROOM_EXIT_ROOM, {
			arg = 0
		})
	end)
	slot0_1:bind(slot0_0.ON_CLICK_READY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_READY, slot1)
	end)
	slot0_1:bind(slot0_0.ON_MATCH_CLICK_READY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_MATCH_READY, slot1)
	end)
	slot0_1:bind(slot0_0.ON_CLICK_QUICK_MATCH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_QUICK_MATCH, slot1)
	end)
end

slot0_0.initNotificationHandleDicPlayRoom = function(slot0_1)
	return {
		[GAME.PLAY_ROOM_CREATE_ROOM_DONE] = function ()
			if getProxy(PlayRoomProxy):GetRoomData().roomType == PlayRoomConst.PLAY_ROOM_TYPE.MATCH then
				slot0_1:sendNotification(GAME.PLAY_ROOM_START_GAME)
				existCall(slot0_1.viewComponent.OnStartMatch, slot0_1.viewComponent)
			end
		end,
		[GAME.PLAY_ROOM_START_GAME_DONE] = function ()
		end,
		[GAME.PLAY_ROOM_EXIT_MATCH_READY_ROOM] = function ()
		end,
		[GAME.PLAY_ROOM_READY_DONE] = function (slot0, slot1)
			existCall(slot0.viewComponent.RefreshUI, slot0.viewComponent)
		end,
		[GAME.PLAY_ROOM_MATCH_READY_DONE] = function (slot0, slot1)
		end,
		[GAME.PLAY_ROOM_KICK_DONE] = function (slot0, slot1)
			existCall(slot0.viewComponent.RefreshUI, slot0.viewComponent)
		end,
		[GAME.PLAY_ROOM_EXIT_MATCH_READY_ROOM] = function (slot0, slot1)
			slot0:sendNotification(GAME.PLAY_ROOM_EXIT_ROOM)
		end,
		[GAME.PLAY_ROOM_REFRESH_ROOM_INFO_DONE] = function ()
			local slot0
			slot0 = getProxy(PlayRoomProxy):GetRoomData()

			if slot0 then
				if slot0.roomState == PlayRoomConst.PLAY_ROOM_STATE.PLAYING then
					IslandCheaterTavernRecordTools.StartGame()
					slot0_1:sendNotification(GAME.PLAY_ROOM_LOAD_MINIGAME_SCENE, {
						isReconecting = true,
						mapId = IslandConst.CheaterTavernMapId
					})
				elseif slot0.roomType ~= PlayRoomConst.PLAY_ROOM_TYPE.MATCH then
					slot0_1:sendNotification(CheaterTavernEvent.PLAY_ROOM_LOAD_ROOM_SCENE, IslandCheaterTavernConst.SceneRoomType.CustomRoom)
				end
			end
		end,
		[GAME.PLAY_ROOM_EXIT_ROOM_DONE] = function ()
			existCall(slot0_1.viewComponent.OnStopMatch, slot0_1.viewComponent)
		end,
		[GAME.PLAY_ROOM_QUICK_MATCH_DONE] = function ()
			existCall(slot0_1.viewComponent.OnQuickMatch, slot0_1.viewComponent)
		end,
		[GAME.PLAY_ROOM_QUICK_MATCH_SUCCESS] = function ()
			existCall(slot0_1.viewComponent.OnQuickMatchSuccess, slot0_1.viewComponent)
		end
	}
end

return slot0_0
