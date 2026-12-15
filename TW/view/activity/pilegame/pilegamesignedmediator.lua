local slot0_0
slot0_0 = class("PileGameSignedMediator", import("...base.ContextMediator"))
slot0_0.ON_GET_AWARD = "PileGameSignedMediator:ON_GET_AWARD"
slot0_0.MINIGAME_ID = 5

slot0_0.register = function(slot0_1)
	local slot1
	slot1 = getProxy(MiniGameProxy)

	slot0_1:bind(slot0_0.ON_GET_AWARD, function (slot0)
		slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0_0.MINIGAME_ID,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end)
	slot0_1.viewComponent:SetData(slot1:GetHubByHubId(slot0_0.MINIGAME_ID))
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		MiniGameProxy.ON_HUB_DATA_UPDATE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == MiniGameProxy.ON_HUB_DATA_UPDATE then
		slot0.viewComponent:SetData(slot3)
		slot0.viewComponent:UpdateSigned()
	end
end

return slot0_0
