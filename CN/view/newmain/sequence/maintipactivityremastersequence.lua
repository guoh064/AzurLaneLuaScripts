local slot0_0
slot0_0 = class("MainTipActivityRemasterSequence")
slot0_0.isTip = false

slot0_0.Execute = function(slot0, slot1)
	if slot0_0.isTip then
		slot1()

		return
	end

	if not getProxy(ActivityRemasterProxy):ShouldShowActiveBtn() then
		slot1()

		return
	end

	slot0:ShowTips(slot1)
end

slot0_0.ShowTips = function(slot0, slot1)
	slot0_0.isTip = true

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTREMASTE)
end

return slot0_0
