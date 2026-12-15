local slot0_0
slot0_0 = class("ShipRemouldMediator", import("..base.ContextMediator"))
slot0_0.REMOULD_SHIP = "ShipRemouldMediator:REMOULD_SHIP"
slot0_0.ON_SELECTE_SHIP = "ShipRemouldMediator:ON_SELECTE_SHIP"

slot0_0.register = function(slot0_1)
	local slot3, slot5, slot7, slot1_1
	slot1_1 = getProxy(BayProxy)
	slot3 = slot0_1.viewComponent

	slot3:setShipVO(slot1_1:getShipById(slot0_1.contextData.shipId))

	slot3 = getProxy(PlayerProxy)
	slot5 = slot0_1.viewComponent

	slot5:setPlayer(slot3:getData())

	slot0_1.bagProxy = getProxy(BagProxy)
	slot5 = slot0_1.viewComponent
	slot7 = slot0_1.bagProxy

	slot5:setItems(slot7:getData())
	slot0_1:bind(slot0_0.REMOULD_SHIP, function (slot0, slot1, slot2, slot3)
		if slot0_1.contextData.materialShipIds and #slot0_1.contextData.materialShipIds > 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("remould_ship_count_more"))

			return
		end

		slot0_1:sendNotification(GAME.REMOULD_SHIP, {
			shipId = slot1,
			remouldId = slot2,
			materialIds = slot0_1.contextData.materialShipIds or {}
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECTE_SHIP, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1_1:getUpgradeShips(slot1)
		slot3 = pg.ShipFlagMgr.GetInstance():FilterShips(ShipStatus.FILTER_SHIPS_FLAGS_3, underscore.map(slot2, function (slot0)
			return slot0.id
		end))

		table.insert(slot3, slot1.id)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			destroyCheck = true,
			selectedMin = 1,
			selectedMax = 1,
			shipVOs = slot2,
			ignoredIds = slot3,
			selectedIds = slot0_1.contextData.materialShipIds or {},
			onShip = function (slot0_3, slot1)
				local slot2
				if slot0_3:getFlag("inAdmiral") then
					return false, i18n("confirm_unlock_ship_main")
				elseif slot0_3:GetLockState() == Ship.LOCK_STATE_LOCK then
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowMsgBox({
						yseBtnLetf = true,
						content = i18n("confirm_unlock_lv", "Lv." .. slot0_3.level, slot0_3:getName()),
						onYes = function ()
							pg.m02:sendNotification(GAME.UPDATE_LOCK, {
								ship_id_list = {
									slot0_3.id
								},
								is_locked = Ship.LOCK_STATE_UNLOCK
							})
						end,
						yesText = i18n("msgbox_text_unlock")
					})

					return false, nil
				else
					return ShipStatus.canDestroyShip(slot0_3, slot1)
				end
			end,
			onSelected = function (slot0)
				slot0_1.contextData.materialShipIds = slot0
			end,
			mode = DockyardScene.MODE_REMOULD,
			hideTagFlags = ShipStatus.TAG_HIDE_DESTROY
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.REMOULD_SHIP_DONE,
		PlayerProxy.UPDATED,
		BagProxy.ITEM_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.REMOULD_SHIP_DONE then
		slot0.viewComponent:setShipVO(slot3.ship)
		slot0.viewComponent:updateLines()

		if #slot3.awards ~= 0 then
			slot0:addSubLayers(Context.New({
				mediator = NewShipMediator,
				viewComponent = NewShipLayer,
				data = {
					fromRemould = true,
					ship = slot3.ship
				}
			}))
			slot0.viewComponent:initShipModel()
		end

		slot0.contextData.materialShipIds = nil

		pg.TipsMgr.GetInstance():ShowTips(i18n("remould_ship_ok"))
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(slot3)
	elseif slot2 == BagProxy.ITEM_UPDATED then
		slot0.viewComponent:setItems(slot0.bagProxy:getData())
	end
end

return slot0_0
