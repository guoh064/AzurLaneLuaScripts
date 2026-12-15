local slot0_0
slot0_0 = class("ShootingGameMediator", import(".MiniHubMediator"))

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot5, slot3_1
	slot3_1 = slot1:getBody()

	if slot1:getName() == GAME.SEND_MINI_GAME_OP_DONE and slot3_1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		local slot4_1
		slot4_1 = {}

		slot4_1[1] = function (slot0)
			local slot1
			slot1 = slot3_1.awards

			if #slot1 > 0 then
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1, slot0)
			else
				slot0()
			end
		end

		slot4_1[2] = function (slot0)
			slot0_1.viewComponent:OnGetAwardDone(slot3_1)
			slot0()
		end

		slot5 = slot0_1.viewComponent

		slot5:updateAfterFinish()

		slot5 = slot0_1.viewComponent

		slot5:showResultPanel(slot3_1.awards, function ()
			seriesAsync(slot4_1)
			slot0_1.viewComponent:OnSendMiniGameOPDone(slot3_1)
		end)

		return
	end

	slot0_0.super.handleNotification(slot0_1, slot1)
end

return slot0_0
