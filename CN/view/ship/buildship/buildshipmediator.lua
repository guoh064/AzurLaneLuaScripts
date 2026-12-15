local slot0_0
slot0_0 = class("BuildShipMediator", import("...base.ContextMediator"))
slot0_0.OPEN_DESTROY = "BuildShipMediator OPEN_CHUANWUSTART"
slot0_0.OPEN_START_PROJECT = "BuildShipMediator OPEN_START_PROJECT"
slot0_0.ACTIVITY_OPERATION = "BuildShipMediator ACTIVITY_OPERATION"
slot0_0.OPEN_PROJECT_LIST = "BuildShipMediator OPEN_PROJECT_LIST"
slot0_0.REMOVE_PROJECT_LIST = "BuildShipMediator REMOVE_PROJECT_LIST"
slot0_0.ON_BUILD = "BuildShipMediator ON_BUILD"
slot0_0.ACT_ON_BUILD = "BuildShipMediator ACT_ON_BUILD"
slot0_0.ON_UPDATE_ACT = "BuildShipMediator ON_UPDATE_ACT"
slot0_0.ON_UPDATE_FREE_BUILD_ACT = "BuildShipMediator ON_UPDATE_FREE_BUILD_ACT"
slot0_0.SIMULATION_BATTLE = "BuildShipMediator SIMULATION_BATTLE"
slot0_0.ON_SUPPORT_SHOP = "BuildShipMediator ON_SUPPORT_SHOP"
slot0_0.OPEN_PRAY_PAGE = "BuildShipMediator OPEN_PRAY_PAGE"
slot0_0.CLOSE_PRAY_PAGE = "BuildShipMediator CLOSE_PRAY_PAGE"
slot0_0.ON_BUILDPOOL_EXCHANGE = "BuildShipMediator:ON_BUILDPOOL_EXCHANGE"
slot0_0.ON_BUILDPOOL_UR_EXCHANGE = "BuildShipMediator.ON_BUILDPOOL_UR_EXCHANGE"
slot0_0.ON_SUPPORT_EXCHANGE = "BuildShipMediator:ON_SUPPORT_EXCHANGE"

slot0_0.register = function(slot0_1)
	local slot2, slot3, slot7
	slot2 = getProxy(PlayerProxy):getData()

	slot0_1.viewComponent:setPlayer(slot2)

	slot3 = getProxy(BagProxy)
	slot0_1.useItem = pg.ship_data_create_material[1].use_item

	slot0_1.viewComponent:setUseItem(slot3:getItemById(slot0_1.useItem))
	slot0_1.viewComponent:setFlagShip(getProxy(BayProxy):getShipById(slot2.character))

	slot7 = getProxy(BuildShipProxy)

	slot0_1.viewComponent:setStartCount(table.getCount(slot7:getRawData()))
	slot0_1:bind(slot0_0.ON_SUPPORT_SHOP, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
			warp = NewShopsScene.TYPE_MEDAL
		})
	end)
	slot0_1:bind(slot0_0.OPEN_DESTROY, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			blockLock = true,
			mode = DockyardScene.MODE_DESTROY,
			selectedMax = getGameset("ship_select_limit")[1],
			leftTopInfo = i18n("word_destroy"),
			onShip = ShipStatus.canDestroyShip,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			}),
			preView = slot0_1.viewComponent.__cname
		})
	end)
	slot0_1:bind(slot0_0.OPEN_PROJECT_LIST, function (slot0)
		if slot0_1.facade:hasMediator(BuildShipDetailMediator.__cname) then
			return
		end

		slot0_1:addSubLayers(Context.New({
			mediator = BuildShipDetailMediator,
			viewComponent = BuildShipDetailLayer,
			data = {
				groupName = slot0_1.viewComponent:getGroupName()
			}
		}))
	end)
	slot0_1:bind(slot0_0.REMOVE_PROJECT_LIST, function (slot0)
		local slot3
		slot3 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(BuildShipDetailMediator)

		if slot3 then
			slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot3
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_BUILD, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.BUILD_SHIP, {
			buildId = slot1,
			count = slot2,
			isTicket = slot3
		})
	end)
	slot0_1:bind(slot0_0.ACT_ON_BUILD, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot1,
			arg1 = slot3,
			arg2 = slot4 and 1 or 0,
			buildId = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SUPPORT_EXCHANGE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUPPORT_SHIP, {
			count = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_ACT, function (slot0)
		slot0_1.viewComponent:setPools(getProxy(BuildShipProxy):GetPools())
		slot0_1.viewComponent:checkPage()
	end)
	slot0_1:bind(slot0_0.OPEN_PRAY_PAGE, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = PrayPoolMediator,
			viewComponent = PrayPoolScene,
			data = {
				groupName = slot0_1.viewComponent:getGroupName()
			}
		}))
	end)
	slot0_1:bind(slot0_0.CLOSE_PRAY_PAGE, function (slot0)
		local slot3
		slot3 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(PrayPoolMediator)

		if slot3 then
			slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot3
			})
		end
	end)
	slot0_1:bind(slot0_0.SIMULATION_BATTLE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_SIMULATION,
			stageId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_BUILDPOOL_EXCHANGE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_BUILD_POOL_EXCHANGE, {
			activity_id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_BUILDPOOL_UR_EXCHANGE, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = BuildShipRegularExchangeLayer,
			mediator = BuildShipRegularExchangeMediator
		}))
	end)
	slot0_1.viewComponent:updateQueueTip(slot7:getFinishCount())
	slot0_1.viewComponent:setPools(getProxy(BuildShipProxy):GetPools())

	if slot0_1.contextData.goToPray == true then
		slot0_1.viewComponent:switchPage(slot0_1.viewComponent.PAGE_PRAY, true)
	end
end

slot0_0.buildFinishComeback = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(BuildShipProxy)

	if table.getCount(slot1:getData()) == 0 and slot0.viewComponent then
		slot2 = BuildShip.getPageFromPoolType(slot1:getLastBuildShipPoolType()) or BuildShipScene.PAGE_BUILD

		if slot2 == BuildShipScene.PAGE_PRAY then
			slot3 = getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_PRAY_POOL)

			if not slot3 or slot3:isEnd() then
				slot2 = BuildShipScene.PAGE_BUILD
			end
		end

		triggerToggle(slot0.viewComponent.toggles[slot2], true)
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BUILD_SHIP_DONE,
		BagProxy.ITEM_UPDATED,
		PlayerProxy.UPDATED,
		GAME.CONFIRM_GET_SHIP,
		BuildShipProxy.ADDED,
		BuildShipProxy.REMOVED,
		GAME.BEGIN_STAGE_DONE,
		GAME.ACTIVITY_BUILD_POOL_EXCHANGE_DONE,
		GAME.REGULAR_BUILD_POOL_EXCHANGE_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUPPORT_SHIP_DONE,
		BuildShipProxy.REGULAR_BUILD_POOL_COUNT_UPDATE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:setPlayer(slot3_1)
	else
		if slot2 == GAME.CONFIRM_GET_SHIP then
			local slot5_1, slot9_1
			slot4 = getProxy(BuildShipProxy)
			slot5_1 = slot4:getFinishCount()

			slot0_1.viewComponent:updateQueueTip(slot5_1)

			slot6 = {}

			if slot3_1.isBatch then
				local slot7_1
				slot4:setSkipBatchBuildFlag(false)

				slot7_1 = {}

				for slot11, slot12 in ipairs(slot3_1.ships) do
					slot7_1[#slot7_1 + 1] = {
						type = DROP_TYPE_SHIP,
						id = slot12.configId,
						count = 1,
						virgin = slot12.virgin,
						reMetaSpecialItemVO = slot12:getReMetaSpecialItemVO()
					}
				end

				if #slot7_1 > 0 then
					table.insert(slot6, function (slot0)
						slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
							items = slot7_1,
							title = AwardInfoLayer.TITLE.SHIP,
							removeFunc = slot0
						})
					end)
				end
			end

			slot9_1 = function()
				if slot3_1.isBatch and slot5_1 > 0 then
					NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)
				else
					slot0_1:buildFinishComeback()
				end
			end

			seriesAsync(slot6, slot9_1)

			return
		end

		if slot2 == GAME.BUILD_SHIP_DONE then
			triggerToggle(slot0_1.viewComponent.toggles[BuildShipScene.PAGE_QUEUE], true)
		elseif slot2 == BagProxy.ITEM_UPDATED then
			slot0_1.viewComponent:setUseItem(getProxy(BagProxy):getItemById(slot0_1.useItem))
		elseif slot2 == BuildShipProxy.ADDED or slot2 == BuildShipProxy.REMOVED then
			slot0_1.viewComponent:setStartCount(table.getCount(getProxy(BuildShipProxy):getRawData()))
		elseif slot2 == GAME.SUPPORT_SHIP_DONE then
			slot4 = {}

			for slot8, slot9_1 in ipairs(slot3_1.ships) do
				if slot9_1.virgin or slot9_1:getRarity() >= 4 then
					table.insert(slot4, function (slot0)
						slot0_1:addSubLayers(Context.New({
							mediator = NewShipMediator,
							viewComponent = NewShipLayer,
							data = {
								ship = slot9_1
							},
							onRemoved = slot0
						}))
					end)
				end
			end

			seriesAsync(slot4, function ()
				slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
					items = underscore.map(slot3_1.ships, function (slot0)
						slot1 = Drop.New({
							count = 1,
							type = DROP_TYPE_SHIP,
							id = slot0.configId
						})
						slot1.virgin = slot0.virgin

						return slot1
					end),
					title = AwardInfoLayer.TITLE.SHIP,
					removeFunc = function ()
						if slot0_1.viewComponent then
							slot0_1.viewComponent.supportShipPoolPage:UpdateMedal()
						end
					end
				})
			end)
		elseif slot2 == GAME.BEGIN_STAGE_DONE then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3_1)
		elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
			slot4 = slot3_1

			if slot4 then
				slot5 = slot4:getConfig("type")

				if slot5 == ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1 then
					slot0_1.viewComponent:RefreshActivityBuildPool(slot4)
				elseif slot5 == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD then
					if slot4.data2 < ((pg.ship_data_create_exchange[slot4.id] or {}).exchange_available_times or 0) then
						slot0_1.viewComponent:RefreshActivityBuildPool(slot4)
					else
						slot0_1.viewComponent:setPools(getProxy(BuildShipProxy):GetPools())
						slot0_1.viewComponent:checkPage()
					end
				elseif slot5 == ActivityConst.ACTIVITY_TYPE_BUILD_FREE then
					slot0_1.viewComponent:RefreshFreeBuildActivity()
				end
			end
		elseif slot2 == BuildShipProxy.REGULAR_BUILD_POOL_COUNT_UPDATE then
			slot0_1.viewComponent:RefreshRegularExchangeCount()
		elseif slot2 == GAME.ACTIVITY_BUILD_POOL_EXCHANGE_DONE or slot2 == GAME.REGULAR_BUILD_POOL_EXCHANGE_DONE then
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
		end
	end
end

return slot0_0
