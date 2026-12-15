slot0 = class("SummerFeastMediator", import("..TemplateMV.BackHillMediatorTemplate"))

slot0.listNotificationInterests = function(slot0)
	return {
		GAME.SEND_MINI_GAME_OP_DONE
	}
end

slot0.handleNotification = function(slot0_1, slot1)
	local slot3_1
	slot3_1 = slot1:getBody()

	if slot1:getName() == GAME.SEND_MINI_GAME_OP_DONE then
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
				slot0_1.viewComponent:UpdateView()
			end
		})
	end
end

return slot0
