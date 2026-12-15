local slot0_0
slot0_0 = class("IslandCancelAnimationOpView", import(".IslandBaseHudView"))

slot0_0.GetUIName = function(slot0)
	return "IslandTopHeadHudUI"
end

slot0_0.GetUIParent = function(slot0, slot1)
	return slot0:GetView().layer2OpContianer
end

slot0_0.GetHeadOffset = function(slot0)
	return Vector3(0, 1.8, 0)
end

slot0_0.OnInit = function(slot0, slot1)
	slot0.cancelAnimationOpTpl = slot0._tf:Find("tpls/IslandCancelAnimationOpTpl")
	slot0.cancelAnimationOpTpls = {}

	slot0_0.super.OnInit(slot0, slot1)
end

slot0_0.ShowCancelableAnimationOp = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot0_1:GenUnitData(slot1.id, slot1.unitType)
	slot3 = slot0_1:GetUnitHudRoot(slot2):Find("aniamtionOpContainer")
	slot4 = slot0_1.cancelAnimationOpTpls[slot2.key]
	slot4 = slot4 or Object.Instantiate(slot0_1.cancelAnimationOpTpl, slot3)

	setParent(slot4, slot3)
	setActive(slot4, true)

	slot0_1.cancelAnimationOpTpls[slot2.key] = slot4

	onButton(slot0_1, slot4, function ()
		slot0_1:NotifiyCore(ISLAND_EVT.CANCEL_COUPLE_ACTION)
	end, SFX_PANEL)
end

slot0_0.HideCancelableAnimationOp = function(slot0, slot1)
	local slot3
	slot3 = slot0.cancelAnimationOpTpls[slot0:GenUnitData(slot1.id, slot1.unitType).key]

	if not slot3 then
		return
	end

	setActive(slot3, false)
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)

	for slot4, slot5 in pairs(slot0.cancelAnimationOpTpls) do
		Object.Destroy(slot5)
	end

	slot0.cancelAnimationOpTpls = nil
end

return slot0_0
