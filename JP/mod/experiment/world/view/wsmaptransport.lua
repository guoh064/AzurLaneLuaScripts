local slot0_0
slot0_0 = class("WSMapTransport", import("...BaseEntity"))
slot0_0.Fields = {
	map = "table",
	column = "number",
	wsMapPath = "table",
	transform = "userdata",
	dir = "number",
	rtForbid = "userdata",
	updateTimer = "table",
	row = "number",
	rtClick = "userdata",
	rtBottom = "userdata",
	rtDanger = "userdata"
}
slot0_0.Listeners = {
	onArrived = "OnArrived",
	onStartTrip = "OnStartTrip"
}

slot0_0.GetResName = function()
	return "world_cell_transport"
end

slot0_0.GetName = function(slot0, slot1, slot2)
	return "transport_" .. slot0 .. "_" .. slot1 .. "_" .. slot2
end

slot0_0.Setup = function(slot0, slot1, slot2, slot3, slot4)
	slot0.row = slot1
	slot0.column = slot2
	slot0.dir = slot3
	slot0.map = slot4

	slot0.wsMapPath:AddListener(WSMapPath.EventStartTrip, slot0.onStartTrip)
	slot0.wsMapPath:AddListener(WSMapPath.EventArrived, slot0.onArrived)
	slot0:Init()
end

slot0_0.Dispose = function(slot0)
	slot0.wsMapPath:RemoveListener(WSMapPath.EventStartTrip, slot0.onStartTrip)
	slot0.wsMapPath:RemoveListener(WSMapPath.EventArrived, slot0.onArrived)
	slot0:DisposeUpdateTimer()
	slot0:UpdateAlpha(1)
	slot0:Clear()
end

slot0_0.Init = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0.transform
	slot0.rtClick = slot1:Find("click")
	slot0.rtBottom = slot1:Find("bottom")
	slot0.rtDanger = slot1:Find("danger")
	slot0.rtForbid = slot1:Find("forbid")
	slot2 = slot0.row
	slot3 = slot0.column
	slot4 = slot0.dir
	slot1.name = slot0_0.GetName(slot2, slot3, slot4)
	slot5 = 0

	if slot4 == WorldConst.DirDown then
		slot2 = slot2 + 1
		slot5 = -90
	elseif slot4 == WorldConst.DirLeft then
		slot3 = slot3 - 1
		slot5 = 180
	elseif slot4 == WorldConst.DirUp then
		slot2 = slot2 - 1
		slot5 = 90
	elseif slot4 == WorldConst.DirRight then
		slot3 = slot3 + 1
		slot5 = 0
	end

	slot1.localEulerAngles = Vector3(0, 0, slot5)
	slot1.anchoredPosition = slot0.map.theme:GetLinePosition(slot2, slot3)
	slot6 = slot0.map.theme.cellSize
	slot1.localScale = Vector3(slot6.x / slot1.sizeDelta.x, slot6.y / slot1.sizeDelta.y, 1)

	if slot0.wsMapPath:IsMoving() then
		slot0:OnStartTrip()
	end
end

slot0_0.UpdateAlpha = function(slot0, slot1)
	setImageAlpha(slot0.rtBottom, slot1)
	setImageAlpha(slot0.rtDanger, slot1)
	setImageAlpha(slot0.rtForbid, slot1)
end

slot0_0.OnStartTrip = function(slot0)
	slot0:StartUpdateTimer()
end

slot0_0.OnArrived = function(slot0)
	slot0:DisposeUpdateTimer()
end

slot0_0.StartUpdateTimer = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.wsMapPath.wsObject

	if slot1_1.class == WSMapFleet then
		local slot2_1, slot3_1, slot4_1, slot5_1, slot7_1
		slot0_1:DisposeUpdateTimer()

		slot2_1 = slot0_1.map.theme
		slot3_1 = slot2_1:GetLinePosition(slot0_1.row, slot0_1.column)
		slot4_1 = math.min(slot2_1.cellSize.x + slot2_1.cellSpace.x, slot2_1.cellSize.y + slot2_1.cellSpace.y)
		slot5_1 = slot1_1.fleet
		slot7_1 = _.map(slot0_1.map:GetNormalFleets(), function (slot0)
			return Vector3.Distance(slot2_1:GetLinePosition(slot0.row, slot0.column), slot3_1)
		end)
		slot0_1.updateTimer = Timer.New(function ()
			slot7_1[slot5_1.index] = Vector3.Distance(slot1_1.transform.anchoredPosition3D, slot3_1)

			slot0_1:UpdateAlpha(math.max(1 - _.min(slot7_1) / slot4_1, 0))
		end, 0.033, -1)

		slot0_1.updateTimer:Start()
		slot0_1.updateTimer.func()
	end
end

slot0_0.DisposeUpdateTimer = function(slot0)
	if slot0.updateTimer then
		slot0.updateTimer:Stop()

		slot0.updateTimer = nil
	end
end

return slot0_0
