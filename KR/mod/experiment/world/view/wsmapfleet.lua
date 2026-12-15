local slot0_0
slot0_0 = class("WSMapFleet", import(".WSMapTransform"))
slot0_0.Fields = {
	rtShadow = "userdata",
	attaches = "table",
	rtArrow = "userdata",
	rtSub = "userdata",
	selected = "boolean",
	rtDamage = "userdata",
	fleet = "table",
	spineRole = "table",
	rtRetreat = "userdata",
	rtFx = "userdata",
	timerHealth = "table",
	theme = "table",
	rtHealth = "userdata",
	moveTurnCount = "number",
	rtMoveTurn = "userdata",
	active = "boolean",
	submarineSupport = "boolean"
}
slot0_0.Listeners = {
	onUpdate = "Update"
}
slot0_0.EventUpdateSelected = "WSMapFleet.EventUpdateSelected"

slot0_0.GetResName = function(slot0)
	return "ship_tpl"
end

slot0_0.Setup = function(slot0, slot1, slot2)
	slot0.fleet = slot1

	slot0.fleet:AddListener(WorldMapFleet.EventUpdateLocation, slot0.onUpdate)
	slot0.fleet:AddListener(WorldMapFleet.EventUpdateShipOrder, slot0.onUpdate)
	slot0.fleet:AddListener(WorldMapFleet.EventUpdateBuff, slot0.onUpdate)
	slot0.fleet:AddListener(WorldMapFleet.EventUpdateDamageLevel, slot0.onUpdate)

	slot0.theme = slot2
	slot0.attaches = {}

	slot0:Init()
end

slot0_0.Dispose = function(slot0)
	slot0.fleet:RemoveListener(WorldMapFleet.EventUpdateLocation, slot0.onUpdate)
	slot0.fleet:RemoveListener(WorldMapFleet.EventUpdateShipOrder, slot0.onUpdate)
	slot0.fleet:RemoveListener(WorldMapFleet.EventUpdateBuff, slot0.onUpdate)
	slot0.fleet:RemoveListener(WorldMapFleet.EventUpdateDamageLevel, slot0.onUpdate)
	slot0:ClearAttaches()
	slot0:ClearHealthTimer()
	slot0_0.super.Dispose(slot0)
end

slot0_0.Init = function(slot0)
	slot0.rtRetreat = slot0.transform:Find("retreat")
	slot0.rtArrow = slot0.transform:Find("arrow")
	slot0.rtFx = slot0.transform:Find("fx")
	slot0.rtShadow = slot0.transform:Find("shadow")
	slot0.rtSub = slot0.transform:Find("marks/sub")
	slot0.rtDamage = slot0.transform:Find("marks/damage")
	slot0.rtMoveTurn = slot0.transform:Find("marks/move_turn")
	slot0.rtHealth = slot0.transform:Find("Health")

	setActive(slot0.rtRetreat, false)
	setActive(slot0.rtArrow, false)
	setActive(slot0.rtSub, false)
	setActive(slot0.rtDamage, false)
	setActive(slot0.rtMoveTurn, false)
	setActive(slot0.rtHealth, false)

	slot0.transform.name = "fleet_" .. slot0.fleet.id
	slot0.transform.localEulerAngles = Vector3(-slot0.theme.angle, 0, 0)
	slot0.rtShadow.localPosition = Vector3.zero

	slot0:Update()
	slot0:UpdateActive(slot0.active or true)
	slot0:UpdateSelected(slot0.selected or false)
	slot0:UpdateSubmarineSupport()
	slot0:UpdateModelScale(Vector3(0.4, 0.4, 1))
	slot0:UpdateModelAngles(Vector3.zero)

	slot0.moveTurnCount = 0
end

slot0_0.LoadSpine = function(slot0_1, slot1_1)
	local slot3, slot4_1
	slot3 = slot0_1.fleet
	slot4_1 = SpineRole.New(slot3:GetFlagShipVO())

	slot4_1:Load(function ()
		if slot0_1.modelType ~= WorldConst.ModelSpine then
			slot4_1:Dispose()

			return
		end

		slot4_1:SetRaycastTarget(false)
		slot4_1:SetAnchoredPosition3D(Vector3.zero)
		slot4_1:SetLocalScale(Vector3.one)
		slot4_1:SetLayer(Layer.UI)
		slot4_1:SetParent(slot0_1.model)

		slot0_1.modelComps = {
			slot4_1
		}
		slot0_1.spineRole = slot4_1

		slot1_1()
	end, slot0_1.modelResAsync, slot4_1.ORBIT_KEY_SLG)
end

slot0_0.UnloadSpine = function(slot0)
	if slot0.spineRole then
		slot0.spineRole:Dispose()

		slot0.spineRole = nil
	end
end

slot0_0.Update = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.fleet

	if slot1 == nil or slot1 == WorldMapFleet.EventUpdateLocation and not slot0_1.isMoving then
		slot0_1.transform.anchoredPosition3D = slot0_1.theme:GetLinePosition(slot2.row, slot2.column)
	end

	if slot1 == nil or slot1 == WorldMapFleet.EventUpdateLocation then
		slot0_1:SetModelOrder(WorldConst.LOFleet, slot2.row)
		underscore.each(slot0_1.attaches, function (slot0)
			slot0.modelOrder = slot0_1.modelOrder
		end)
	end

	if slot1 == nil or slot1 == WorldMapFleet.EventUpdateShipOrder then
		slot0_1:LoadModel(WorldConst.ModelSpine, slot2:GetPrefab(), nil, true, function ()
			slot0_1.model:SetParent(slot0_1.transform:Find("ship"), false)
		end)
	end

	if slot1 == nil or slot1 == WorldMapFleet.EventUpdateBuff then
		slot0_1:UpdateAttaches()
	end

	if slot1 == nil or slot1 == WorldMapFleet.EventUpdateDamageLevel then
		slot0_1:UpdateDamageLevel()
	end
end

slot0_0.UpdateActive = function(slot0, slot1)
	if slot0.active ~= slot1 then
		slot0.active = slot1

		setActive(slot0.transform, slot0.active)
	end
end

slot0_0.UpdateSelected = function(slot0, slot1)
	if slot0.selected ~= slot1 then
		slot0.selected = slot1

		setActive(slot0.rtArrow, slot0.selected)
		slot0:DispatchEvent(slot0_0.EventUpdateSelected)
	end
end

slot0_0.UpdateSubmarineSupport = function(slot0)
	local slot1
	slot1 = nowWorld()
	slot2 = slot1:IsSubmarineSupporting()

	setActive(slot0.rtSub, slot2)

	if slot2 then
		setGray(slot0.rtSub, not slot1:GetSubAidFlag(), false)
	end
end

slot0_0.UpdateAttaches = function(slot0)
	local slot1
	slot1 = slot0.fleet:GetBuffFxList()

	for slot5 = #slot1 + 1, #slot0.attaches do
		slot0.attaches[slot5]:Unload()
	end

	for slot5 = #slot0.attaches + 1, #slot1 do
		slot6 = WPool:Get(WSMapEffect)
		slot6.transform = createNewGameObject("mapEffect")

		slot6.transform:SetParent(slot0.rtFx, false)

		slot6.modelOrder = slot0.modelOrder

		table.insert(slot0.attaches, slot6)
	end

	for slot5 = 1, #slot1 do
		slot6 = slot0.attaches[slot5]

		slot6:Setup(WorldConst.GetBuffEffect(slot1[slot5]))
		slot6:Load()
	end
end

slot0_0.ClearAttaches = function(slot0)
	local slot1
	slot1 = _.map(slot0.attaches, function (slot0)
		return slot0.transform
	end)

	WPool:ReturnArray(slot0.attaches)

	for slot5, slot6 in ipairs(slot1) do
		Destroy(slot6)
	end

	slot0.attaches = {}
end

slot0_0.UpdateDamageLevel = function(slot0)
	local slot1
	slot1 = slot0.fleet.damageLevel

	setActive(slot0.rtDamage, slot1 > 0)

	for slot5 = 1, #WorldConst.DamageBuffList do
		setActive(slot0.rtDamage:Find(slot5), slot1 == slot5)
	end
end

slot0_0.PlusMoveTurn = function(slot0)
	slot0.moveTurnCount = slot0.moveTurnCount + 1

	setText(slot0.rtMoveTurn:Find("Text"), slot0.moveTurnCount)
	setActive(slot0.rtMoveTurn, slot0.moveTurnCount > 0)
end

slot0_0.ClearMoveTurn = function(slot0)
	slot0.moveTurnCount = 0

	setActive(slot0.rtMoveTurn, false)
end

slot0_0.DisplayHealth = function(slot0_1)
	slot0_1:ClearHealthTimer()
	setActive(slot0_1.rtHealth, true)

	slot0_1.timerHealth = Timer.New(function ()
		setActive(slot0_1.rtHealth, false)

		slot0_1.timerHealth = nil
	end, 2)

	slot0_1.timerHealth:Start()
end

slot0_0.ClearHealthTimer = function(slot0)
	if slot0.timerHealth then
		slot0.timerHealth:Stop()

		slot0.timerHealth = nil

		setActive(slot0.rtHealth, false)
	end
end

return slot0_0
