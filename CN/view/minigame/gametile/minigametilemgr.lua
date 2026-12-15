pg = pg or {}
slot0 = pg
slot0.MiniGameTileMgr = singletonClass("MiniGameTileMgr")
slot1 = slot0.MiniGameTileMgr

slot1.Ctor = function(slot0)
	slot0.tileDatas = {}
	slot0.tileDataDic = {}

	for slot5, slot6 in pairs(MiniGameTile.tiles) do
		slot7 = MiniGameTileData.New(slot6)

		table.insert(slot0.tileDatas, slot7)

		slot0.tileDataDic[slot5] = slot7
	end
end

slot1.getData = function(slot0, slot1)
	return slot0.tileDataDic[slot1]
end

slot1.getDataLayers = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getData(slot1)

	if slot3 then
		return slot3:getTileDataLayer(slot2)
	end

	return nil
end

slot1.dumpDataLayers = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:getData(slot1)

	if slot4 then
		slot4:dumpTileDataLayer(slot2, slot3)
	end
end
