local slot0_0
slot0_0 = class("PlayRoomEntranceMediator", import("view.base.ContextMediator"))
slot0_0.ON_CLICK_MATCH = "PlayRoomEntranceMediator:ON_CLICK_MATCH"
slot0_0.REFRESH_ROOM_INFO = "PlayRoomEntranceMediator:REFRESH_ROOM_INFO"
slot0_0.ON_CLICK_CHANGE_CHARACTER = "PlayRoomEntranceMediator:ON_CLICK_CHANGE_CHARACTER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CLICK_MATCH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PLAY_ROOM_CREATE_ROOM, slot1)
	end)
	slot0_1:bind(slot0_0.REFRESH_ROOM_INFO, function ()
		slot0_1:sendNotification(GAME.PLAY_ROOM_REFRESH_ROOM_INFO)
	end)
	slot0_1:bind(slot0_0.ON_CLICK_CHANGE_CHARACTER, function ()
		slot0_1:sendNotification(CheaterTavernEvent.OPEN_SELECT_SHIP, IslandCheaterTavernConst.ChangeDressType.OutRoom)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.PLAY_ROOM_CREATE_ROOM_DONE,
		GAME.PLAY_ROOM_START_GAME_DONE,
		GAME.PLAY_ROOM_EXIT_MATCH_READY_ROOM,
		GAME.PLAY_ROOM_REFRESH_ROOM_INFO_DONE,
		GAME.PLAY_ROOM_EXIT_ROOM_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot3, slot5
	slot3 = slot1:getBody()
	slot5 = slot1:getName()

	switch(slot5, {
		[GAME.PLAY_ROOM_CREATE_ROOM_DONE] = function ()
			if getProxy(PlayRoomProxy):GetRoomData().roomType == PlayRoomConst.PLAY_ROOM_TYPE.MATCH then
				slot0_1:sendNotification(GAME.PLAY_ROOM_START_GAME)
				slot0_1.viewComponent:OnStartMatch()
			end
		end,
		[GAME.PLAY_ROOM_START_GAME_DONE] = function ()
		end,
		[GAME.PLAY_ROOM_EXIT_MATCH_READY_ROOM] = function ()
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
			slot0_1.viewComponent:OnStopMatch()
		end
	})
end

slot0_0.remove = function(slot0)
end

return slot0_0
