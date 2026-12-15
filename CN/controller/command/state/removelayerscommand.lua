slot0 = class("RemoveLayersCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.context

	assert(isa(slot3_1, Context), "should be an instance of Context")

	slot4 = pg.SceneMgr.GetInstance()

	slot4:removeLayer(slot0_1.facade, slot3_1, function ()
		slot0_1:sendNotification(GAME.REMOVE_LAYER_DONE, slot3_1)
		existCall(slot2_1.callback)
	end)
end

return slot0
