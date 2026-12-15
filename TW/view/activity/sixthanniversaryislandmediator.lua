local slot0_0
slot0_0 = class("SixthAnniversaryIslandMediator", import("..base.ContextMediator"))
slot0_0.TRIGGER_NODE_EVENT = "SixthAnniversaryIslandMediator.TRIGGER_NODE_EVENT"
slot0_0.OPEN_QTE_GAME = "SixthAnniversaryIslandMediator.OPEN_QTE_GAME"
slot0_0.INTO_ENTRANCE = "SixthAnniversaryIslandMediator.INTO_ENTRANCE"
slot0_0.MARK_NODE_AFTER_NEW = "SixthAnniversaryIslandMediator.MARK_NODE_AFTER_NEW"
slot0_0.GO_SHOP = "SixthAnniversaryIslandMediator.GO_SHOP"
slot0_0.OPEN_NOTE = "SixthAnniversaryIslandMediator.OPEN_NOTE"
slot0_0.OPEN_RES = "SixthAnniversaryIslandMediator.OPEN_RES"
slot0_0.DISPLAY_NODES = "SixthAnniversaryIslandMediator.DISPLAY_NODES"
slot0_0.DISPLAY_SHOP = "SixthAnniversaryIslandMediator.DISPLAY_SHOP"

slot0_0.register = function(slot0_1)
	local slot2, slot3, slot4, slot6, slot1_1
	slot1_1 = getProxy(ActivityProxy)
	slot1_1 = slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND)
	slot2 = slot0_1.viewComponent

	slot2:setActivity(slot1_1)

	slot2 = slot0_1.viewComponent
	slot4 = getProxy(SixthAnniversaryIslandProxy)

	slot2:setNodeIds(slot4:GetNodeIds())

	slot2 = slot0_1.viewComponent
	slot4 = getProxy(PlayerProxy)

	slot2:setPlayer(slot4:getData())

	slot2 = getProxy(ActivityProxy)
	slot2 = slot2:getActivityById(ActivityConst.ISLAND_GAME_ID)
	slot2 = slot2:getConfig("config_id")
	slot3 = slot0_1.viewComponent
	slot6 = getProxy(ActivityProxy)
	slot6 = slot6:getActivityById(ActivityConst.ISLAND_GAME_ID)
	slot6 = getProxy(MiniGameProxy)

	slot3:setResDrop({
		type = 2,
		id = slot6:getConfig("config_client").item_id,
		count = slot6:GetHubByHubId(slot2).count
	}, pg.mini_game_hub[slot2].reborn_times)
	slot0_1:bind(slot0_0.TRIGGER_NODE_EVENT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.ISLAND_EVENT_TRIGGER, {
			act_id = slot1_1.id,
			node_id = slot1,
			op = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_QTE_GAME, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = IslandQTEMiniGameMediator,
			viewComponent = IslandQTEMiniGameLayer,
			data = {
				mark = slot1,
				finishCallback = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_NOTE, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = IslandTaskMediator,
			viewComponent = IslandTaskScene,
			data = {}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_RES, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = SixthAnniversaryIslandItemWindowMediator,
			viewComponent = SixthAnniversaryIslandItemWindowLayer,
			data = {
				drop = slot1,
				text = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.INTO_ENTRANCE, function (slot0, slot1)
		switch(slot1, {
			flowerfield = function ()
				slot0_1:addSubLayers(Context.New({
					mediator = IslandFlowerFieldMediator,
					viewComponent = IslandFlowerFieldLayer,
					data = {}
				}))
			end,
			minigame1 = function ()
				slot0_1:sendNotification(GAME.GO_MINI_GAME, 52)
			end,
			minigame2 = function ()
				slot0_1:sendNotification(GAME.GO_MINI_GAME, 53)
			end,
			minigame3 = function ()
				slot0_1:sendNotification(GAME.GO_MINI_GAME, 54)
			end,
			island = function ()
				slot0_1.viewComponent:closeView()
			end,
			hotspringtask = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ANNIVERSARY_ISLAND_SPRING_TASK)
			end,
			hotspring = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ANNIVERSARY_ISLAND_SPRING)
			end
		})
	end)
	slot0_1:bind(slot0_0.MARK_NODE_AFTER_NEW, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ISLAND_NODE_MARK, {
			act_id = slot1_1.id,
			node_id = slot1
		})
	end)
	slot0_1:bind(slot0_0.GO_SHOP, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = SixthAnniversaryIslandShopMediator,
			viewComponent = SixthAnniversaryIslandShopLayer
		}))
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.ISLAND_EVENT_TRIGGER_DONE] = function (slot0_2, slot1)
			local slot3, slot2_2
			slot2_2 = slot1:getBody()
			slot3 = {}

			if #slot2_2.awards > 0 then
				table.insert(slot3, function (slot0)
					slot0_2.viewComponent:emit(BaseUI.ON_ACHIEVE, slot2_2.awards, slot0)
				end)
			end

			seriesAsync(slot3, function ()
				slot0_2.viewComponent:afterTriggerEvent(slot2_2.node_id)
			end)
		end,
		[GAME.ISLAND_NODE_MARK_DONE] = function (slot0, slot1)
			slot0.viewComponent:refreshNode(slot1:getBody().node_id)
		end,
		[GAME.ZERO_HOUR_OP_DONE] = function (slot0_2, slot1)
			local slot2
			slot2 = getProxy(SixthAnniversaryIslandProxy)

			slot2:CheckAndRequest(function ()
				slot0_2.viewComponent.nodeItemList:align(#slot0_2.viewComponent.ids)
				slot0_2.viewComponent:refreshDailyPanel()
			end)
		end,
		[PlayerProxy.UPDATED] = function (slot0, slot1)
			slot0.viewComponent:setPlayer(slot1:getBody())
		end,
		[MiniGameProxy.ON_HUB_DATA_UPDATE] = function (slot0, slot1)
			local slot3
			slot3 = getProxy(ActivityProxy):getActivityById(ActivityConst.ISLAND_GAME_ID):getConfig("config_id")

			if slot1:getBody().id == slot3 then
				slot0.viewComponent:setResDrop({
					type = 2,
					id = getProxy(ActivityProxy):getActivityById(ActivityConst.ISLAND_GAME_ID):getConfig("config_client").item_id,
					count = getProxy(MiniGameProxy):GetHubByHubId(slot3).count
				}, pg.mini_game_hub[slot3].reborn_times)
			end
		end,
		[slot0_0.DISPLAY_NODES] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody()

			if slot2 and #slot2 > 0 and not slot0.viewComponent:focusList(slot2, LeanTweenType.easeInOutSine) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("islandnode_tips8"))
			end
		end,
		[slot0_0.DISPLAY_SHOP] = function (slot0, slot1)
			slot0:addSubLayers(Context.New({
				mediator = SixthAnniversaryIslandShopMediator,
				viewComponent = SixthAnniversaryIslandShopLayer
			}))
		end,
		[GAME.ISLAND_FLOWER_GET_DONE] = function (slot0, slot1)
			for slot5, slot6 in pairs(getProxy(SixthAnniversaryIslandProxy):GetNodeDic()) do
				if slot6:getConfig("type") == 5 and slot6:getConfig("params")[1] == "flowerfield" then
					slot0.viewComponent:refreshNode(slot5)
				end
			end
		end,
		[ActivityProxy.ACTIVITY_UPDATED] = function (slot0, slot1)
			if slot1:getBody().id == ActivityConst.ISLAND_TASK_ID then
				slot0.viewComponent:updateTaskTip()
			end
		end
	}
end

return slot0_0
