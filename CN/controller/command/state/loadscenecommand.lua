slot0 = class("LoadSceneCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1:getBody()
	slot2_1.type = LOAD_TYPE_SCENE
	slot2_1.prevContext = slot2_1.prevContext or getProxy(ContextProxy):getCurrentContext()

	SCENE.CheckPreloadData(slot2_1, function ()
		slot0_1:sendNotification(GAME.LOAD_CONTEXT, slot2_1)
	end)
end

return slot0
