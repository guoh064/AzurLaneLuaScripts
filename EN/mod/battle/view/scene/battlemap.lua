local slot2, slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleMap")
slot0_0.Battle.BattleMap = slot1_0
slot1_0.__name = "BattleMap"
slot2 = pg.map_data
slot1_0.LAYERS = {
	"close",
	"mid",
	"long",
	"sky",
	"sea"
}

slot1_0.Ctor = function(slot0, slot1)
	local slot2, slot8, slot9, slot10, slot11, slot17, slot18, slot19
	slot0._go = GameObject.New("scenes")
	slot0.mapLayerCtrls = {}
	slot0.seaAnimList = {}
	slot2 = pg.map_data[slot1]

	assert(slot2, "找不到地图: " .. slot1)

	for slot6, slot7 in ipairs(slot1_0.LAYERS) do
		slot8 = GameObject.New(slot7 .. "Layer")

		setParent(slot8, slot0._go, false)

		if slot7 ~= "sky" then
			slot9 = GetOrAddComponent(slot8, "MapLayerCtrl")
			slot9.leftBorder = slot2.range_left
			slot9.rightBorder = slot2.range_right
			slot9.speedToLeft = slot2[slot7 .. "_speed"] or 0
			slot9.speedScaler = 1
			slot9.mainCamera = pg.UIMgr.GetInstance().mainCameraComp

			table.insert(slot0.mapLayerCtrls, slot9)
		end

		slot10 = string.split(slot2[slot7 .. "_pos"], ";")
		slot11 = string.split(slot2[slot7 .. "_scale"], ";")

		for slot15, slot16 in ipairs(slot0.GetMapResNames(slot1, slot7)) do
			slot17 = slot0_0.Battle.BattleResourceManager.GetInstance():InstMap(slot16)
			tf(slot17).localScale = string2vector3(slot11[slot15])

			setParent(slot17, slot8, false)

			tf(slot17).localPosition = string2vector3(slot10[slot15])
			slot18 = slot17:GetComponent(typeof(SeaAnim))

			if slot18 then
				table.insert(slot0.seaAnimList, slot18)
			end

			slot19 = slot17:GetComponent(typeof(Renderer))

			if slot19 then
				slot19.sortingOrder = -1500
			end
		end

		if slot7 == "sea" then
			slot0._buffer = slot8.transform:Find("gelidai(Clone)")

			if slot0._buffer then
				slot0._bufferRenderer = slot0._buffer:GetComponent("SpriteRenderer")
				slot0._bufferRenderer.color = Color.New(1, 1, 1, 0)
				slot0._bufferRenderer.sortingOrder = -1500
			end
		end
	end

	slot0:UpdateSpeedScaler()

	return slot0._go
end

slot1_0.ShiftSurface = function(slot0_1, slot1, slot2_1, slot3, slot4_1)
	local slot5_1, slot6_1
	if slot0_1._shiftTimer then
		return
	end

	slot5_1 = slot1
	slot6_1 = nil

	if slot2_1 < slot1 then
		slot6_1 = -1
	elseif slot1 < slot2_1 then
		slot6_1 = 1
	else
		return
	end

	slot0_1._shiftTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", -1, slot3, function ()
		if (slot2_1 - slot5_1) * slot6_1 > 0 then
			slot0_0.Battle.BattleVariable.AppendMapFactor("seaSurfaceShift", slot5_1)
			slot0_1:updateSeaSpeed()
			slot0_1:UpdateSpeedScaler()

			slot5_1 = slot5_1 + slot6_1
		else
			pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._shiftTimer)

			slot0_1._shiftTimer = nil

			if slot4_1 then
				slot4_1()
			end
		end
	end, true)
end

slot1_0.UpdateSpeedScaler = function(slot0)
	slot0:setSpeedScaler(slot0_0.Battle.BattleVariable.MapSpeedRatio)
end

slot1_0.UpdateBufferAlpha = function(slot0, slot1)
	slot0._bufferRenderer.color = Color.New(1, 1, 1, slot1 * 0.1)
end

slot1_0.SetExposeLine = function(slot0_1, slot1_1, slot2, slot3)
	instantiateLine = function(slot0, slot1)
		local slot2, slot4, slot5, slot6, slot7
		slot2 = slot0_0.Battle.BattleResourceManager.GetInstance():InstMap(slot1)

		setParent(slot2, slot0_1._go.transform:Find("seaLayer"), false)

		slot4 = slot2:GetComponent("SpriteRenderer")
		slot5 = slot4.bounds.extents.max
		slot4.sortingOrder = -1501
		slot6 = tf(slot2).localScale
		tf(slot2).localScale = Vector3.New(slot1_1 * slot6.x, slot6.y, slot6.z)
		slot7 = tf(slot2).localPosition
		tf(slot2).localPosition = Vector3.New(slot0 - slot4.bounds.extents.x * slot1_1, slot7.y, slot7.z)
		slot4.enabled = true
	end

	instantiateLine(slot2, "visionLine")

	if slot3 then
		instantiateLine(slot3, "exposeLine")
	end
end

slot1_0.setSpeedScaler = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.mapLayerCtrls) do
		slot6.speedScaler = slot1
	end
end

slot1_0.updateSeaSpeed = function(slot0)
	local slot1
	slot1 = slot0_0.Battle.BattleVariable.MapSpeedRatio

	for slot5, slot6 in ipairs(slot0.seaAnimList) do
		slot6:AdjustAnimSpeed(slot1)
	end
end

slot1_0.Dispose = function(slot0)
	if slot0._shiftTimer then
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._shiftTimer)
	end

	if slot0._go then
		Object.Destroy(slot0._go)

		slot0._go = nil
		slot0._buffer = nil
		slot0._bufferRenderer = nil
	end
end

slot1_0.GetMapResNames = function(slot0, slot1)
	return string.split(pg.map_data[slot0][slot1 .. "_shot"], ";")
end

slot1_0.setActive = function(slot0, slot1)
	SetActive(slot0._go, slot1)
end
