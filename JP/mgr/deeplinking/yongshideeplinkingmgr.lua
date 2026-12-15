local slot1, slot0_0, slot2_0, slot3_0, slot4_0
pg = pg or {}
slot0_0 = pg
slot0_0.YongshiDeepLinkingMgr = singletonClass("YongshiDeepLinkingMgr")
slot1 = slot0_0.YongshiDeepLinkingMgr
slot2_0 = true

slot3_0 = function(slot0)
	if slot2_0 then
		originalPrint(slot0)
	end
end

slot1.SetData = function(slot0, slot1)
	slot3_0("SetData......")

	slot0.deepLinking = slot1

	slot0:SwitchScene()
end

slot1.ShouldSwitchScene = function(slot0)
	local slot2
	if slot0.deepLinking == nil or slot0.deepLinking:IsEmpty() then
		slot3_0("deepLinking is empty")

		return false
	end

	if not slot0_0.m02 then
		slot3_0("game is not start")

		return false
	end

	slot2 = getProxy(ContextProxy):getCurrentContext()

	if not slot2 then
		slot3_0("game is not start")

		return false
	end

	if slot2.mediator == LoginMediator then
		slot3_0("player is not created")

		return false
	end

	if slot2.mediator == CombatLoadMediator or slot2.mediator == BattleMediator then
		slot3_0("game is in battle")
		slot0:Clear()

		return false
	end

	return true
end

slot4_0 = function(slot0, slot1)
	slot3_0("Switch......" .. slot0 .. "-" .. slot1)

	if slot0 == "1" then
		slot0_0.m02:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD)
	end
end

slot1.SwitchScene = function(slot0)
	slot3_0("SwitchScene......")

	if slot0:ShouldSwitchScene() then
		slot4_0(slot0.deepLinking.page, slot0.deepLinking.arg)
		slot0:Clear()
	end
end

slot1.Clear = function(slot0)
	slot3_0("Clear......")
	slot0.deepLinking:Clear()

	slot0.deepLinking = nil
end
