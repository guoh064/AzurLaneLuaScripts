local slot0_0
slot0_0 = class("SuperBulinPopMediator", import("..base.ContextMediator"))
slot0_0.ON_SIMULATION_COMBAT = "event simulation combat"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SIMULATION_COMBAT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_SIMULATION,
			stageId = slot1.stageId,
			warnMsg = slot1.warnMsg,
			exitCallback = slot2
		})
	end)
end

return slot0_0
