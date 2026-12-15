local slot0_0
slot0_0 = class("HoloLiveLinkGameMediator", import(".MiniHubMediator"))

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot3_1
	slot3_1 = slot1:getBody()

	if slot1:getName() == GAME.SEND_MINI_GAME_OP_DONE and slot3_1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		seriesAsync({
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
				slot0_1.viewComponent:playStory()
			end
		})
	else
		slot0_0.super.handleNotification(slot0_1, slot1)
	end
end

return slot0_0
