local slot0_0
slot0_0 = class("GameHallMediator", import("..base.ContextMediator"))
slot0_0.OPEN_MINI_GAME = "open mini game"
slot0_0.OPEN_GAME_SHOP = "open game shop "
slot0_0.GET_WEEKLY_COIN = "get weekly coin"
slot0_0.EXCHANGE_COIN = "exchange coin"

slot0_0.register = function(slot0)
	slot0:bind(slot0_0.OPEN_MINI_GAME, function (slot0, slot1, slot2)
		print("open minigame " .. slot1.game_id)
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1.game_id)
	end)
	slot0:bind(slot0_0.OPEN_GAME_SHOP, function (slot0, slot1, slot2)
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
			warp = NewShopsScene.TYPE_MINI_GAME
		})
	end)
	slot0:bind(slot0_0.GET_WEEKLY_COIN, function (slot0, slot1, slot2)
		pg.m02:sendNotification(GAME.GAME_ROOM_WEEK_COIN)
	end)
	slot0:bind(slot0_0.EXCHANGE_COIN, function (slot0, slot1, slot2)
		pg.m02:sendNotification(GAME.GAME_ROOM_EXCHANGE_COIN, slot1)
	end)
end

slot0_0.onUIAvalible = function(slot0)
	if getProxy(GameRoomProxy):getFirstEnter() then
		pg.m02:sendNotification(GAME.GAME_ROOM_FIRST_COIN)
	else
		pg.SystemGuideMgr.GetInstance():Play(slot0.viewComponent)
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.GAME_ROOM_AWARD_DONE,
		GAME.ROOM_FIRST_COIN_DONE,
		GAME.END_GUIDE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.GAME_ROOM_AWARD_DONE then
		slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
			items = slot3_1
		})
		slot0_1.viewComponent:updateUI()
	elseif slot2 == GAME.ROOM_FIRST_COIN_DONE then
		seriesAsync({
			function (slot0)
				slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
					items = slot3_1,
					removeFunc = slot0
				})
			end,
			function (slot0)
				slot0_1.viewComponent:updateUI()
				pg.SystemGuideMgr.GetInstance():Play(slot0_1.viewComponent)
				slot0()
			end
		})
	elseif slot2 == GAME.END_GUIDE then
		pg.SystemGuideMgr.GetInstance():Play(slot0_1.viewComponent)
	end
end

return slot0_0
