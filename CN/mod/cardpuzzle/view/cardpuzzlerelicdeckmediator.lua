local slot0_0
slot0_0 = class("CardPuzzleRelicDeckMediator", ContextMediator)
slot0_0.SHOW_GIFT = "SHOW_GIFT"
slot0_0.CLOSE_LAYER = "CLOSE_LAYER"

slot0_0.register = function(slot0_1)
	local slot2
	slot2 = slot0_1.viewComponent

	slot2:SetGifts(slot0_1.contextData.relicList)
	slot0_1:bind(slot0_0.SHOW_GIFT, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CardPuzzleRelicDetailMediator,
			viewComponent = CardPuzzleRelicDetailLayer,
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

slot0_0.remove = function(slot0)
end

return slot0_0
