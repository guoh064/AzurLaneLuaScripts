slot0 = class("HandleOverDueAttireCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3
	slot3 = getProxy(AttireProxy):getExpiredChaces()

	if #slot3 > 0 then
		slot0:sendNotification(GAME.HANDLE_OVERDUE_ATTIRE_DONE, slot3)
	end
end

return slot0
