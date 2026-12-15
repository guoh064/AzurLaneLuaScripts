slot0 = class("HomeSceneCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1:getBody()
	slot4 = getProxy(ContextProxy):getCurrentContext()
	slot5 = Context.New()

	slot5:extendData(slot1:getType())
	SCENE.SetSceneInfo(slot5, slot2)

	slot5.cleanStack = true

	slot0:sendNotification(GAME.LOAD_SCENE, {
		prevContext = slot4,
		context = slot5
	})
end

return slot0
