local slot0_0
slot0_0 = class("AuctionGameMainEmojiMediator", import("view.base.ContextMediator"))
slot0_0.ON_CLICK_EMOJI = "AuctionGameMainEmojiMediator::ON_CLICK_EMOJI"
slot0_0.ON_CLICK_EMOJI_SWITCH = "AuctionGameMainEmojiMediator::ON_CLICK_EMOJI_SWITCH"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CLICK_EMOJI, function (slot0, slot1)
		slot0_1:sendNotification(GAME.AUCTION_GAME_EMOJI, slot1)
	end)
	slot0_1:bind(slot0_0.ON_CLICK_EMOJI_SWITCH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.AUCTION_GAME_SWITCH_EMOJI, slot1)
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.AUCTION_GAME_EMOJI_DONE] = function (slot0, slot1)
			slot0.viewComponent:closeView()
		end,
		[GAME.AUCTION_GAME_SWITCH_EMOJI_DONE] = function (slot0, slot1)
			slot0.viewComponent:OnRefreshSwitchEmojiBtn()
		end
	}
end

slot0_0.remove = function(slot0)
end

return slot0_0
