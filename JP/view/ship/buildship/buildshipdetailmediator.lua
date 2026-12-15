local slot0_0
slot0_0 = class("BuildShipDetailMediator", import("...base.ContextMediator"))
slot0_0.ON_QUICK = "BuildShipDetailMediator.ON_QUICK"
slot0_0.LAUNCH_ALL = "BuildShipDetailMediator.LAUNCH_ALL"
slot0_0.ON_LAUNCHED = "BuildShipDetailMediator.ON_LAUNCHED"

slot0_0.register = function(slot0_1)
	local slot2_1, slot3_1
	slot0_1.viewComponent:updatePlayer(getProxy(PlayerProxy):getData())

	slot0_1.bagProxy = getProxy(BagProxy)

	slot0_1.viewComponent:setItems(slot0_1.bagProxy:getData())

	slot2_1 = getProxy(BuildShipProxy)

	slot0_1.viewComponent:setProjectList(slot2_1:getData())
	slot0_1.viewComponent:setWorkCount(slot2_1:getMaxWorkCount())

	slot3_1 = getProxy(SettingsProxy)

	slot0_1:bind(slot0_0.ON_QUICK, function (slot0, slot1, slot2)
		if slot2 then
			slot3_1:setStopBuildSpeedupRemind()
			slot0_1.viewComponent:setBuildSpeedUpRemind(true)
		end

		slot0_1.isBatch = false

		slot0_1:GetShipProcess({
			slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_LAUNCHED, function (slot0, slot1)
		slot0_1.isBatch = false

		slot0_1:GetShipProcess({
			slot1
		})
	end)
	slot0_1:bind(slot0_0.LAUNCH_ALL, function (slot0, slot1)
		local slot2
		if slot1 then
			slot3_1:setStopBuildSpeedupRemind()
			slot0_1.viewComponent:setBuildSpeedUpRemind(true)
		end

		slot0_1.isBatch = true
		slot2 = {}

		for slot6, slot7 in ipairs(slot2_1:getData()) do
			table.insert(slot2, slot6)
		end

		slot0_1:GetShipProcess(slot2)
	end)
	slot0_1.viewComponent:setBuildSpeedUpRemind(slot3_1:getStopBuildSpeedupRemind())
end

slot0_0.GetShipProcess = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(BuildShipProxy)
	slot3 = {}

	table.insert(slot3, function (slot0)
		slot0_1:sendNotification(GAME.BUILD_SHIP_IMMEDIATELY, {
			pos_list = slot1_1,
			callback = slot0
		})
	end)
	seriesAsync(slot3, function ()
		if slot0_1.isBatch and underscore.any(slot1_1, function (slot0)
			return slot2_1:getBuildShip(slot0).state ~= BuildShip.FINISH
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardShipInfoLayer_error_noQuickItem"))
		end

		slot0_1:sendNotification(GAME.GET_SHIP, {
			pos_list = slot1_1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		BagProxy.ITEM_UPDATED,
		GAME.GET_SHIP_DONE,
		BuildShipProxy.REMOVED,
		BuildShipProxy.UPDATED,
		PlayerProxy.UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot5, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == BagProxy.ITEM_UPDATED then
		slot0_1.viewComponent:setItems(slot0_1.bagProxy:getData())
		slot0_1.viewComponent:updateItem()
	else
		if slot2 == GAME.GET_SHIP_DONE then
			local slot4_1
			slot4_1 = getProxy(BuildShipProxy)
			slot5 = slot0_1.viewComponent

			slot5:setProjectList(slot4_1:getData())

			slot5 = slot0_1.viewComponent

			slot5:initProjectList()

			slot5 = {}

			table.insert(slot5, function (slot0)
				slot0_1.viewComponent:playGetShipAnimate(slot0, slot3_1.type)
			end)

			for slot9_1, slot10_1 in ipairs(slot3_1.ships) do
				table.insert(slot5, function (slot0)
					local slot1, slot2, slot3, slot4, slot5, slot6, slot7
					slot1 = slot4_1:getSkipBatchBuildFlag()

					if slot1 and not slot10_1.virgin and slot10_1:getRarity() < 4 then
						slot0()
					else
						slot2 = slot0_1
						slot3 = slot2
						slot2 = slot2.addSubLayers
						slot4 = Context.New
						slot5 = {
							mediator = NewShipMediator,
							viewComponent = NewShipLayer
						}
						slot6 = {
							ship = slot10_1
						}
						slot7 = not slot1 and slot9_1 < #slot3_1.ships
						slot6.canSkipBatch = slot7
						slot5.data = slot6
						slot5.onRemoved = slot0

						slot2(slot3, slot4(slot5))
					end
				end)
			end

			seriesAsync(slot5, function ()
				slot0_1:sendNotification(GAME.CONFIRM_GET_SHIP, {
					isBatch = slot0_1.isBatch,
					ships = slot3_1.ships
				})
			end)

			return
		end

		if slot2 == BuildShipProxy.UPDATED then
			slot0_1.viewComponent:updateProject(slot3_1.index, slot3_1.buildShip)
		elseif slot2 == PlayerProxy.UPDATED then
			slot0_1.viewComponent:updatePlayer(slot3_1)
		end
	end
end

return slot0_0
