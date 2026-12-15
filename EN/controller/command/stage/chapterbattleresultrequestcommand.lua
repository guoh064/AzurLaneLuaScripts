slot0 = class("ChapterBattleResultRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot1.body
	slot2_1 = slot2_1 or {}
	slot3_1 = slot2_1.isSkipBattle

	pg.ConnectionMgr.GetInstance():Send(13106, {
		arg = 0
	}, 13105, function (slot0)
		getProxy(ChapterProxy):OnBattleFinished(slot0, slot3_1)
		existCall(slot2_1.callback)
	end)
end

return slot0
