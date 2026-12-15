local slot0_0
slot0_0 = class("IslandHudPanel", import("Mod.Island.Core.View.IslandBaseUnit"))

slot0_0.Init = function(slot0_1, ...)
	local slot1
	slot1 = slot0_1:GetLoader()
	slot0_1.requestUI = slot1:GetPrefab("ui/" .. slot0_1:GetUIName(), "", true, function (slot0)
		slot0_1._go = slot0
		slot0_1._tf = slot0.transform

		slot0_0.super.Init(slot0_1, slot0)
		setParent(slot0, slot0_1.parentTF)
		slot0.transform:SetAsFirstSibling()
	end)
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.super.Ctor(slot0, slot2)

	slot0.parentTF = slot1

	slot0:InitHudHeight()
end

slot0_0.GetUIName = function(slot0)
	return "IslandCollectHud"
end

slot0_0.OnInit = function(slot0, slot1)
	assert(slot1)

	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.name = slot0._tf:Find("name_bg/name")
	slot0.productIcon = slot0._tf:Find("productIcon")
	slot0.timeTF = slot0._tf:Find("process/layout/time")
	slot0.energyTF = slot0._tf:Find("process/layout/enrgy_bar")
	slot0.numProcessTF = slot0._tf:Find("name_bg/name/numer")
	slot0.timeMgr = pg.TimeMgr.GetInstance()

	slot0:UpdateHudDisplay()
end

slot0_0.InitHudHeight = function(slot0)
	slot0.heightUnitDic = {}
	slot1 = pg.island_set.information_hud_height.key_value_varchar[2]

	for slot5, slot6 in pairs(pg.island_set.information_hud_height.key_value_varchar[1]) do
		slot0.heightUnitDic[slot6] = slot1
	end
end

slot0_0.ShowUnitHud = function(slot0, slot1, slot2, slot3)
	slot0.unitId = slot1
	slot0.position = pg.island_world_objects[slot0.unitId].param.position
	slot0.height = slot3 or 1

	slot0:UpdateUnitHud(slot2)
end

slot0_0.UpdateUnitHud = function(slot0, slot1)
	slot0.hudInfo = slot1

	if slot0:IsLoaded() then
		slot0:UpdateHudDisplay()
	end
end

slot0_0.UpdateHudDisplay = function(slot0)
	local slot1
	setActive(slot0._tf, slot0.active)

	if slot0.hudInfo.name then
		setActive(slot0.name, true)
		setText(slot0.name, slot0.hudInfo.name)
	else
		setActive(slot0.name, false)
	end

	if slot0.hudInfo.hudState then
		slot1 = slot0.hudInfo.hudState

		setActive(slot0.timeTF, true)

		if slot1.stateEndTime then
			slot0:UpdateTime(slot1)
		else
			setText(slot0.timeTF, slot1.stateText)
		end
	else
		setActive(slot0.timeTF, false)
	end

	if slot0.hudInfo.process then
		setActive(slot0.energyTF, true)
		setSlider(slot0.energyTF, 0, 1, slot0.hudInfo.process)
	else
		setActive(slot0.energyTF, false)
	end

	if slot0.hudInfo.numProcess then
		setActive(slot0.numProcessTF, true)
		setText(slot0.numProcessTF, slot0.hudInfo.numProcess)
	else
		setActive(slot0.numProcessTF, false)
	end

	if slot0.hudInfo.itemIcon then
		GetImageSpriteFromAtlasAsync(slot0.hudInfo.itemIcon, "", slot0.productIcon)
	end
end

slot0_0.HideHud = function(slot0)
	if slot0._tf then
		setActive(slot0._tf, false)

		slot0.active = false
	end
end

slot0_0.UpdateTime = function(slot0, slot1)
	local slot2
	if not slot1 then
		return
	end

	if slot1.stateEndTime then
		slot2 = slot1.stateEndTime - slot0.timeMgr:GetServerTime()

		if slot2 > 0 then
			setText(slot0.timeTF, slot0.timeMgr:DescCDTime(slot2))
		end
	end
end

slot0_0.Update = function(slot0)
	if not slot0:IsLoaded() then
		return
	end

	slot0:UpdateTime(slot0.hudInfo.hudState)
end

slot0_0.LateUpdate = function(slot0)
	local slot2
	if not slot0:IsLoaded() then
		return
	end

	slot2 = Vector3(slot0.position[1], slot0.position[2], slot0.position[3]) + Vector3(0, slot0.height, 0)

	if not IslandCalcUtil.IsInViewport(slot2) then
		setActive(slot0._tf, false)
	else
		setActive(slot0._tf, true)

		slot0._tf.localPosition = IslandCalcUtil.WorldPosition2LocalPosition(slot0.parentTF, slot2)
	end
end

slot0_0.OnDispose = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end
end

slot0_0.Clear = function(slot0)
end

return slot0_0
