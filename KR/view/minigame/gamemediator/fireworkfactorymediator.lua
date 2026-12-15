local slot0_0
slot0_0 = class("FireworkFactoryMediator", import(".MiniHubMediator"))

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == MiniGameProxy.ON_HUB_DATA_UPDATE then
		slot0_1.viewComponent:SetMGHubData(slot3_1)
	elseif slot2 == GAME.SEND_MINI_GAME_OP_DONE and slot3_1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		slot4 = slot3_1.argList
		slot5 = slot3_1.cmd

		seriesAsync({
			function (slot0)
				slot0_1:sendNotification(GAME.MODIFY_MINI_GAME_DATA, {
					id = MiniGameDataCreator.ShrineGameID,
					map = {
						count = (getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.ShrineGameID):GetRuntimeData("count") or 0) + 1
					}
				})
				slot0()
			end,
			function (slot0)
				local slot1
				slot1 = slot3_1.awards

				if #slot1 > 0 then
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1, slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1.viewComponent:OnGetAwardDone(slot3_1)
			end
		})
		slot0_1.viewComponent:OnSendMiniGameOPDone(slot3_1)
	elseif slot2 == GAME.MODIFY_MINI_GAME_DATA_DONE then
		slot0_1.viewComponent:OnModifyMiniGameDataDone(slot3_1)
	else
		slot0_0.super.handleNotification(slot0_1, slot1)
	end
end

return slot0_0
