local slot0_0
slot0_0 = class("CardPuzzleCombatPauseMediator", ContextMediator)
slot0_0.QUIT_COMBAT = "QUIT_COMBAT"
slot0_0.RESUME_COMBAT = "RESUME_COMBAT"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.QUIT_COMBAT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.QUIT_BATTLE)
	end)
	slot0_1:bind(slot0_0.RESUME_COMBAT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.RESUME_BATTLE)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.remove = function(slot0)
end

slot0_0.onBackPressed = function(slot0, slot1)
	slot0:sendNotification(GAME.RESUME_BATTLE)
	slot0_0.super.onBackPressed(slot0, slot1)
end

return slot0_0
