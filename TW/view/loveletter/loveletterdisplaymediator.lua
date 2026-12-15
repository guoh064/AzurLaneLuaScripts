local slot0_0
slot0_0 = class("LoveLetterDisplayMediator", import("view.base.ContextMediator"))
slot0_0.ON_UNLOCK_LETTER = "LoveLetterDisplayMediator.ON_UNLOCK_LETTER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_UNLOCK_LETTER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UNLOCK_LOVE_LETTER, {
			id = slot1
		})
	end)
	slot0_1.viewComponent:SetLoveLetter(slot0_1.contextData.groupId)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.UNLOCK_LOVE_LETTER_DONE] = function (slot0, slot1)
			slot0.viewComponent:DoOpenLetter()
		end
	}
end

return slot0_0
