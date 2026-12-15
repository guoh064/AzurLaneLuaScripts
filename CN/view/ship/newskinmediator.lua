local slot0_0
slot0_0 = class("NewSkinMediator", import("..base.ContextMediator"))
slot0_0.SET_SKIN = "NewSkinMediator:SET_SKIN"
slot0_0.ON_EXIT = "NewSkinMediator:ON_EXIT"

slot0_0.register = function(slot0_1)
	local slot1
	slot1 = slot0_1.viewComponent

	slot1:setSkin(slot0_1.contextData.skinId)
	slot0_1:bind(slot0_0.SET_SKIN, function (slot0, slot1, slot2)
		local slot4, slot8, slot9
		for slot6, slot7 in ipairs(slot1) do
			slot8, slot9 = ShipPhantom.UnpackMark(slot7)

			slot0_1:sendNotification(GAME.SET_SHIP_SKIN, {
				shipId = slot8,
				phantomId = slot9,
				skinId = slot0_1.contextData.skinId
			})
		end

		getProxy(SettingsProxy):SetFlagShip(slot2)

		if slot2 then
			slot4 = getProxy(PlayerProxy):getRawData():GetShipPhantomMarks()
			slot4[1] = slot1[1]

			slot0_1:sendNotification(GAME.CHANGE_PLAYER_ICON, {
				skinPage = true,
				after = slot4
			})
		end

		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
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
