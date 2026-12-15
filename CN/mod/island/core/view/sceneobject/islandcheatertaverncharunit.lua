local slot0_0
slot0_0 = class("IslandCheaterTavernCharUnit", import(".IslandSceneUnit"))

slot0_0.OnAttach = function(slot0, slot1)
	slot0_0.super.OnAttach(slot0, slot1)

	slot0.tf = tf(slot1)
	slot0.seatId = slot0.data.index
	slot0.animator = slot0.tf:GetChild(0):GetComponent(typeof(UnityEngine.Animator))

	slot0:InitDisplayState()
end

slot0_0.OnPlayerOut = function(slot0, slot1)
	if slot1 then
		pg.ViewUtils.SetLayer(slot0.tf, Layer.Default)
	end

	slot0.animator:CrossFadeInFixedTime("fallout", 0, 0)
	setActive(slot0.effectGo, true)
end

slot0_0.OnPlayerQuestion = function(slot0_1)
	if slot0_1.questTimer then
		slot0_1.questTimer:Stop()
	end

	pg.ViewUtils.SetLayer(slot0_1.tf, Layer.Default)

	slot0_1.questTimer = Timer.New(function ()
		pg.ViewUtils.SetLayer(slot0_1.tf, Layer.UIHidden)
	end, IslandCheaterTavernConst.qusanimationTime, 1)

	slot0_1.questTimer:Start()
end

slot0_0.OnPlayWinAnimation = function(slot0_1)
	if slot0_1.winTimer then
		slot0_1.winTimer:Stop()
	end

	pg.ViewUtils.SetLayer(slot0_1.tf, Layer.Default)

	slot0_1.winTimer = Timer.New(function ()
		pg.ViewUtils.SetLayer(slot0_1.tf, Layer.UIHidden)
	end, IslandCheaterTavernConst.winAnimationTime, 1)

	slot0_1.winTimer:Start()
end

slot0_0.InitDisplayState = function(slot0)
	local slot1, slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetCheaterTavernAgency()

	if not slot1:IsConnecting() then
		return
	end

	if IsNil(slot0.tf) then
		return
	end

	slot2 = slot1:GetMainPlayer()

	if slot2 then
		if slot0.seatId == slot2.seat then
			pg.ViewUtils.SetLayer(slot0.tf, Layer.UIHidden)
		else
			pg.ViewUtils.SetLayer(slot0.tf, Layer.Default)
		end
	end
end

slot0_0.OnDetach = function(slot0)
	if slot0.questTimer then
		slot0.questTimer:Stop()
	end

	if slot0.winTimer then
		slot0.winTimer:Stop()
	end

	if slot0.effectGo then
		setActive(slot0.effectGo, false)
	end
end

slot0_0.SetEffect = function(slot0, slot1)
	slot0.effectGo = slot1
end

return slot0_0
