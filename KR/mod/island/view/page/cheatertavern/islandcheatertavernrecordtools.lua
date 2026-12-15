local slot0_0
slot0_0 = {
	LOST = 0,
	WIN = 1,
	LEAVE = 2
}

slot0_0.StartGame = function()
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildCheaterTavernGame(0, 0))

	slot0_0.startTime = pg.TimeMgr.GetInstance():GetServerTime()
	slot0_0.scoreBefore = PlayRoomTools.GetPtScrore(PlayRoomTools.GetGameTypeID())
	slot0_0.turnCnt = 0
	slot0_0.roundCnt = 0
	slot0_0.duration = 0
end

slot0_0.StopPlayTime = function()
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildCheaterTavernGame(1, pg.TimeMgr.GetInstance():GetServerTime() - slot0_0.startTime))
end

slot0_0.RecordResult = function(slot0)
	slot0_0.StopPlayTime()
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildCheaterTavernResult(slot0, slot0_0.scoreBefore, PlayRoomTools.GetPtScrore(PlayRoomTools.GetGameTypeID()), slot0_0.turnCnt, slot0_0.roundCnt, slot0_0.duration))
end

slot0_0.AddTurnCnt = function()
	slot0_0.turnCnt = slot0_0.turnCnt + 1
end

slot0_0.AddRoundCnt = function()
	slot0_0.roundCnt = slot0_0.roundCnt + 1
end

slot0_0.StartPutCardTime = function()
	slot0_0.putCardTime = pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.StopPutCardTime = function()
	slot0_0.duration = slot0_0.duration + pg.TimeMgr.GetInstance():GetServerTime() - slot0_0.putCardTime
end

return slot0_0
