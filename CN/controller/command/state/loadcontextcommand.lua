local slot0_0
slot0_0 = class("LoadContextCommand", pm.SimpleCommand)
slot0_0.queue = {}

slot0_0.execute = function(slot0, slot1)
	slot0:load(slot1:getBody())
end

slot0_0.load = function(slot0, slot1)
	table.insert(slot0_0.queue, slot1)

	if #slot0_0.queue == 1 then
		slot0:loadNext()
	end
end

slot0_0.loadNext = function(slot0_1)
	local slot2
	if #slot0_0.queue > 0 then
		local slot1_1
		slot1_1 = slot0_0.queue[1]

		slot2 = function()
			if slot1_1.callback then
				slot1_1.callback()
			end

			table.remove(slot0_0.queue, 1)
			slot0_1:loadNext()
		end

		if slot1_1.type == LOAD_TYPE_SCENE then
			slot0_1:loadScene(slot1_1.context, slot1_1.prevContext, slot1_1.isBack, slot2)
		elseif slot1_1.type == LOAD_TYPE_LAYER then
			slot0_1:loadLayer(slot1_1.context, slot1_1.parentContext, slot2)
		else
			assert(false, "context load type not support: " .. slot1_1.type)
		end
	end
end

slot0_0.loadScene = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot11, slot12, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
	assert(isa(slot1_1, Context), "should be an instance of Context")

	slot5_1 = getProxy(ContextProxy)
	slot6_1 = pg.SceneMgr.GetInstance()
	slot7_1, slot8_1 = nil
	slot9_1 = {}
	slot10_1 = {}

	slot10_1[1] = function (slot0_2)
		if slot2_1 ~= nil then
			slot1_1:extendData({
				fromMediatorName = slot2_1.mediator.__cname
			})
			slot6_1:removeLayerMediator(slot0_1.facade, slot2_1, function (slot0)
				slot7_1 = slot0

				slot0_2()
			end)
		else
			slot0_2()
		end
	end

	slot10_1[2] = function (slot0)
		if slot7_1 then
			table.SerialIpairsAsync(slot7_1, function (slot0_3, slot1_3, slot2_3)
				slot6_1:remove(slot1_3.mediator, function ()
					if slot0_3 == #slot7_1 then
						slot1_3.context:onContextRemoved()
					end

					slot2_3()
				end)
			end, slot0)
		else
			slot0()
		end
	end

	slot10_1[3] = function (slot0)
		if slot1_1.cleanStack then
			slot5_1:cleanContext()
		end

		slot5_1:pushContext(slot1_1)
		slot0()
	end

	slot10_1[4] = function (slot0)
		if slot1_1 and slot1_1.cleanChild then
			slot1_1.children = {}
			slot1_1.cleanChild = false
		end

		seriesAsync({
			function (slot0)
				local slot1
				slot1 = {}

				for slot5, slot6 in ipairs(slot1_1:GetHierarchy()) do
					table.insertto(slot1, slot6.viewComponent.New():preloadUIList())
				end

				parallelAsync(underscore.map(slot1, function (slot0_4)
					return function (slot0)
						pg.PoolMgr.GetInstance():PreloadAsset("ui/" .. slot0_4, "", nil, true, slot0)
					end
				end), slot0)
			end,
			function (slot0_3)
				slot6_1:prepare(slot0_1.facade, slot1_1, function (slot0)
					slot0_1:sendNotification(GAME.START_LOAD_SCENE, slot0)

					slot8_1 = slot0

					slot0_3()
				end)
			end,
			function (slot0_3)
				slot6_1:prepareLayer(slot0_1.facade, nil, slot1_1, function (slot0)
					slot0_1:sendNotification(GAME.WILL_LOAD_LAYERS, #slot0)

					slot9_1 = slot0

					slot0_3()
				end)
			end
		}, slot0)
	end

	slot10_1[5] = function (slot0)
		if slot1_1.cleanCacheUI then
			slot6_1:clearCacheUI()
		end

		slot6_1:enter(table.insertto({
			slot8_1
		}, slot9_1), slot0)
	end

	pg.UIMgr.GetInstance():LoadingOn()

	slot11 = underscore.map
	slot12 = slot1_1.irregularSequence and {
		1,
		2,
		3,
		4,
		5
	}

	seriesAsync(slot11(slot12 or {
		1,
		3,
		4,
		2,
		5
	}, function (slot0)
		return slot10_1[slot0]
	end), function ()
		existCall(slot4_1)
		pg.UIMgr.GetInstance():LoadingOff()
		slot0_1:sendNotification(GAME.LOAD_SCENE_DONE, slot1_1.scene, slot1_1)
	end)
end

slot0_0.loadLayer = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot7, slot4_1, slot5_1
	assert(isa(slot1_1, Context), "should be an instance of Context")

	slot4_1 = pg.SceneMgr.GetInstance()
	slot5_1 = {}
	slot7 = pg.UIMgr.GetInstance()

	slot7:LoadingOn()
	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot4_1

			slot1:prepareLayer(slot0_1.facade, slot2_1, slot1_1, function (slot0)
				slot0_1:sendNotification(GAME.WILL_LOAD_LAYERS, #slot0)

				slot5_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot4_1:enter(slot5_1, slot0)
		end
	}, function ()
		existCall(slot3_1)
		pg.UIMgr.GetInstance():LoadingOff()
		slot0_1:sendNotification(GAME.LOAD_LAYER_DONE, slot1_1)
	end)
end

slot0_0.LoadLayerOnTopContext = function(slot0)
	pg.m02:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = getProxy(ContextProxy):getCurrentContext(),
		context = slot0
	})
end

slot0_0.RemoveLayerByMediator = function(slot0)
	local slot2
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(slot0)

	if slot2 then
		pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
			context = slot2
		})

		return true
	end
end

return slot0_0
