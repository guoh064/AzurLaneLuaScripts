local slot0_0
slot0_0 = class("WSMap", import("...BaseEntity"))
slot0_0.Fields = {
	map = "table",
	rtTargetArrow = "userdata",
	transform = "userdata",
	wsMapArtifactsFA = "table",
	wsMapFleets = "table",
	wsMapCells = "table",
	wsMapAttachments = "table",
	wsTerrainEffects = "table",
	rtTop = "userdata",
	rtQuads = "userdata",
	wsCarryItems = "table",
	rtEffectA = "userdata",
	wsMapQuads = "table",
	wsMapPath = "table",
	wsMapResource = "table",
	twTimerId = "number",
	wsMapArtifacts = "table",
	twTimer = "userdata",
	world = "table",
	rtItems = "userdata",
	wsPool = "table",
	rtEffectB = "userdata",
	rtCells = "userdata",
	displayRangeLines = "table",
	wsTimer = "table",
	panelRequest = "table",
	transportDisplay = "number",
	wsMapItems = "table",
	rangeVisible = "boolean",
	wsMapTransports = "table",
	displayRangeTimer = "table",
	rtEffectC = "userdata"
}
slot0_0.Listeners = {
	onRemoveCarry = "OnRemoveCarry",
	onUpdateTerrain = "OnUpdateTerrain",
	onUpdateAttachment = "OnUpdateAttachment",
	onUpdateFleetFOV = "OnUpdateFleetFOV",
	onAddAttachment = "OnAddAttachment",
	onRemoveAttachment = "OnRemoveAttachment",
	onAddCarry = "OnAddCarry"
}
slot0_0.EventUpdateEventTips = "WSMap.EventUpdateEventTips"

slot0_0.Setup = function(slot0, slot1)
	slot0.map = slot1
	slot0.wsMapQuads = {}
	slot0.wsMapItems = {}
	slot0.wsMapCells = {}
	slot0.wsMapFleets = {}
	slot0.wsMapArtifacts = {}
	slot0.wsMapArtifactsFA = {}
	slot0.wsMapTransports = {}
	slot0.wsMapAttachments = {}
	slot0.wsTerrainEffects = {}
	slot0.wsCarryItems = {}
	slot0.wsMapPath = WSMapPath.New()

	slot0.wsMapPath:Setup(slot0.map.theme)

	slot0.wsMapResource = WSMapResource.New()

	slot0.wsMapResource:Setup(slot0.map)

	slot0.transportDisplay = WorldConst.TransportDisplayNormal

	pg.DelegateInfo.New(slot0)
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0.wsMapPath:Dispose()
	slot0:ClearTargetArrow()
	slot0:Unload()
	slot0:Clear()
end

slot0_0.Load = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot0_1:InitPlane(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot0_1.wsMapResource:Load(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot0_1:InitClutter()
		slot0_1:InitMap()
		slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0_0.Unload = function(slot0)
	slot0:DisposeMap()
	slot0.wsMapResource:Unload()

	if slot0.transform then
		slot0.transform = nil
	end

	if slot0.panelRequest then
		slot0:GetLoader():CancelRequest(slot0.panelRequest)

		slot0.panelRequest = nil
	end
end

slot0_0.InitPlane = function(slot0_1, slot1_1)
	local slot2
	assert(not slot0_1.panelRequest)

	slot2 = slot0_1:GetLoader()
	slot0_1.panelRequest = slot2:GetPrefab("world/object/world_plane", "world_plane", true, function (slot0)
		local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot21, slot5_2
		slot0_1.transform = slot0.transform

		setActive(slot0_1.transform, false)

		slot0_1.rtQuads = slot0_1.transform:Find("quads")
		slot0_1.rtItems = slot0_1.transform:Find("items")
		slot0_1.rtCells = slot0_1.transform:Find("cells")
		slot0_1.rtTop = slot0_1.transform:Find("top")
		slot0_1.rtEffectA = slot0_1.transform:Find("effect-a-1-999")
		slot0_1.rtEffectB = slot0_1.transform:Find("effect-b-1001-1999")
		slot2 = slot0_1.transform
		slot3 = slot2
		slot0_1.rtEffectC = slot2.Find(slot3, "effect-c-2001-2999")
		slot1 = slot0_1.map

		assert(slot1 and slot1.active, "map not exist or map not active.")

		slot2 = slot1.theme
		slot3 = slot0_1.transform
		slot3.name = "plane"
		slot3.anchoredPosition3D = Vector3(slot2.offsetx, slot2.offsety, slot2.offsetz) + WorldConst.DefaultMapOffset
		slot4 = slot3:Find("display")
		slot5_2 = slot4:Find("mask/sea")

		setImageAlpha(slot5_2, 0)
		LoadSpriteAsync("chapter/pic/" .. slot2.assetSea, slot2.assetSea, function (slot0)
			if slot5_2 then
				setImageSprite(slot5_2, slot0, false)
				setImageAlpha(slot5_2, 1)
			end
		end)

		slot6 = Vector2(10000, 10000)
		slot7 = Vector2.zero
		slot8 = Vector2(WorldConst.MaxColumn, WorldConst.MaxRow)
		slot9 = Vector2(-WorldConst.MaxColumn, -WorldConst.MaxRow)

		for slot13 = 0, WorldConst.MaxRow - 1 do
			for slot17 = 0, WorldConst.MaxColumn - 1 do
				if slot1:GetCell(slot13, slot17) then
					slot6.x = math.min(slot6.x, slot17)
					slot6.y = math.min(slot6.y, WorldConst.MaxRow * 0.5 - slot13 - 1)
					slot8.x = math.min(slot8.x, slot17)
					slot8.y = math.min(slot8.y, slot13)
					slot9.x = math.max(slot9.x, slot17)
					slot9.y = math.max(slot9.y, slot13)
				end
			end
		end

		slot10 = slot2.cellSize + slot2.cellSpace
		slot6.x = slot6.x * slot10.x
		slot6.y = slot6.y * slot10.y
		slot7.x = (slot9.x - slot8.x + 1) * slot10.x
		slot7.y = (slot9.y - slot8.y + 1) * slot10.y
		slot4.anchoredPosition = slot6 + slot7 * 0.5
		slot4.sizeDelta = slot7
		slot11 = Vector2(math.floor(slot4.sizeDelta.x / slot10.x), math.floor(slot4.sizeDelta.y / slot10.y))
		slot12 = slot4:Find("linev")
		slot13 = slot12:GetChild(0)
		slot14 = slot12:GetComponent(typeof(GridLayoutGroup))
		slot14.cellSize = Vector2(WorldConst.LineCross, slot4.sizeDelta.y)
		slot14.spacing = Vector2(slot10.x - WorldConst.LineCross, 0)
		slot14.padding.left = math.floor(slot14.spacing.x)
		slot18 = 0

		for slot18 = slot12.childCount - 1, math.max(slot11.x - 1, slot18), -1 do
			if slot18 > 0 then
				Destroy(slot12:GetChild(slot18))
			end
		end

		for slot18 = slot12.childCount, slot11.x - 2 do
			Instantiate(slot13).transform:SetParent(slot12, false)
		end

		slot15 = slot4:Find("lineh")
		slot16 = slot15:GetChild(0)
		slot17 = slot15:GetComponent(typeof(GridLayoutGroup))
		slot17.cellSize = Vector2(slot4.sizeDelta.x, WorldConst.LineCross)
		slot17.spacing = Vector2(0, slot10.y - WorldConst.LineCross)
		slot17.padding.top = math.floor(slot17.spacing.y)
		slot21 = 0

		for slot21 = slot15.childCount - 1, math.max(slot11.y - 1, slot21), -1 do
			if slot21 > 0 then
				Destroy(slot15:GetChild(slot21))
			end
		end

		for slot21 = slot15.childCount, slot11.y - 2 do
			Instantiate(slot16).transform:SetParent(slot15, false)
		end

		slot1_1()
	end)
end

slot0_0.InitClutter = function(slot0)
	slot0.twTimer = LeanTween.value(slot0.transform.gameObject, 1, 0, WorldConst.QuadBlinkDuration):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()

	slot0.wsTimer:AddInMapTween(slot0.twTimer.uniqueId)
	slot0:NewTargetArrow()
end

slot0_0.InitMap = function(slot0)
	local slot1, slot3, slot9, slot10, slot11, slot12, slot15
	slot1 = slot0.map
	slot2 = slot1.theme
	slot3 = _.values(slot1.cells)

	table.sort(slot3, function (slot0, slot1)
		return slot0.row < slot1.row or slot0.row == slot1.row and slot0.column < slot1.column
	end)

	for slot7, slot8 in ipairs(slot3) do
		slot0.wsMapQuads[WSMapQuad.GetName(slot8.row, slot8.column)] = slot0:NewQuad(slot8)
		slot0.wsMapCells[WSMapCell.GetName(slot8.row, slot8.column)] = slot0:NewCell(slot8)
	end

	for slot7, slot8 in ipairs(slot1.config.float_items) do
		slot9 = slot8[1]
		slot10 = slot8[2]
		slot11 = slot1:GetCell(slot9, slot10)

		if slot11 then
			if not slot0:GetItem(slot9, slot10) then
				slot12 = slot0:NewItem(slot11)
				slot0.wsMapItems[WSMapItem.GetName(slot11.row, slot11.column)] = slot12
			end

			table.insert(slot0.wsMapArtifacts, slot0:NewArtifact(slot12, slot8))
		end
	end

	for slot7, slot8 in ipairs(slot3) do
		for slot12, slot13 in ipairs(slot8.attachments) do
			slot14 = slot0:GetCell(slot13.row, slot13.column)

			if slot13.type == WorldMapAttachment.TypeArtifact then
				if not slot0:GetItem(slot8.row, slot8.column) then
					slot15 = slot0:NewItem(slot8)
					slot0.wsMapItems[WSMapItem.GetName(slot8.row, slot8.column)] = slot15
				end

				table.insert(slot0.wsMapArtifactsFA, slot0:NewArtifact(slot15, slot13:GetArtifaceInfo(), slot13))
			else
				table.insert(slot0.wsMapAttachments, slot0:NewAttachment(slot14, slot13))
			end
		end
	end

	for slot7, slot8 in ipairs(slot1:GetNormalFleets()) do
		table.insert(slot0.wsMapFleets, slot0:NewFleet(slot8))

		for slot13, slot14 in ipairs(slot8:GetCarries()) do
			table.insert(slot0.wsCarryItems, slot0:NewCarryItem(slot8, slot14))
		end
	end

	slot0:FlushFleets()
	slot1:AddListener(WorldMap.EventUpdateFleetFOV, slot0.onUpdateFleetFOV)
end

slot0_0.DisposeMap = function(slot0_1)
	local slot1, slot4
	slot1 = slot0_1.map
	slot4 = slot0_1.onUpdateFleetFOV

	slot1:RemoveListener(WorldMap.EventUpdateFleetFOV, slot4)
	_.each(slot0_1.wsCarryItems, function (slot0)
		slot0_1:DisposeCarryItem(slot0)
	end)

	slot0_1.wsCarryItems = {}

	_.each(slot0_1.wsMapFleets, function (slot0)
		slot0_1:DisposeFleet(slot0)
	end)

	slot0_1.wsMapFleets = {}

	_.each(slot0_1.wsMapAttachments, function (slot0)
		slot0_1:DisposeAttachment(slot0)
	end)

	slot0_1.wsMapAttachments = {}

	_.each(slot0_1.wsMapArtifacts, function (slot0)
		slot0_1:DisposeArtifact(slot0)
	end)

	slot0_1.wsMapArtifacts = {}

	for slot4, slot5 in pairs(slot0_1.wsMapTransports) do
		slot0_1:DisposeTransport(slot5)
	end

	slot0_1.wsMapTransports = {}

	_.each(slot0_1.wsMapArtifactsFA, function (slot0)
		slot0_1:DisposeArtifact(slot0)
	end)

	slot0_1.wsMapArtifactsFA = {}

	for slot4, slot5 in pairs(slot0_1.wsMapCells) do
		slot0_1:DisposeCell(slot5)
	end

	slot0_1.wsMapCells = {}

	for slot4, slot5 in pairs(slot0_1.wsMapItems) do
		slot0_1:DisposeItem(slot5)
	end

	slot0_1.wsMapItems = {}

	for slot4, slot5 in pairs(slot0_1.wsMapQuads) do
		slot0_1:DisposeQuad(slot5)
	end

	slot0_1.wsMapQuads = {}

	for slot4, slot5 in ipairs(slot0_1.wsTerrainEffects) do
		slot0_1:DisposeTerrainEffect(slot5)
	end

	slot0_1.wsTerrainEffects = {}
end

slot0_0.OnAddAttachment = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0:GetCell(slot2.row, slot2.column)

	assert(slot4, "cell not exist: " .. slot2.row .. ", " .. slot2.column)

	if slot3.type == WorldMapAttachment.TypeArtifact then
		if not slot0:GetItem(slot2.row, slot2.column) then
			slot5 = slot0:NewItem(slot2)
			slot0.wsMapItems[WSMapItem.GetName(slot2.row, slot2.column)] = slot5
		end

		table.insert(slot0.wsMapArtifactsFA, slot0:NewArtifact(slot5, slot3:GetArtifaceInfo(), slot3))
	else
		table.insert(slot0.wsMapAttachments, slot0:NewAttachment(slot4, slot3))
		slot0:OnUpdateAttachment(nil, slot3)
	end
end

slot0_0.OnRemoveAttachment = function(slot0, slot1, slot2, slot3)
	local slot8
	if slot3.type == WorldMapAttachment.TypeArtifact then
		for slot7 = #slot0.wsMapArtifactsFA, 1, -1 do
			slot8 = slot0.wsMapArtifactsFA[slot7]

			if slot8.attachment == slot3 then
				slot0:DisposeArtifact(slot8)
				table.remove(slot0.wsMapArtifactsFA, slot7)

				break
			end
		end
	else
		for slot7 = #slot0.wsMapAttachments, 1, -1 do
			slot8 = slot0.wsMapAttachments[slot7]

			if slot8.attachment == slot3 then
				slot0:DisposeAttachment(slot8)
				table.remove(slot0.wsMapAttachments, slot7)
				slot0:OnUpdateAttachment(nil, slot3)

				break
			end
		end
	end
end

slot0_0.OnUpdateAttachment = function(slot0, slot1_1, slot2)
	_.each(slot0:FindAttachments(slot2.row, slot2.column), function (slot0)
		slot0:Update(slot1_1)
	end)

	if slot0:FindFleet(slot2.row, slot2.column) then
		slot0:FlushFleets()
	end

	slot0:DispatchEvent(slot0_0.EventUpdateEventTips)
end

slot0_0.OnUpdateTerrain = function(slot0, slot1, slot2)
	local slot5
	slot3, slot4 = slot0:GetTerrainEffect(slot2.row, slot2.column)

	if slot3 then
		slot0:DisposeTerrainEffect(slot3)
		table.remove(slot0.wsTerrainEffects, slot4)
	end

	slot5 = slot2:GetTerrain()

	if slot5 == WorldMapCell.TerrainStream or slot5 == WorldMapCell.TerrainWind or slot5 == WorldMapCell.TerrainIce or slot5 == WorldMapCell.TerrainPoison then
		table.insert(slot0.wsTerrainEffects, slot0:NewTerrainEffect(slot2))
	end
end

slot0_0.OnAddCarry = function(slot0, slot1, slot2, slot3)
	table.insert(slot0.wsCarryItems, slot0:NewCarryItem(slot2, slot3))
end

slot0_0.OnRemoveCarry = function(slot0, slot1, slot2, slot3)
	local slot8
	for slot7 = #slot0.wsCarryItems, 1, -1 do
		slot8 = slot0.wsCarryItems[slot7]

		if slot8.carryItem == slot3 then
			slot0:DisposeCarryItem(slot8)
			table.remove(slot0.wsCarryItems, slot7)

			break
		end
	end
end

slot0_0.OnUpdateFleetFOV = function(slot0)
	slot0:FlushFleets()
end

slot0_0.NewQuad = function(slot0, slot1)
	slot2 = WPool:Get(WSMapQuad)
	slot2.transform = slot0.wsPool:Get(WSMapQuad.GetResName()).transform

	slot2.transform:SetParent(slot0.rtQuads, false)

	slot2.twTimer = slot0.twTimer

	slot2:Setup(slot1, slot0.map.theme)

	return slot2
end

slot0_0.DisposeQuad = function(slot0, slot1)
	slot0.wsPool:Return(WSMapQuad.GetResName(), slot1.transform.gameObject)
	WPool:Return(slot1)
end

slot0_0.NewItem = function(slot0, slot1)
	slot2 = WPool:Get(WSMapItem)
	slot2.transform = slot0.wsPool:Get(WSMapItem.GetResName()).transform

	slot2.transform:SetParent(slot0.rtItems, false)
	slot2:Setup(slot1, slot0.map.theme)

	return slot2
end

slot0_0.DisposeItem = function(slot0, slot1)
	slot0.wsPool:Return(WSMapItem.GetResName(), slot1.transform.gameObject)
	WPool:Return(slot1)
end

slot0_0.NewCell = function(slot0, slot1)
	slot2 = WPool:Get(WSMapCell)
	slot2.transform = slot0.wsPool:Get(WSMapCell.GetResName()).transform

	slot2.transform:SetParent(slot0.rtCells, false)

	slot2.wsMapResource = slot0.wsMapResource
	slot2.wsTimer = slot0.wsTimer

	slot2:Setup(slot0.map, slot1)
	slot2.rtFog:SetParent(slot0.rtCells:Find("fogs"), true)
	slot1:AddListener(WorldMapCell.EventAddAttachment, slot0.onAddAttachment)
	slot1:AddListener(WorldMapCell.EventRemoveAttachment, slot0.onRemoveAttachment)
	slot1:AddListener(WorldMapCell.EventUpdateTerrain, slot0.onUpdateTerrain)
	slot0:OnUpdateTerrain(nil, slot1)

	return slot2
end

slot0_0.DisposeCell = function(slot0, slot1)
	slot2 = slot1.cell

	slot1.rtFog:SetParent(slot1.transform, true)
	slot2:RemoveListener(WorldMapCell.EventAddAttachment, slot0.onAddAttachment)
	slot2:RemoveListener(WorldMapCell.EventRemoveAttachment, slot0.onRemoveAttachment)
	slot2:RemoveListener(WorldMapCell.EventUpdateTerrain, slot0.onUpdateTerrain)
	slot0.wsPool:Return(WSMapCell.GetResName(), slot1.transform.gameObject)
	WPool:Return(slot1)
end

slot0_0.NewTransport = function(slot0, slot1, slot2, slot3)
	slot4 = WPool:Get(WSMapTransport)
	slot4.transform = slot0.wsPool:Get(WSMapTransport.GetResName()).transform

	slot4.transform:SetParent(slot0.rtQuads, false)

	slot4.wsMapPath = slot0.wsMapPath

	slot4:Setup(slot1, slot2, slot3, slot0.map)

	return slot4
end

slot0_0.DisposeTransport = function(slot0, slot1)
	slot0.wsPool:Return(WSMapTransport.GetResName(), slot1.transform.gameObject)
	WPool:Return(slot1)
end

slot0_0.NewAttachment = function(slot0, slot1, slot2)
	slot3 = WPool:Get(WSMapAttachment)
	slot3.transform = slot0.wsPool:Get(WSMapAttachment.GetResName(slot2)).transform

	slot3.transform:SetParent(slot1.rtAttachments, false)

	slot3.twTimer = slot0.twTimer

	slot3:Setup(slot0.map, slot1.cell, slot2)
	slot2:AddListener(WorldMapAttachment.EventUpdateFlag, slot0.onUpdateAttachment)
	slot2:AddListener(WorldMapAttachment.EventUpdateData, slot0.onUpdateAttachment)
	slot2:AddListener(WorldMapAttachment.EventUpdateLurk, slot0.onUpdateAttachment)

	return slot3
end

slot0_0.DisposeAttachment = function(slot0, slot1)
	slot2 = slot1.attachment

	slot2:RemoveListener(WorldMapAttachment.EventUpdateFlag, slot0.onUpdateAttachment)
	slot2:RemoveListener(WorldMapAttachment.EventUpdateData, slot0.onUpdateAttachment)
	slot2:RemoveListener(WorldMapAttachment.EventUpdateLurk, slot0.onUpdateAttachment)
	slot0.wsPool:Return(WSMapAttachment.GetResName(slot2), slot1.transform.gameObject)
	WPool:Return(slot1)
end

slot0_0.NewArtifact = function(slot0, slot1, slot2, slot3)
	slot4 = WPool:Get(WSMapArtifact)

	slot4.transform:SetParent(slot1.rtArtifacts, false)
	slot4:Setup(slot2, slot0.map.theme, slot3)

	return slot4
end

slot0_0.DisposeArtifact = function(slot0, slot1)
	WPool:Return(slot1)
end

slot0_0.GetTerrainEffectParent = function(slot0, slot1)
	if slot1 == WorldMapCell.TerrainStream then
		return slot0.rtEffectB
	elseif slot1 == WorldMapCell.TerrainWind then
		return slot0.rtEffectC
	elseif slot1 == WorldMapCell.TerrainIce then
		return slot0.rtEffectA
	elseif slot1 == WorldMapCell.TerrainPoison then
		return slot0.rtEffectA
	else
		assert(false, "terrain type error: " .. slot1)
	end
end

slot0_0.NewTerrainEffect = function(slot0, slot1)
	slot2 = WPool:Get(WSMapCellEffect)
	slot2.transform = createNewGameObject("mapCellEffect")

	slot2.transform:SetParent(slot0:GetTerrainEffectParent(slot1:GetTerrain()), false)
	slot2:Setup(slot1, slot0.map.theme)

	return slot2
end

slot0_0.DisposeTerrainEffect = function(slot0, slot1)
	WPool:Return(slot1)
	Destroy(slot1.transform)
end

slot0_0.GetTerrainEffect = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot0.wsTerrainEffects) do
		if slot7.cell.row == slot1 and slot7.cell.column == slot2 then
			return slot7, slot6
		end
	end
end

slot0_0.NewFleet = function(slot0, slot1)
	slot2 = WPool:Get(WSMapFleet)
	slot2.transform = slot0.wsPool:Get(WSMapFleet.GetResName()).transform

	slot2.transform:SetParent(slot0.rtCells, false)
	slot2:Setup(slot1, slot0.map.theme)
	slot2.rtRetreat:SetParent(slot0.rtTop, false)
	slot1:AddListener(WorldMapFleet.EventAddCarry, slot0.onAddCarry)
	slot1:AddListener(WorldMapFleet.EventRemoveCarry, slot0.onRemoveCarry)

	return slot2
end

slot0_0.DisposeFleet = function(slot0, slot1)
	slot1.fleet:RemoveListener(WorldMapFleet.EventAddCarry, slot0.onAddCarry)
	slot1.fleet:RemoveListener(WorldMapFleet.EventRemoveCarry, slot0.onRemoveCarry)
	slot1.rtRetreat:SetParent(slot1.transform, false)
	slot0.wsPool:Return(WSMapFleet.GetResName(), slot1.transform.gameObject)
	WPool:Return(slot1)
end

slot0_0.NewCarryItem = function(slot0, slot1, slot2)
	slot3 = WPool:Get(WSCarryItem)
	slot3.transform = slot0.wsPool:Get(WSCarryItem.GetResName()).transform

	slot3.transform:SetParent(slot0.rtCells, false)
	slot3:Setup(slot1, slot2, slot0.map.theme)

	return slot3
end

slot0_0.DisposeCarryItem = function(slot0, slot1)
	slot0.wsPool:Return(WSCarryItem.GetResName(), slot1.transform.gameObject)
	WPool:Return(slot1)
end

slot0_0.GetCarryItem = function(slot0, slot1_1)
	return _.detect(slot0.wsCarryItems, function (slot0)
		return slot0.carryItem == slot1_1
	end)
end

slot0_0.FindCarryItems = function(slot0, slot1_1)
	return _.filter(slot0.wsCarryItems, function (slot0)
		return slot0.fleet == slot1_1
	end)
end

slot0_0.GetFleet = function(slot0, slot1_1)
	slot1_1 = slot1_1 or slot0.map:GetFleet()

	return _.detect(slot0.wsMapFleets, function (slot0)
		return slot0.fleet == slot1_1
	end)
end

slot0_0.FindFleet = function(slot0, slot1_1, slot2_1)
	return _.detect(slot0.wsMapFleets, function (slot0)
		return slot0.fleet.row == slot1_1 and slot0.fleet.column == slot2_1
	end)
end

slot0_0.GetCell = function(slot0, slot1, slot2)
	return slot0.wsMapCells[WSMapCell.GetName(slot1, slot2)]
end

slot0_0.GetAttachment = function(slot0, slot1_1, slot2_1, slot3_1)
	return _.detect(slot0.wsMapAttachments, function (slot0)
		return slot0.attachment.row == slot1_1 and slot0.attachment.column == slot2_1 and slot0.attachment.type == slot3_1
	end)
end

slot0_0.FindAttachments = function(slot0, slot1_1, slot2_1)
	return _.filter(slot0.wsMapAttachments, function (slot0)
		return slot0.attachment.row == slot1_1 and slot0.attachment.column == slot2_1
	end)
end

slot0_0.GetQuad = function(slot0, slot1, slot2)
	return slot0.wsMapQuads[WSMapQuad.GetName(slot1, slot2)]
end

slot0_0.GetItem = function(slot0, slot1, slot2)
	return slot0.wsMapItems[WSMapItem.GetName(slot1, slot2)]
end

slot0_0.GetTransport = function(slot0, slot1, slot2, slot3)
	return slot0.wsMapTransports[WSMapTransport.GetName(slot1, slot2, slot3)]
end

slot0_0.UpdateRangeVisible = function(slot0, slot1)
	if slot0.rangeVisible ~= slot1 then
		slot0.rangeVisible = slot1

		if slot1 then
			slot0:DisplayMoveRange()
		else
			slot0:HideMoveRange()
		end
	end
end

slot0_0.DisplayMoveRange = function(slot0_1)
	local slot1, slot3, slot10, slot12, slot13, slot14
	slot0_1.displayRangeLines = {}
	slot1 = slot0_1.map:GetFleet()
	slot3 = 0

	for slot7, slot8 in ipairs(nowWorld():GetMoveRange(slot1)) do
		local slot9_1, slot11_1
		slot9_1 = slot0_1:GetQuad(slot8.row, slot8.column)
		slot10 = setImageAlpha
		slot11_1 = slot9_1.rtWalkQuad
		slot12 = math.pow
		slot13 = 0.75
		slot14 = slot8.stay and slot8.stay - 1

		slot10(slot11_1, slot12(slot13, slot14 or 0))
		setLocalScale(slot9_1.rtWalkQuad, Vector3.zero)

		slot10 = ManhattonDist(slot1, slot8)
		slot3 = math.max(slot3, slot10)
		slot11_1 = {
			line = slot8
		}

		slot11_1.func = function()
			slot11_1.uid = LeanTween.scale(slot9_1.rtWalkQuad, Vector3.one, 0.2):setEase(LeanTweenType.easeInOutSine).uniqueId

			slot0_1.wsTimer:AddInMapTween(slot11_1.uid)
		end

		slot0_1.displayRangeLines[slot10] = slot0_1.displayRangeLines[slot10] or {}

		table.insert(slot0_1.displayRangeLines[slot10], slot11_1)
	end

	if slot3 > 0 then
		local slot4_1
		slot4_1 = 0
		slot0_1.displayRangeTimer = slot0_1.wsTimer:AddInMapTimer(function ()
			slot4_1 = slot4_1 + 1

			if slot0_1.displayRangeLines[slot4_1] then
				for slot3, slot4 in ipairs(slot0_1.displayRangeLines[slot4_1]) do
					slot4.func()
				end
			end
		end, 0.1, slot3)

		slot0_1.displayRangeTimer:Start()
	end
end

slot0_0.HideMoveRange = function(slot0)
	if slot0.displayRangeTimer then
		slot0.wsTimer:RemoveInMapTimer(slot0.displayRangeTimer)

		slot0.displayRangeTimer = nil
	end

	if slot0.displayRangeLines then
		for slot4, slot5 in pairs(slot0.displayRangeLines) do
			for slot9, slot10 in ipairs(slot5) do
				if slot10.uid then
					slot0.wsTimer:RemoveInMapTween(slot10.uid)
				end

				slot11 = slot10.line
				slot12 = slot0:GetQuad(slot11.row, slot11.column)

				setImageAlpha(slot12.rtWalkQuad, 0)
				setLocalScale(slot12.rtWalkQuad, Vector3.one)
			end
		end

		slot0.displayRangeLines = nil
	end
end

slot0_0.MovePath = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5_1)
	local slot6, slot9, slot7_1, slot8_1, slot10_1, slot11_1, slot12_1
	slot6 = slot0_1.map
	slot7_1 = _.map(slot2_1, function (slot0)
		return slot0_1:GetQuad(slot0.row, slot0.column)
	end)
	slot8_1 = nil

	if slot5_1 then
		slot8_1 = WPool:Get(WSMapEffect)
		slot8_1.transform = createNewGameObject("mapEffect")

		slot8_1.transform:SetParent(slot1.transform, false)

		slot8_1.transform.anchoredPosition3D = Vector3.zero
		slot8_1.transform.localEulerAngles = Vector3(slot0_1.map.theme.angle, 0, 0)
		slot8_1.modelOrder = slot1.modelOrder

		slot8_1:Setup(WorldConst.GetWindEffect())
		slot8_1:Load()
	end

	slot9 = 0

	for slot13, slot14 in ipairs(slot7_1) do
		LeanTween.cancel(slot14.rtWalkQuad)
		setLocalScale(slot14.rtWalkQuad, Vector3.one)
		setImageAlpha(slot14.rtWalkQuad, 0)
		LeanTween.alpha(slot14.rtWalkQuad, 1, slot2_1[slot13].duration / 2):setDelay(slot9)

		slot9 = slot9 + slot2_1[slot13].duration / 2
	end

	slot10_1 = 0
	slot11_1 = nil

	slot11_1 = function(slot0, slot1, slot2)
		local slot3
		slot10_1 = slot10_1 + 1

		if slot10_1 <= #slot7_1 then
			slot3 = slot7_1[slot10_1]

			LeanTween.cancel(slot3.rtWalkQuad)
			setImageAlpha(slot3.rtWalkQuad, 1)
			LeanTween.alpha(slot3.rtWalkQuad, 0, slot2_1[slot10_1].duration)
		end
	end

	slot12_1 = nil

	slot12_1 = function()
		slot0_1.wsMapPath:RemoveListener(WSMapPath.EventArrivedStep, slot11_1)
		slot0_1.wsMapPath:RemoveListener(WSMapPath.EventArrived, slot12_1)
		_.each(slot7_1, function (slot0)
			LeanTween.cancel(slot0.rtWalkQuad)
			setImageAlpha(slot0.rtWalkQuad, 0)
		end)

		if slot5_1 then
			WPool:Return(slot8_1)
			Destroy(slot8_1.transform)
		end
	end

	slot0_1.wsMapPath:AddListener(WSMapPath.EventArrivedStep, slot11_1)
	slot0_1.wsMapPath:AddListener(WSMapPath.EventArrived, slot12_1)
	slot0_1.wsMapPath:UpdateObject(slot1)
	slot0_1.wsMapPath:UpdateAction(slot5_1 and WorldConst.ActionDrag or WorldConst.ActionMove)
	slot0_1.wsMapPath:UpdateDirType(slot4)
	slot0_1.wsMapPath:StartMove(slot3, slot2_1, slot5_1 and 100 or 0)

	return slot0_1.wsMapPath
end

slot0_0.FlushFleets = function(slot0)
	local slot1_1
	slot0:FlushFleetVisibility()
	slot0:FlushFleetRetreatBtn()
	slot0:FlushEnemyFightingMark()
	slot0:FlushTransportDisplay()

	slot1_1 = slot0.map
	slot1_1 = slot1_1:GetFleet()

	_.each(slot0.wsMapFleets, function (slot0)
		slot0:UpdateSelected(slot0.fleet == slot1_1)
	end)
end

slot0_0.FlushFleetRetreatBtn = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.map
	slot1_1 = slot1_1:GetFleet()

	_.each(slot0_1.wsMapFleets, function (slot0)
		local slot1, slot2, slot3
		slot1 = slot0.fleet
		slot2 = slot0_1.map:GetCell(slot1.row, slot1.column)
		slot3 = slot2:ExistEnemy() and slot1 == slot1_1 and not WorldConst.IsWorldGuideEnemyId(slot2:GetStageEnemy().id)

		setActive(slot0.rtRetreat, slot3)

		if slot3 then
			slot0.rtRetreat.localPosition = slot0_1.rtTop:InverseTransformPoint(slot0.transform.position) + Vector3(89, 0, 0)
			slot0.rtRetreat.localEulerAngles = Vector3(-slot0_1.map.theme.angle, 0, 0)

			slot0.rtRetreat:SetAsLastSibling()
		end
	end)
end

slot0_0.FlushEnemyFightingMark = function(slot0_1)
	_.each(slot0_1.wsMapAttachments, function (slot0)
		local slot1
		slot1 = slot0.attachment

		if WorldMapAttachment.IsEnemyType(slot1.type) then
			slot0:UpdateIsFighting(slot0_1.map:ExistFleet(slot1.row, slot1.column))
		end
	end)
end

slot0_0.FlushTransportVisibleByFleet = function(slot0_1)
	for slot4, slot5_1 in pairs(slot0_1.wsMapTransports) do
		if not _.any(slot0_1.wsMapFleets, function (slot0)
			return ManhattonDist({
				row = slot0.fleet.row,
				column = slot0.fleet.column
			}, {
				row = slot5_1.row,
				column = slot5_1.column
			}) <= 1
		end) then
			slot0_1:DisposeTransport(slot5_1)

			slot0_1.wsMapTransports[slot4] = nil
		end
	end

	_.each(slot0_1.wsMapFleets, function (slot0)
		local slot5, slot11, slot12
		for slot4 = WorldConst.DirNone, WorldConst.DirLeft do
			local slot6_2
			slot5 = WorldConst.DirToLine(slot4)
			slot6_2 = slot0_1.map:GetCell(slot0.fleet.row + slot5.row, slot0.fleet.column + slot5.column)

			if slot6_2 then
				for slot10 = WorldConst.DirUp, WorldConst.DirLeft do
					if bit.band(slot6_2.dir, bit.lshift(1, slot10)) > 0 then
						slot11 = WSMapTransport.GetName(slot6_2.row, slot6_2.column, slot10)
						slot12 = slot0_1.wsMapTransports[slot11]

						if not slot12 then
							slot12 = slot0_1:NewTransport(slot6_2.row, slot6_2.column, slot10)
							slot0_1.wsMapTransports[slot11] = slot12

							setActive(slot12.rtClick, false)
						end

						slot12:UpdateAlpha(_.any(slot0_1.wsMapFleets, function (slot0)
							return slot0.fleet.row == slot6_2.row and slot0.fleet.column == slot6_2.column
						end) and 1 or 0)
						setActive(slot12.rtForbid, slot0_1.map.config.is_transfer == 0)
					end
				end
			end
		end
	end)
end

slot0_0.FlushFleetVisibility = function(slot0_1)
	underscore.each(slot0_1.wsMapFleets, function (slot0)
		local slot1, slot2, slot3_2
		slot1 = slot0.fleet
		slot2 = slot0_1.map:GetCell(slot1.row, slot1.column)
		slot3_2 = not slot2:ExistEnemy() and not slot2:InFog()

		slot0:UpdateActive(slot3_2)
		_.each(slot0_1:FindCarryItems(slot1), function (slot0)
			slot0:UpdateActive(slot3_2)
		end)
	end)
end

slot0_0.UpdateSubmarineSupport = function(slot0)
	_.each(slot0.wsMapFleets, function (slot0)
		slot0:UpdateSubmarineSupport()
	end)
end

slot0_0.FlushMovingAttachment = function(slot0, slot1)
	local slot2, slot3
	if slot1.transform.parent ~= slot0.rtCells then
		slot1.transform:SetParent(slot0.rtCells, true)
	end

	slot2 = {
		row = slot1.attachment.row,
		column = slot1.attachment.column
	}

	if WorldMapAttachment.IsEnemyType(slot1.attachment.type) then
		slot3 = slot0:FindFleet(slot2.row, slot2.column)

		if slot3 then
			slot3:UpdateActive(true)
			setActive(slot3.rtRetreat, false)
			slot1:UpdateIsFighting(false)
		end
	end

	slot0:FlushMovingAttachmentOrder(slot1, slot2)
end

slot0_0.FlushMovingAttachmentOrder = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0:GetCell(slot2.row, slot2.column).cell

	setActive(slot1.transform, slot4:GetInFOV() and not slot4:InFog())
	slot1:SetModelOrder(slot1.attachment:GetModelOrder(), slot2.row)
end

slot0_0.UpdateTransportDisplay = function(slot0, slot1)
	if slot0.transportDisplay ~= slot1 then
		slot0.transportDisplay = slot1

		slot0:FlushTransportDisplay()
	end
end

slot0_0.FlushTransportDisplay = function(slot0)
	if slot0.transportDisplay == WorldConst.TransportDisplayNormal then
		slot0:FlushTransportVisibleByFleet()
	else
		slot0:FlushTransportVisibleByState()
	end
end

slot0_0.FlushTransportVisibleByState = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.map:GetCellsInFOV()

	for slot5, slot6_1 in pairs(slot0_1.wsMapTransports) do
		if not _.any(slot1, function (slot0)
			return slot0.row == slot6_1.row and slot0.column == slot6_1.column
		end) then
			slot0_1:DisposeTransport(slot6_1)

			slot0_1.wsMapTransports[slot5] = nil
		end
	end

	slot2_1 = WorldConst.DirUp

	_.each(slot1, function (slot0)
		local slot5, slot6
		for slot4 = slot2_1, WorldConst.DirLeft do
			if bit.band(slot0.dir, bit.lshift(1, slot4)) > 0 then
				slot5 = WSMapTransport.GetName(slot0.row, slot0.column, slot4)
				slot6 = slot0_1.wsMapTransports[slot5]

				if not slot6 then
					slot6 = slot0_1:NewTransport(slot0.row, slot0.column, slot4)
					slot0_1.wsMapTransports[slot5] = slot6
				end

				setActive(slot6.rtForbid, slot0_1.transportDisplay == WorldConst.TransportDisplayGuideForbid)
				setActive(slot6.rtDanger, slot0_1.transportDisplay == WorldConst.TransportDisplayGuideDanger)
				slot6:UpdateAlpha(1)
			end
		end
	end)
end

slot0_0.NewTargetArrow = function(slot0)
	slot0.rtTargetArrow = slot0.wsPool:Get("arrow_tpl").transform

	setActive(slot0.rtTargetArrow, false)
end

slot0_0.DisplayTargetArrow = function(slot0, slot1, slot2)
	slot0.rtTargetArrow:SetParent(slot0:GetCell(slot1, slot2).transform, false)

	slot0.rtTargetArrow.anchoredPosition = Vector2.zero
	slot0.rtTargetArrow.localEulerAngles = Vector3(-slot0.map.theme.angle, 0, 0)
	slot0.rtTargetArrow:GetComponent(typeof(Canvas)).sortingOrder = WorldConst.LOFleet + defaultValue(slot1, 0) * 10

	setActive(slot0.rtTargetArrow, true)
end

slot0_0.HideTargetArrow = function(slot0)
	slot0.rtTargetArrow:SetParent(slot0.transform, false)
	setActive(slot0.rtTargetArrow, false)
end

slot0_0.ClearTargetArrow = function(slot0)
	slot0.wsPool:Return("arrow_tpl", slot0.rtTargetArrow)
end

slot0_0.ShowScannerMap = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.wsMapQuads) do
		if slot1 then
			slot6:UpdateStatic(true, true)
		else
			slot6:UpdateStatic(false)
		end
	end
end

return slot0_0
