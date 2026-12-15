local slot0_0
slot0_0 = class("WorldMapCell", import("...BaseEntity"))
slot0_0.Fields = {
	inLight = "number",
	row = "number",
	fogLight = "boolean",
	terrain = "number",
	dir = "number",
	column = "number",
	walkable = "boolean",
	terrainDir = "number",
	discovered = "boolean",
	attachments = "table",
	fogSairen = "boolean",
	fog = "boolean",
	terrainStrong = "number",
	infov = "number"
}
slot0_0.EventAddAttachment = "WorldMapCell.EventAddAttachment"
slot0_0.EventRemoveAttachment = "WorldMapCell.EventRemoveAttachment"
slot0_0.EventUpdateInFov = "WorldMapCell.EventUpdateInFov"
slot0_0.EventUpdateDiscovered = "WorldMapCell.EventUpdateDiscovered"
slot0_0.EventUpdateFog = "WorldMapCell.EventUpdateFog"
slot0_0.EventUpdateFogImage = "WorldMapCell.EventUpdateFogImage"
slot0_0.EventUpdateTerrain = "WorldMapCell.EventUpdateTerrain"

slot0_0.GetName = function(slot0, slot1)
	return "cell_" .. slot0 .. "_" .. slot1
end

slot0_0.TerrainNone = 0
slot0_0.TerrainStream = 1
slot0_0.TerrainIce = 2
slot0_0.TerrainWind = 3
slot0_0.TerrainFog = 4
slot0_0.TerrainFire = 5
slot0_0.TerrainPoison = 6

slot0_0.Build = function(slot0)
	slot0.attachments = {}
	slot0.dir = 0
	slot0.infov = 0
	slot0.inLight = 0
	slot0.fog = false
	slot0.fogLight = false
	slot0.fogSairen = false
end

slot0_0.Setup = function(slot0, slot1)
	slot0.row = slot1[1]
	slot0.column = slot1[2]
	slot0.walkable = slot1[3]
end

slot0_0.Dispose = function(slot0)
	WPool:ReturnArray(slot0.attachments)
	slot0:Clear()
end

slot0_0.AddAttachment = function(slot0, slot1_1)
	local slot2, slot3
	assert(not _.any(slot0.attachments, function (slot0)
		return slot0.row == slot1_1.row and slot0.column == slot1_1.column and slot0.type == slot1_1.type and slot0.id == slot1_1.id
	end))
	assert(slot1_1.row == slot0.row and slot1_1.column == slot0.column)
	assert(WorldMapAttachment.SortOrder[slot1_1.type], slot1_1.type .. " : sort order not set.")

	slot2 = WorldMapAttachment.SortOrder[slot1_1.type]
	slot3 = #slot0.attachments + 1

	for slot7, slot8 in ipairs(slot0.attachments) do
		if WorldMapAttachment.SortOrder[slot8.type] < slot2 then
			slot3 = slot7

			break
		end
	end

	table.insert(slot0.attachments, slot3, slot1_1)
	slot0:DispatchEvent(slot0_0.EventAddAttachment, slot1_1)

	if not slot0.discovered and slot1_1:ShouldMarkAsLurk() then
		slot1_1:UpdateLurk(true)
	end
end

slot0_0.RemoveAttachment = function(slot0, slot1)
	local slot2
	if slot1 == nil or type(slot1) == "number" then
		slot1 = slot1 or #slot0.attachments

		assert(slot1 >= 1 and slot1 <= #slot0.attachments)

		slot2 = slot0.attachments[slot1]

		table.remove(slot0.attachments, slot1)
		slot0:DispatchEvent(slot0_0.EventRemoveAttachment, slot2)
		WPool:Return(slot2)
	elseif slot1.class == WorldMapAttachment then
		for slot5 = #slot0.attachments, 1, -1 do
			if slot0.attachments[slot5] == slot1 then
				slot0:RemoveAttachment(slot5)

				break
			end
		end
	end
end

slot0_0.ContainsAttachment = function(slot0, slot1_1)
	return _.any(slot0.attachments, function (slot0)
		return slot0 == slot1_1
	end)
end

slot0_0.GetInFOV = function(slot0)
	if slot0.fog then
		return slot0.fogLight
	else
		slot1 = slot0.infov > 0 or slot0.inLight > 0

		return slot1
	end
end

slot0_0.UpdateInFov = function(slot0_1, slot1_1)
	AfterCheck({
		{
			function ()
				return slot0_1:GetInFOV()
			end,
			function ()
				slot0_1:DispatchEvent(slot0_0.EventUpdateInFov)
			end
		}
	}, function ()
		slot0_1.infov = slot1_1
	end)
end

slot0_0.ChangeInLight = function(slot0_1, slot1_1)
	AfterCheck({
		{
			function ()
				return slot0_1:GetInFOV()
			end,
			function ()
				slot0_1:DispatchEvent(slot0_0.EventUpdateInFov)
			end
		}
	}, function ()
		slot0_1.inLight = slot0_1.inLight + (slot1_1 and 1 or -1)
	end)
end

slot0_0.InFog = function(slot0)
	if slot0.fog then
		return not slot0.fogLight
	else
		return slot0:GetTerrain() == slot0_0.TerrainFog
	end
end

slot0_0.LookSairenFog = function(slot0)
	return slot0.fogSairen or slot0:IsTerrainSairenFog()
end

slot0_0.UpdateFog = function(slot0_1, slot1_1, slot2_1, slot3_1)
	AfterCheck({
		{
			function ()
				return slot0_1:GetInFOV()
			end,
			function ()
				slot0_1:DispatchEvent(slot0_0.EventUpdateInFov)
			end
		},
		{
			function ()
				return slot0_1:InFog()
			end,
			function ()
				slot0_1:DispatchEvent(slot0_0.EventUpdateFog)
			end
		},
		{
			function ()
				return slot0_1:LookSairenFog()
			end,
			function ()
				slot0_1:DispatchEvent(slot0_0.EventUpdateFogImage)
			end
		}
	}, function ()
		slot0_1.fog = defaultValue(slot1_1, slot0_1.fog)
		slot0_1.fogLight = defaultValue(slot2_1, slot0_1.fogLight)
		slot0_1.fogSairen = defaultValue(slot3_1, slot0_1.fogSairen)
	end)
end

slot0_0.UpdateDiscovered = function(slot0, slot1)
	if slot0.discovered ~= slot1 then
		slot0.discovered = slot1

		slot0:DispatchEvent(slot0_0.EventUpdateDiscovered)
	end
end

slot0_0.GetTerrain = function(slot0)
	return slot0.terrain or slot0_0.TerrainNone
end

slot0_0.UpdateTerrain = function(slot0_1, slot1_1, slot2_1, slot3_1)
	AfterCheck({
		{
			function ()
				return slot0_1:InFog()
			end,
			function ()
				slot0_1:DispatchEvent(slot0_0.EventUpdateFog)
			end
		},
		{
			function ()
				return slot0_1:LookSairenFog()
			end,
			function ()
				slot0_1:DispatchEvent(slot0_0.EventUpdateFogImage)
			end
		}
	}, function ()
		local slot1
		slot0_1.terrain = slot1_1

		if slot0_1.terrain == slot0_0.TerrainStream then
			assert(slot2_1)

			slot0_1.terrainDir = slot2_1
		elseif slot0_1.terrain == slot0_0.TerrainWind then
			slot1 = slot2_1

			assert(slot1 and slot3_1)

			slot0_1.terrainDir = slot2_1
			slot0_1.terrainStrong = slot3_1
		elseif slot0_1.terrain == slot0_0.TerrainFog then
			slot0_1.terrainStrong = slot3_1
		elseif slot0_1.terrain == slot0_0.TerrainPoison then
			slot0_1.terrainStrong = slot3_1
		end

		slot0_1:DispatchEvent(slot0_0.EventUpdateTerrain)
	end)
end

slot0_0.GetAliveAttachments = function(slot0)
	return _.filter(slot0.attachments, function (slot0)
		return slot0:IsAlive()
	end)
end

slot0_0.GetAliveAttachment = function(slot0)
	return _.detect(slot0.attachments, function (slot0)
		return slot0:IsAlive()
	end)
end

slot0_0.GetDisplayAttachment = function(slot0)
	return _.detect(slot0.attachments, function (slot0)
		return slot0:IsAlive() and slot0:IsVisible()
	end)
end

slot0_0.GetInterativeAttachment = function(slot0)
	return _.detect(slot0.attachments, function (slot0)
		return WorldMapAttachment.IsInteractiveType(slot0.type) and slot0:IsAlive() and slot0:IsVisible()
	end)
end

slot0_0.GetEventAttachment = function(slot0)
	return _.detect(slot0.attachments, function (slot0)
		return slot0:IsAlive() and slot0.type == WorldMapAttachment.TypeEvent
	end)
end

slot0_0.GetCompassAttachment = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = {}

	for slot5, slot6 in ipairs(slot0_1.attachments) do
		table.insert(slot1, slot5)
	end

	slot3 = _.sort(slot1, function (slot0, slot1)
		return (slot0_1.attachments[slot0].config.compass_index or 0) > (slot0_1.attachments[slot1].config.compass_index or 0)
	end)
	slot2 = _.detect(slot3, function (slot0)
		local slot1
		slot1 = slot0_1.attachments[slot0]

		if slot1:ShouldMarkAsLurk() then
			return slot1:IsAlive() and slot1:IsVisible() and slot0_1.discovered
		elseif slot1.type == WorldMapAttachment.TypeEvent then
			return slot1:IsAlive() and slot1.config.visuality == 0
		elseif slot1.type ~= WorldMapAttachment.TypeFleet and slot1.type ~= WorldMapAttachment.TypePort then
			return slot1:IsAlive()
		end
	end)

	return slot2 and slot0_1.attachments[slot2]
end

slot0_0.FindAliveAttachment = function(slot0, slot1_1)
	assert(slot1_1 ~= nil)

	return _.detect(slot0.attachments, function (slot0)
		return slot0:IsAlive() and slot0.type == slot1_1
	end)
end

slot0_0.IsTerrainSairenFog = function(slot0)
	return slot0.terrain == slot0_0.TerrainFog and slot0.terrainStrong == 0
end

slot0_0.CanLeave = function(slot0)
	return slot0.walkable and slot0:GetTerrainObstacleConfig("leave") and underscore.all(slot0.attachments, function (slot0)
		return not slot0:IsAlive() or slot0:CanLeave()
	end)
end

slot0_0.CanArrive = function(slot0)
	return slot0.walkable and slot0:GetTerrainObstacleConfig("arrive") and underscore.all(slot0.attachments, function (slot0)
		return not slot0:IsAlive() or slot0:CanArrive()
	end)
end

slot0_0.CanPass = function(slot0)
	return slot0.walkable and slot0:GetTerrainObstacleConfig("pass") and underscore.all(slot0.attachments, function (slot0)
		return not slot0:IsAlive() or slot0:CanPass()
	end)
end

slot0_0.IsSign = function(slot0)
	return _.any(slot0.attachments, function (slot0)
		return slot0:IsAlive() and slot0:IsSign()
	end)
end

slot0_0.ExistEnemy = function(slot0)
	return tobool(slot0:GetStageEnemy())
end

slot0_0.GetStageEnemy = function(slot0)
	return _.detect(slot0.attachments, function (slot0)
		return slot0:IsAlive() and WorldMapAttachment.IsEnemyType(slot0.type)
	end)
end

slot0_0.GetDisplayQuad = function(slot0)
	local slot2, slot3
	slot1 = nil
	slot2 = slot0:GetDisplayAttachment()

	if not slot0:InFog() and slot2 then
		if slot2.type == WorldMapAttachment.TypeEvent then
			slot3 = slot2.config.object_icon

			if slot3 and #slot3 > 0 then
				slot1 = slot3
			end
		elseif WorldMapAttachment.IsEnemyType(slot2.type) then
			slot1 = {
				"cell_red"
			}
		elseif slot2.type == WorldMapAttachment.TypePort or slot2.type == WorldMapAttachment.TypeBox then
			slot1 = {
				"cell_yellow"
			}
		end
	end

	return slot1
end

slot0_0.GetEmotion = function(slot0)
	return slot0.terrain == slot0_0.TerrainPoison and WorldConst.PoisonEffect or nil
end

slot0_0.GetScannerAttachment = function(slot0)
	local slot9
	slot2, slot3 = nil

	for slot7, slot8 in ipairs(slot0:GetAliveAttachments()) do
		slot9 = slot8:IsScannerAttachment()

		if slot9 and (not slot2 or slot3 < slot9) then
			slot2 = slot8
			slot3 = slot9
		end
	end

	return slot2
end

slot0_0.TerrainObstacleConfig = {
	SairenFog = 4,
	[slot0_0.TerrainNone] = 7,
	[slot0_0.TerrainStream] = 6,
	[slot0_0.TerrainIce] = 6,
	[slot0_0.TerrainWind] = 2,
	[slot0_0.TerrainFog] = 6,
	[slot0_0.TerrainFire] = 7,
	[slot0_0.TerrainPoison] = 7
}

slot0_0.GetTerrainObstacleConfig = function(slot0, slot1)
	return bit.band(slot0_0.TerrainObstacleConfig[slot0:IsTerrainSairenFog() and "SairenFog" or slot0:GetTerrain()], WorldConst.GetObstacleKey(slot1)) > 0
end

slot0_0.IsMovingTerrain = function(slot0)
	return slot0 == slot0_0.TerrainStream or slot0 == slot0_0.TerrainIce or slot0 == slot0_0.TerrainWind
end

return slot0_0
