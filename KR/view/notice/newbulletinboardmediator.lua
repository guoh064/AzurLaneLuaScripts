local slot0_0
slot0_0 = class("NewBulletinBoardMediator", import("..base.ContextMediator"))
slot0_0.SET_STOP_REMIND = "set_stop_remind"
slot0_0.GO_SCENE = "go_scene"
slot0_0.TRACK_OPEN_URL = "track_open_url"

slot0_0.register = function(slot0_1)
	local slot1, slot3
	slot1 = getProxy(ServerNoticeProxy)

	slot1:setStopNewTip()

	slot3 = slot0_1.viewComponent

	slot3:initNotices(slot1:getServerNotices(false))
	slot0_1:bind(slot0_0.SET_STOP_REMIND, function (slot0, slot1)
		getProxy(ServerNoticeProxy):setStopRemind(slot1)
	end)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.TRACK_OPEN_URL, function (slot0, slot1)
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildNotice(slot1))
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {}
end

return slot0_0
