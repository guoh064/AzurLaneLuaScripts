local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("ForceReturnHomeCommand", pm.SimpleCommand)
slot1_0, slot2_0 = nil

slot3_0 = function()
	if slot1_0 then
		slot1_0:Stop()

		slot1_0 = nil
	end

	slot2_0 = nil
end

slot0.execute = function(slot0_1, slot1)
	local slot2
	slot2 = slot1:getBody()
	slot2 = slot2 or {}

	if pg.NewStoryMgr.GetInstance():IsRunning() then
		slot2_0 = slot2.tip or slot2_0

		if not slot1_0 then
			slot1_0 = Timer.New(function ()
				if pg.NewStoryMgr.GetInstance():IsRunning() then
					return
				end

				slot3_0()
				slot0_1:ReturnHome(slot2_0)
			end, 1, -1)

			slot1_0:Start()
		end

		return
	end

	slot3_0()
	slot0_1:ReturnHome(slot2.tip)
end

slot0.ReturnHome = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(ContextProxy):getCurrentContext()

	if not slot2 or slot2.mediator == LoginMediator then
		return
	end

	if slot1 then
		pg.TipsMgr.GetInstance():ShowTips(slot1)
	end

	if slot2.mediator == NewMainMediator then
		for slot6 = #slot2.children, 1, -1 do
			slot0:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot2.children[slot6]
			})
		end

		return
	end

	slot3 = slot2:retriveLastChild()

	if slot3 and slot3 ~= slot2 then
		slot0:sendNotification(GAME.REMOVE_LAYERS, {
			context = slot3
		})
	end

	slot0:sendNotification(GAME.GO_SCENE, SCENE.MAINUI)
end

return slot0
