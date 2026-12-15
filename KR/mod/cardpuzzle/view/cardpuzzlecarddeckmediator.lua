local slot0_0
slot0_0 = class("CardPuzzleCardDeckMediator", ContextMediator)
slot0_0.SHOW_CARD = "SHOW_CARD"
slot0_0.CLOSE_LAYER = "CLOSE_LAYER"

slot0_0.register = function(slot0_1)
	local slot3
	slot3 = slot0_1.viewComponent

	slot3:SetCards(slot0_1.contextData.card, slot0_1.contextData.hand)
	slot0_1:bind(slot0_0.SHOW_CARD, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CardPuzzleCardDetailMediator,
			viewComponent = CardPuzzleCardDetailLayer,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.CLOSE_LAYER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.RESUME_BATTLE)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

slot0_0.onBackPressed = function(slot0, slot1)
	slot0:sendNotification(GAME.RESUME_BATTLE)
	slot0_0.super.onBackPressed(slot0, slot1)
end

slot0_0.remove = function(slot0)
end

return slot0_0
