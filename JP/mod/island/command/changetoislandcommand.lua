slot0 = class("ChangeToIslandCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2
	slot2 = slot1:getBody()
	slot3 = slot1:getType()
	getProxy(ContextProxy):getCurrentContext().skipBack = true

	pg.m02:sendNotification(GAME.ISLAND_ENTER, slot2)
end

return slot0
