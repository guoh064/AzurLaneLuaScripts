slot0 = class("ChangeSceneCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = slot1:getType()
	slot4 = getProxy(ContextProxy):getCurrentContext()
	slot4.skipBack = true
	slot5 = Context.New()

	slot5:extendData(slot3)
	SCENE.SetSceneInfo(slot5, slot2)
	slot0:sendNotification(GAME.LOAD_SCENE, {
		prevContext = slot4,
		context = slot5
	})
end

return slot0
