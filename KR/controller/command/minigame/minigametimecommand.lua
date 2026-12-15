slot0 = class("MiniGameTimeCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2
	slot2 = slot1:getBody()

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildHubGames(slot2.id or 0, math.floor(slot2.time), ""))
end

return slot0
