slot0 = class("ExtraProtoResultCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot4, slot5
	slot2 = slot1:getBody()

	if slot2.result == 9998 then
		getProxy(WorldProxy).isProtoLock = true

		pg.TipsMgr.GetInstance():ShowTips(i18n("world_close"))

		slot4 = getProxy(ContextProxy):getCurrentContext()
		slot5 = slot4:retriveLastChild()

		if slot5 and slot5 ~= slot4 then
			slot0:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot5
			})
		end

		slot0:sendNotification(GAME.GO_SCENE, SCENE.MAINUI)
	else
		pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot2.result))
	end
end

return slot0
