slot0 = class("EducateTriggerEndCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2 and slot2.callback
	slot4_1 = slot2.ids
	slot5_1 = slot2.selId
	slot6_1 = pg.child_ending[slot5_1].performance

	pg.ConnectionMgr.GetInstance():Send(27008, {
		ending_id = slot5_1,
		qualified_id = slot4_1
	}, 27009, function (slot0)
		if slot0.result == 0 then
			getProxy(EducateProxy):AddEnding(slot5_1, slot4_1)
			slot0_1:sendNotification(GAME.EDUCATE_TRIGGER_END_DONE)
			pg.PerformMgr.GetInstance():PlayGroup(slot6_1, function ()
				pg.PerformMgr.GetInstance():PlayOne(EducateConst.AFTER_END_PERFORM, function ()
					getProxy(EducateProxy):CheckGuide("EducateScene", true)
				end)
			end)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate trigger end error: ", slot0.result))
		end
	end)
end

return slot0
