local slot0_0, slot1_0
slot0_0 = class("MainReFluxSequence")
slot0_0.GUIDE_FLAG = false
slot1_0 = {
	{
		id = "Reflux",
		condition = function ()
			return true
		end,
		args = function ()
			return {}
		end
	}
}

slot0_0.Execute = function(slot0_1, slot1)
	if slot0_0.GUIDE_FLAG then
		MainGuideSequence.New():DoAction(slot1_0, slot1, true)

		slot0_0.GUIDE_FLAG = false

		return
	end

	if not slot0_1:ShouldHandleReflux() then
		slot1()

		return
	end

	seriesAsync({
		function (slot0)
			slot0_1:PlayReFluxCG(slot0)
		end,
		function (slot0)
			slot0_1:SkipToReFluxActivity()
			slot0()
		end
	})
end

slot0_0.ShouldHandleReflux = function(slot0)
	local slot1
	slot1 = getProxy(RefluxProxy)

	return slot1:isCanSign() and slot1:isInRefluxTime()
end

slot0_0.PlayReFluxCG = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot4_1
	slot2 = getProxy(RefluxProxy)
	slot3 = slot2:GetRefluxBgs()
	slot0_0.GUIDE_FLAG = true

	if #slot3 < 4 then
		slot1_1()

		return
	end

	if slot2.signCount ~= 0 then
		slot1_1()

		return
	end

	slot4_1 = RefluxAnimationPlayer.New(pg.UIMgr.GetInstance().OverlayUITop)
	slot5 = pg.m02

	slot5:sendNotification(GAME.START_REFLUX_CG)
	slot4_1:ExecuteAction("Play", slot3, function ()
		if slot0_1.player then
			slot4_1:Destroy()

			slot0_1.player = nil
		end

		pg.m02:sendNotification(GAME.END_REFLUX_CG)
		slot1_1()
	end)

	slot0_1.player = slot4_1
end

slot0_0.SkipToReFluxActivity = function(slot0)
	getProxy(RefluxProxy):SetAutoPopFlag(true)
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.REFLUX)
end

slot0_0.Dispose = function(slot0)
	if slot0.player and slot0.player:GetLoaded() then
		slot0.player:Destroy()

		slot0.player = nil
	end
end

return slot0_0
