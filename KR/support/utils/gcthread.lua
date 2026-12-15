local slot0_0
GCThread = singletonClass("GCThread")
slot0_0 = GCThread
slot0_0.R1024 = 0.00097656

slot0_0.Ctor = function(slot0)
	slot0.step = 1
	slot0.gctick = 0
	slot0.gccost = 0
	slot0.running = false
	slot0.gcHandle = UpdateBeat:CreateListener(slot0.GCStep, slot0)
	slot0.checkHandle = UpdateBeat:CreateListener(slot0.WatchStep, slot0)
end

slot0_0.GC = function(slot0, slot1)
	slot0.needUnityGC = true

	slot0:LuaGC(slot1)
end

slot0_0.LuaGC = function(slot0, slot1)
	if slot1 then
		collectgarbage("collect")
		slot0:GCFinal()
	elseif not slot0.running then
		slot0.running = true

		slot0:CalcStep()

		slot0.gctick = 0
		slot0.gccost = 0

		UpdateBeat:AddListener(slot0.gcHandle)
	end
end

slot0_0.GCFinal = function(slot0)
	slot0.running = false

	UpdateBeat:RemoveListener(slot0.gcHandle)

	if slot0.needUnityGC then
		slot0.needUnityGC = false

		Canvas.ForceUpdateCanvases()
		PoolMgr.GetInstance():DestroyAllSprite()
		ResourceMgr.Inst:ResUnloadAsync()
		LuaHelper.UnityGC()
	end

	if IsUnityEditor then
		print("lua mem: " .. collectgarbage("count") * slot0_0.R1024 .. "MB")
	end
end

slot0_0.GCStep = function(slot0)
	local slot2
	slot1 = os.clock()

	if not slot0.running then
		-- Nothing
	elseif collectgarbage("step", slot0.step) then
		slot0:GCFinal()
	else
		slot2 = os.clock() * 1000 - slot1 * 1000
		slot0.gccost = slot0.gccost <= 0 and slot2 or slot0.gccost
		slot0.gccost = (slot0.gccost + slot2) * 0.5
		slot0.gctick = slot0.gctick + 1

		if slot0.gctick > 300 and slot0.gctick % 30 == 0 then
			slot0:CalcStep()
		end
	end
end

slot0_0.CalcStep = function(slot0)
	slot0.step = math.max(slot0.gctick - 60, 30) / 30 * 500 * math.max(1 - math.max(slot0.gccost - 3, 0) * 0.1, 0.1)
end

slot0_0.StartWatch = function(slot0_1, slot1_1)
	local slot2
	originalPrint("overhead: start watch")

	slot2 = collectgarbage("count") * slot0_0.R1024

	if slot1_1 < slot2 + 12 then
		slot1_1 = slot2 + 12
	end

	slot0_1.watcher = Timer.New(function ()
		local slot0
		if not slot0_1.running then
			slot0 = collectgarbage("count") * slot0_0.R1024

			if slot1_1 < slot0 then
				originalPrint("overhead: start gc " .. slot0 .. "MB")

				slot0_1.running = true

				slot0_1:CalcStep()

				slot0_1.gctick = 0
				slot0_1.gccost = 0

				UpdateBeat:AddListener(slot0_1.checkHandle)
			end
		end
	end, 5, -1)

	slot0_1.watcher:Start()
end

slot0_0.StopWatch = function(slot0)
	originalPrint("overhead: stop watch")

	if slot0.watcher then
		slot0.watcher:Stop()

		slot0.watcher = nil
	end
end

slot0_0.WatchStep = function(slot0)
	local slot1, slot2
	slot1 = os.clock()

	if collectgarbage("step", slot0.step) then
		originalPrint("overhead: gc complete")

		if IsUnityEditor then
			print("lua mem: " .. collectgarbage("count") * slot0_0.R1024 .. "MB")
		end

		slot0.running = false

		UpdateBeat:RemoveListener(slot0.checkHandle)
	else
		slot2 = os.clock() * 1000 - slot1 * 1000
		slot0.gccost = slot0.gccost <= 0 and slot2 or slot0.gccost
		slot0.gccost = (slot0.gccost + slot2) * 0.5
		slot0.gctick = slot0.gctick + 1

		if slot0.gctick > 300 and slot0.gctick % 30 == 0 then
			slot0:CalcStep()
		end
	end
end

return slot0_0
