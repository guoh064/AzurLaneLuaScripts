local slot0_0
slot0_0 = class("CardPuzzleCardDetailMediator", ContextMediator)
slot0_0.DISPLAY_CARD_EFFECT = "DISPLAY_CARD_EFFECT"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.DISPLAY_CARD_EFFECT, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CardTowerCardEffectPreviewMediator,
			viewComponent = CardTowerCardEffectPreviewWindow,
			data = {
				card = slot1
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
