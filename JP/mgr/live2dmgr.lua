pg = pg or {}
pg.Live2DMgr = singletonClass("Live2DMgr")
slot0 = pg.Live2DMgr

slot0.Ctor = function(slot0)
	slot0.loadingDic = {}
	slot0.nameList = {}
end

slot0.preloadL2dModelAsync = function(slot0_1, slot1_1, slot2_1)
	table.insert(slot0_1.nameList, slot1_1)

	slot0_1.loadingDic[slot1_1] = #slot0_1.nameList

	PoolMgr.GetInstance():GetLive2D(slot1_1, true, function (slot0)
		slot0_1.loadingDic[slot1_1] = nil

		PoolMgr.GetInstance():ReturnLive2D(slot1_1, slot0)
		existCall(slot2_1, {})
	end)
end

slot0.GetLive2DModelAsync = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	table.insert(slot0_1.nameList, slot1_1)

	slot3_1 = #slot0_1.nameList
	slot0_1.loadingDic[slot1_1] = slot3_1

	PoolMgr.GetInstance():GetLive2D(slot1_1, true, function (slot0)
		if slot0_1.loadingDic[slot1_1] ~= slot3_1 then
			warning("l2d loaded dispose return  " .. slot1_1)
			PoolMgr.GetInstance():ReturnLive2D(slot1_1, slot0)
		end

		slot0_1.loadingDic[slot1_1] = nil

		existCall(slot2_1, slot0)
	end)
end

slot0.ReturnLive2DModel = function(slot0, slot1, slot2)
	PoolMgr.GetInstance():ReturnLive2D(slot1, slot2)
end

slot0.StopLoadingLive2d = function(slot0, slot1)
	local slot2
	slot2 = slot0.nameList[slot1]

	if slot0.loadingDic[slot2] == slot1 then
		slot0.loadingDic[slot2] = nil
	end
end
