local slot0, slot1, slot2_0, slot3_0
pg = pg or {}
slot0 = pg
slot0.SceneMgr = singletonClass("SceneMgr")
slot1 = slot0.SceneMgr

slot1.Ctor = function(slot0)
	slot0._cacheUI = {}
	slot0._gcLimit = 7
	slot0._gcCounter = 0
end

slot2_0 = function(slot0, slot1)
	local slot4
	if not noEmptyStr(nil) and slot0 then
		slot2 = slot0.__cname
	end

	slot4 = slot2

	if not noEmptyStr(slot4) and slot1 then
		slot2 = slot1.scene or slot1.mediator and slot1.mediator.__cname or slot1.viewComponent and slot1.viewComponent.__cname
	end

	return tostring(slot2 or "Unknown")
end

slot3_0 = function(slot0, slot1)
	local slot3, slot4, slot2_1
	slot2_1 = string.format("进入界面: %s", slot2_0(slot0, slot1))

	print(slot2_1)

	slot3, slot4 = pcall(function ()
		local slot1
		slot1 = typeof(ResourceMgr)

		ReflectionHelp.RefCallMethod(slot1, "WriteMarkedShortPathLog", ResourceMgr.Inst, {
			typeof("System.String")
		}, {
			slot2_1
		})

		slot1 = typeof(ResourceMgr)

		ReflectionHelp.RefCallMethod(slot1, "WriteExtraShortPathFilterLog", ResourceMgr.Inst, {
			typeof("System.String")
		}, {
			slot2_1
		})
	end)

	if not slot3 then
		warning(string.format("Write ui load log failed: %s", tostring(slot4)))
	end
end

slot1.prepare = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot5, slot4_1, slot6_1, slot7_1
	slot4_1 = slot2_1.mediator
	slot5 = slot2_1.viewComponent
	slot6_1, slot7_1 = nil

	if slot0._cacheUI[slot4_1.__cname] ~= nil then
		slot7_1 = slot0._cacheUI[slot4_1.__cname]
		slot0._cacheUI[slot4_1.__cname] = nil

		if EDITOR_TOOL then
			slot3_0(slot7_1, slot2_1)
		end

		slot6_1 = slot4_1.New(slot7_1)

		slot6_1:setContextData(slot2_1.data)
		slot1_1:registerMediator(slot6_1)
		slot3_1(slot6_1)
	else
		local slot8_1
		slot7_1 = slot5.New()

		assert(isa(slot7_1, BaseUI), "should be an instance of BaseUI: " .. slot7_1.__cname)
		slot7_1:setContextData(slot2_1.data)

		if EDITOR_TOOL then
			slot3_0(slot7_1, slot2_1)
		end

		slot8_1 = nil

		slot8_1 = function()
			slot7_1.event:disconnect(BaseUI.LOADED, slot8_1)

			slot6_1 = slot4_1.New(slot7_1)

			slot6_1:setContextData(slot2_1.data)
			slot1_1:registerMediator(slot6_1)
			slot3_1(slot6_1)
		end

		if slot7_1:isLoaded() then
			slot8_1()
		else
			slot7_1.event:connect(BaseUI.LOADED, slot8_1)
			slot7_1:load()
		end
	end
end

slot1.prepareLayer = function(slot0_1, slot1_1, slot2, slot3, slot4_1)
	local slot5, slot7, slot6_1
	slot5 = {}
	slot6_1 = {}

	if slot2 ~= nil then
		if slot2:getContextByMediator(slot3.mediator) then
			originalPrint("mediator already exist: " .. slot3.mediator.__cname)
			slot4_1(slot6_1)

			return
		end

		table.insert(slot5, slot3)
		slot2:addChild(slot3)
	else
		table.insertto(slot5, slot3.children)
	end

	slot7 = {}

	while #slot5 > 0 do
		local slot8_1
		slot8_1 = table.remove(slot5, 1)

		table.insert(slot7, function (slot0_2)
			local slot3_2
			slot3_2 = slot1_1:retrieveMediator(slot8_1.parent.mediator.__cname):getViewComponent()

			slot0_1:prepare(slot1_1, slot8_1, function (slot0)
				slot0.viewComponent:attach(slot3_2)
				table.insert(slot6_1, slot0)
				slot0_2()
			end)
		end)
		table.insertto(slot5, slot8_1.children)
	end

	seriesAsync(slot7, function ()
		slot4_1(slot6_1)
	end)
end

slot1.enter = function(slot0, slot1, slot2_1)
	local slot3_1
	if #slot1 == 0 then
		slot2_1()
	end

	slot3_1 = #slot1

	for slot7, slot8 in ipairs(slot1) do
		local slot9_1, slot10_1
		slot9_1 = slot8.viewComponent

		if slot9_1._isCachedView then
			slot9_1:setVisible(true)
		end

		slot10_1 = nil

		slot10_1 = function()
			slot9_1.event:disconnect(BaseUI.AVALIBLE, slot10_1)

			slot3_1 = slot3_1 - 1

			if slot3_1 == 0 then
				slot2_1()
			end
		end

		slot9_1.event:connect(BaseUI.AVALIBLE, slot10_1)
		slot9_1:enter()
	end
end

slot1.removeLayer = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = {
		slot2
	}
	slot5 = {}

	while #slot4 > 0 do
		slot6 = table.remove(slot4, 1)

		if slot6.mediator then
			table.insert(slot5, slot6)
		end

		table.insertto(slot4, slot6.children)
	end

	if slot2.parent == nil then
		table.remove(slot5, 1)
	else
		slot2.parent:removeChild(slot2)
	end

	slot6 = {}

	for slot10 = #slot5, 1, -1 do
		local slot11_1, slot12_1
		slot11_1 = slot5[slot10]
		slot12_1 = slot1:removeMediator(slot11_1.mediator.__cname)

		table.insert(slot6, function (slot0_2)
			if slot12_1 then
				slot0_1:remove(slot12_1, function ()
					slot11_1:onContextRemoved()
					slot0_2()
				end)
			else
				slot0_2()
			end
		end)
	end

	seriesAsync(slot6, slot3)
end

slot1.removeLayerMediator = function(slot0, slot1, slot2, slot3)
	local slot4, slot6, slot7, slot12, slot13, slot14
	slot4 = {
		slot2
	}
	slot5 = {}
	slot6 = {}

	while #slot4 > 0 do
		slot7 = table.remove(slot4, 1)

		if slot7.mediator then
			table.insert(slot6, slot7)
		end

		table.insertto(slot4, slot7.children)
	end

	if slot2.parent ~= nil then
		slot2.parent:removeChild(slot2)
	end

	slot7 = {}

	for slot11 = #slot6, 1, -1 do
		slot12 = slot6[slot11]
		slot13 = slot1:removeMediator(slot12.mediator.__cname)

		if slot13 then
			slot14 = slot13:getViewComponent()

			if slot14:CheckTempCache() then
				PoolMgr.GetInstance():KeepUICache(slot14:getUIName(), false)
			end

			table.insert(slot7, {
				mediator = slot13,
				context = slot12
			})
		end
	end

	slot3(slot7)
end

slot1.remove = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:getViewComponent()

	if slot3 == nil then
		slot2()
	end

	if slot3:needCache() and not slot0._cacheUI[slot1.__cname] then
		slot3:setVisible(false)

		slot0._cacheUI[slot1.__cname] = slot3
		slot3._isCachedView = true

		slot2()
	else
		slot3._isCachedView = false

		slot0:removeView(slot3, slot2)
	end
end

slot1.removeView = function(slot0_1, slot1_1, slot2_1)
	slot1_1._isCachedView = false

	slot1_1.event:connect(BaseUI.DID_EXIT, function ()
		slot1_1.event:clear()
		slot0_1:gc(slot1_1)
		slot2_1()
	end)
	slot1_1:exit()
end

slot1.clearCacheUI = function(slot0_1)
	parallelAsync(underscore(slot0_1._cacheUI):chain():values():map(function (slot0_2)
		return function (slot0)
			slot0_1:removeView(slot0_2, slot0)
		end
	end):value(), function ()
		slot0_1._cacheUI = {}
	end)
end

slot1.gc = function(slot0, slot1)
	slot2 = slot1:forceGC()

	table.clear(slot1)

	slot1.exited = true

	if slot1:DontGC() then
		return
	end

	if slot2 or slot0._gcLimit <= slot0._gcCounter then
		slot0._gcCounter = 0

		gcAll(false)
	else
		slot0._gcCounter = slot0._gcCounter + 1

		GCThread.GetInstance():LuaGC(false)
	end
end
