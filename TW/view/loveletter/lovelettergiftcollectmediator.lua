local slot0_0
slot0_0 = class("LoveLetterGiftCollectMediator", import("view.base.ContextMediator"))
slot0_0.ON_RECORD_GIFT = "LoveLetterGiftCollectMediator.ON_RECORD_GIFT"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_RECORD_GIFT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REALIZE_LOVE_LETTER_GIFT, {
			list = slot1
		})
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.REALIZE_LOVE_LETTER_GIFT_DONE] = function (slot0, slot1)
			slot0.viewComponent:closeView()
		end
	}
end

return slot0_0
