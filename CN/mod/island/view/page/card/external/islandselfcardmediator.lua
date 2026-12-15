local slot0_0
slot0_0 = class("IslandSelfCardMediator", import("view.base.ContextMediator"))
slot0_0.SET_CARD_NAME = "IslandSelfCardMediator.SET_CARD_NAME"
slot0_0.SET_CARD_PHOTO = "IslandSelfCardMediator.SET_CARD_PHOTO"
slot0_0.SET_CARD_WORD = "IslandSelfCardMediator.SET_CARD_WORD"
slot0_0.SET_CARD_ACHVS = "IslandSelfCardMediator.SET_CARD_ACHVS"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SET_CARD_NAME, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_SET_NAME, {
			currency = 1,
			name = slot1
		})
	end)
	slot0_1:bind(slot0_0.SET_CARD_WORD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_SET_CARD_WORD, {
			word = slot1
		})
	end)
	slot0_1:bind(slot0_0.SET_CARD_PHOTO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_SET_CARD_PHOTO, {
			type = IslandCard.PHOTO_TYPE_ID,
			photo = tostring(slot1)
		})
	end)
	slot0_1:bind(slot0_0.SET_CARD_ACHVS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_SET_CARD_ACHVS, {
			achvIds = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ISLAND_SET_NAME_DONE,
		GAME.ISLAND_SET_CARD_WORD_DONE,
		GAME.ISLAND_SET_CARD_PHOTO_DONE,
		GAME.ISLAND_SET_CARD_ACHVS_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.ISLAND_SET_NAME_DONE then
		slot0.viewComponent:OnSetNameDone(slot3.name)
	elseif slot2 == GAME.ISLAND_SET_CARD_WORD_DONE then
		slot0.viewComponent:OnSetWordDone(slot3.word)
	elseif slot2 == GAME.ISLAND_SET_CARD_PHOTO_DONE then
		slot0.viewComponent:OnSetPhotoDone(slot3.photo)
	elseif slot2 == GAME.ISLAND_SET_CARD_ACHVS_DONE then
		slot0.viewComponent:OnSetAchvsDone(slot3.achvIds)
	end
end

return slot0_0
