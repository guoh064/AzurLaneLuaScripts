slot0 = class("ChangeSceneCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot5
	slot2 = slot1:getBody()
	slot5 = getProxy(ContextProxy):popContext()
	slot6 = Context.New()

	slot6:extendData(slot1:getType())
	SCENE.SetSceneInfo(slot6, slot2)
	slot0:sendNotification(GAME.LOAD_SCENE, {
		prevContext = slot5,
		context = slot6
	})
end

return slot0
