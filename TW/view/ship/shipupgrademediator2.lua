local slot0_0
slot0_0 = class("ShipUpgradeMediator2", import("..base.ContextMediator"))
slot0_0.UPGRADE_SHIP = "ShipUpgradeMediator2:UPGRADE_SHIP"
slot0_0.ON_SELECT_SHIP = "ShipUpgradeMediator2:ON_SELECT_SHIP"
slot0_0.NEXTSHIP = "ShipUpgradeMediator2:NEXTSHIP"

slot0_0.register = function(slot0_1)
	local slot1, slot3, slot6, slot4_1
	slot1 = getProxy(PlayerProxy)
	slot3 = slot0_1.viewComponent

	slot3:setPlayer(slot1:getData())

	slot3 = getProxy(BagProxy)
	slot4_1 = slot0_1.viewComponent

	slot4_1:setItems(slot3:getData())

	slot4_1 = getProxy(BayProxy)
	slot6 = slot0_1.viewComponent

	slot6:setShip(slot4_1:getShipById(slot0_1.contextData.shipId))
	slot0_1:bind(slot0_0.UPGRADE_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UPGRADE_STAR, {
			shipId = slot0_1.contextData.shipId,
			shipIds = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_SHIP, function (slot0, slot1, slot2)
		local slot3, slot4, slot9, slot10
		slot3 = slot4_1:getUpgradeShips(slot1)
		slot4 = pg.ShipFlagMgr.GetInstance():FilterShips(ShipStatus.FILTER_SHIPS_FLAGS_3, underscore.map(slot3, function (slot0)
			return slot0.id
		end))

		table.insert(slot4, slot1.id)

		slot9 = {
			destroyCheck = true,
			leftTopInfo = i18n("word_upgrade"),
			mode = DockyardScene.MODE_UPGRADE
		}
		slot10 = slot2 or 1
		slot9.selectedMax = slot10
		slot9.selectedMin = slot2 or 1
		slot9.shipVOs = slot3
		slot9.ignoredIds = slot4
		slot9.selectedIds = slot0_1.contextData.materialShipIds or {}

		slot9.onShip = function(slot0_3, slot1)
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
		end

		slot9.onSelected = function(slot0)
			slot0_1.contextData.materialShipIds = slot0
		end

		slot9.hideTagFlags = ShipStatus.TAG_HIDE_DESTROY

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, slot9)
	end)
	slot0_1:bind(slot0_0.NEXTSHIP, function (slot0, slot1)
		slot0_1:sendNotification(slot0_0.NEXTSHIP, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.UPGRADE_STAR_DONE,
		BagProxy.ITEM_UPDATED,
		BayProxy.SHIP_REMOVED,
		PlayerProxy.UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(slot3)
	elseif slot2 == GAME.UPGRADE_STAR_DONE then
		slot0.contextData.materialShipIds = nil

		slot0.viewComponent:setShip(slot3.newShip)
		slot0.viewComponent:updateStagesScrollView()
		slot0:addSubLayers(Context.New({
			viewComponent = ShipBreakResultLayer,
			mediator = ShipBreakResultMediator,
			data = {
				newShip = slot3.newShip,
				oldShip = slot3.oldShip
			}
		}))
	elseif slot2 == BagProxy.ITEM_UPDATED then
		slot0.viewComponent:setItems(getProxy(BagProxy):getRawData())
	end
end

return slot0_0
