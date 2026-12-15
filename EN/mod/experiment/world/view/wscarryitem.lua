local slot0_0
slot0_0 = class("WSCarryItem", import(".WSMapTransform"))
slot0_0.Fields = {
	wsMapPath = "table",
	carryItem = "table",
	followList = "table",
	theme = "table",
	fleet = "table",
	active = "boolean"
}
slot0_0.Listeners = {
	onUpdate = "Update",
	onMoveEnd = "OnMoveEnd"
}

slot0_0.GetResName = function(slot0)
	return "event_tpl"
end

slot0_0.Setup = function(slot0, slot1, slot2, slot3)
	slot0.fleet = slot1

	slot0.fleet:AddListener(WorldMapFleet.EventUpdateLocation, slot0.onUpdate)

	slot0.carryItem = slot2

	slot0.carryItem:AddListener(WorldCarryItem.EventUpdateOffset, slot0.onUpdate)

	slot0.theme = slot3

	slot0:Init()
end

slot0_0.Dispose = function(slot0)
	slot0.fleet:RemoveListener(WorldMapFleet.EventUpdateLocation, slot0.onUpdate)
	slot0.carryItem:RemoveListener(WorldCarryItem.EventUpdateOffset, slot0.onUpdate)

	if slot0.wsMapPath then
		slot0.wsMapPath:RemoveListener(WSMapPath.EventArrived, slot0.onMoveEnd)
		slot0.wsMapPath:Dispose()
	end

	slot0_0.super.Dispose(slot0)
end

slot0_0.Init = function(slot0)
	slot1 = slot0.transform
	slot1.name = "carry_item_" .. slot0.carryItem.id
	slot1.localEulerAngles = Vector3(-slot0.theme.angle, 0, 0)

	slot0:Update()
	slot0:UpdateActive(slot0.active or true)
	slot0:UpdateModelScale(slot0.carryItem:GetScale())
end

slot0_0.Update = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot0_1.transform
	slot3 = slot0_1.fleet
	slot4 = slot0_1.carryItem
	slot5, slot6 = slot0_1:GetLocation()

	if not slot0_1.isMoving and (slot1 == nil or slot1 == WorldMapFleet.EventUpdateLocation or slot1 == WorldCarryItem.EventUpdateOffset) then
		slot2.anchoredPosition3D = slot0_1.theme:GetLinePosition(slot5, slot6)
	end

	if slot1 == nil or slot1 == WorldMapFleet.EventUpdateLocation or slot1 == WorldCarryItem.EventUpdateOffset then
		slot0_1:SetModelOrder(WorldConst.LOFleet, slot5)
	end

	if slot1 == nil then
		local slot8_1, slot9_1
		slot7 = slot4:IsAvatar()
		slot8_1 = slot2:Find("char")
		slot9_1 = slot2:Find("icon")

		setActive(slot8_1, slot7)
		setActive(slot9_1, not slot7)

		if slot7 then
			slot0_1:LoadModel(WorldConst.ModelSpine, slot4.config.icon, nil, true, function ()
				slot0_1.model:SetParent(slot8_1:Find("ship"), false)
			end)
		else
			slot0_1:LoadModel(WorldConst.ModelPrefab, WorldConst.ResBoxPrefab .. slot4.config.icon, slot4.config.icon, true, function ()
				slot0_1.model:SetParent(slot9_1, false)
			end)
		end

		setActive(slot2:Find("buffs"), false)
		setActive(slot2:Find("map_buff"), false)
	end
end

slot0_0.UpdateActive = function(slot0, slot1)
	if slot0.active ~= slot1 then
		slot0.active = slot1

		setActive(slot0.transform, slot0.active)
	end
end

slot0_0.FollowPath = function(slot0_1, slot1_1)
	if not slot0_1.wsMapPath then
		slot0_1.wsMapPath = WSMapPath.New()

		slot0_1.wsMapPath:Setup(slot0_1.theme)
		slot0_1.wsMapPath:AddListener(WSMapPath.EventArrived, slot0_1.onMoveEnd)
	end

	slot0_1.followList = slot0_1.followList or {}

	table.insert(slot0_1.followList, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1:GetLocation()

		slot0_1.wsMapPath:UpdateObject(slot0_1)
		slot0_1.wsMapPath:UpdateAction(WorldConst.ActionMove)
		slot0_1.wsMapPath:UpdateDirType(WorldConst.DirType2)
		slot0_1.wsMapPath:StartMove({
			row = slot0,
			column = slot1
		}, slot1_1)
	end)

	if not slot0_1.isMoving then
		slot0_1:OnMoveEnd()
	end

	return slot0_1.wsMapPath
end

slot0_0.OnMoveEnd = function(slot0, slot1)
	if #slot0.followList > 0 then
		table.remove(slot0.followList, 1)()
	end
end

slot0_0.GetLocation = function(slot0)
	return slot0.fleet.row + slot0.carryItem.offsetRow, slot0.fleet.column + slot0.carryItem.offsetColumn
end

return slot0_0
