local slot0_0
slot0_0 = class("InstagramMainMediator", import("...base.ContextMediator"))
slot0_0.OPEN_CHAT = "InstagramMainMediator:OPEN_CHAT"
slot0_0.OPEN_JUUS = "InstagramMainMediator:OPEN_JUUS"
slot0_0.CLOSE_CHAT = "InstagramMainMediator:CLOSE_CHAT"
slot0_0.CLOSE_JUUS = "InstagramMainMediator:CLOSE_JUUS"
slot0_0.CHANGE_JUUS_TIP = "InstagramMainMediator:CHANGE_JUUS_TIP"
slot0_0.CHANGE_CHAT_TIP = "InstagramMainMediator:CHANGE_CHAT_TIP"
slot0_0.CLOSE_ALL = "InstagramMainMediator:CLOSE_ALL"
slot0_0.CLOSE_JUUS_DETAIL = "InstagramMainMediator:CLOSE_JUUS_DETAIL"
slot0_0.JUUS_BACK_PRESSED = "InstagramMainMediator:JUUS_BACK_PRESSED"
slot0_0.INS_BACK_PRESSED = "InstagramMainMediator:INS_BACK_PRESSED"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_CHAT, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = InstagramChatLayer,
			mediator = InstagramChatMediator,
			data = {
				groupName = slot0_1.viewComponent:getGroupName()
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_JUUS, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = InstagramLayer,
			mediator = InstagramMediator,
			data = {
				groupName = slot0_1.viewComponent:getGroupName()
			}
		}))
	end)
	slot0_1:bind(slot0_0.CLOSE_CHAT, function (slot0)
		slot0_1:removeSubLayers(InstagramChatMediator)
	end)
	slot0_1:bind(slot0_0.CLOSE_JUUS, function (slot0)
		slot0_1:removeSubLayers(InstagramMediator)
	end)
	slot0_1:bind(slot0_0.CLOSE_JUUS_DETAIL, function (slot0)
		slot0_1:sendNotification(InstagramMediator.CLOSE_DETAIL)
	end)
	slot0_1:bind(slot0_0.JUUS_BACK_PRESSED, function (slot0)
		slot0_1:sendNotification(InstagramChatMediator.BACK_PRESSED)
	end)
	slot0_1:bind(slot0_0.INS_BACK_PRESSED, function (slot0)
		slot0_1:sendNotification(InstagramMediator.BACK_PRESSED)
	end)
	slot0_1:bind(EasterEggView.ON_CLICK_EASTER_EGG, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PUZZLE_PIECE_OP, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		slot0_0.CHANGE_CHAT_TIP,
		slot0_0.CHANGE_JUUS_TIP,
		slot0_0.CLOSE_ALL
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == slot0_0.CHANGE_CHAT_TIP then
		slot0.viewComponent:ChangeChatTip()
	elseif slot2 == slot0_0.CHANGE_JUUS_TIP then
		slot0.viewComponent:ChangeJuusTip()
	elseif slot2 == slot0_0.CLOSE_ALL then
		slot0.viewComponent:closeView()
	end
end

return slot0_0
