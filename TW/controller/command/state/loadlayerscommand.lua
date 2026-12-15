slot0 = class("LoadLayersCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot2_1.type = LOAD_TYPE_LAYER
	slot3 = slot2_1.context

	slot3:extendData({
		isLayer = true
	})
	SCENE.CheckPreloadData(slot2_1, function ()
		slot0_1:sendNotification(GAME.LOAD_CONTEXT, slot2_1)
	end)
end

return slot0
