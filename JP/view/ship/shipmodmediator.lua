local slot0_0
slot0_0 = class("ShipModMediator", import("..base.ContextMediator"))
slot0_0.ON_SELECT_MATERIAL_SHIPS = "ShipModMediator:ON_SELECT_MATERIAL_SHIPS"
slot0_0.ON_AUTO_SELECT_SHIP = "ShipModMediator:ON_AUTO_SELECT_SHIP"
slot0_0.MOD_SHIP = "ShipModMediator:MOD_SHIP"
slot0_0.ON_SKILL = "ShipModMediator:ON_SKILL"
slot0_0.LOADEND = "ShipModMediator:LOADEND"

slot0_0.register = function(slot0_1)
	local slot3, slot4, slot1_1
	slot1_1 = getProxy(BayProxy)
	slot3 = slot0_1.viewComponent

	slot3:setShipVOs(slot1_1:getRawData())

	slot4 = slot0_1.viewComponent

	slot4:setShip(slot1_1:getShipById(slot0_1.contextData.shipId))
	slot0_1:bind(slot0_0.ON_SELECT_MATERIAL_SHIPS, function (slot0)
		local slot1
		slot1 = pg.ShipFlagMgr.GetInstance():FilterShips(ShipStatus.FILTER_SHIPS_FLAGS_1)

		table.insert(slot1, 1, slot0_1.contextData.shipId)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			blockLock = true,
			destroyCheck = true,
			selectedMax = 12,
			leftTopInfo = i18n("word_equipment_intensify"),
			mode = DockyardScene.MODE_MOD,
			onShip = ShipStatus.canDestroyShip,
			ignoredIds = slot1,
			selectedIds = slot0_1.contextData.materialShipIds,
			onSelected = function (slot0)
				slot0_1.contextData.materialShipIds = slot0
			end,
			sortData = {
				Asc = true,
				sort = 1
			},
			hideTagFlags = ShipStatus.TAG_HIDE_DESTROY
		})
	end)
	slot0_1:bind(slot0_0.ON_AUTO_SELECT_SHIP, function (slot0)
		local slot1
		slot1 = slot1_1:getModRecommendShip(slot0_1.viewComponent.shipVO, slot0_1.contextData.materialShipIds or {})

		if #slot1 > 0 then
			slot0_1.contextData.materialShipIds = slot1

			slot0_1.viewComponent:initSelectedShips()
			slot0_1.viewComponent:initAttrs()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("without_selected_ship"))
		end
	end)
	slot0_1:bind(slot0_0.MOD_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.MOD_SHIP, {
			shipId = slot1,
			shipIds = slot0_1.contextData.materialShipIds
		})
	end)
	slot0_1:bind(slot0_0.ON_SKILL, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = SkillInfoMediator,
			viewComponent = SkillInfoLayer,
			data = {
				skillOnShip = slot2,
				skillId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.LOADEND, function (slot0, slot1)
		slot0_1:sendNotification(slot0_0.LOADEND, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.MOD_SHIP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot3, slot4
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.MOD_SHIP_DONE then
		slot0.contextData.materialShipIds = nil

		slot0.viewComponent:setShip(slot3.newShip)
		slot0.viewComponent:modAttrAnim(slot3.newShip, slot3.oldShip)
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_shipModLayer_modSuccess"))

		if table.getCount(slot3.equipments) > 0 then
			slot4 = {}

			for slot8, slot9 in pairs(slot3.equipments) do
				table.insert(slot4, slot9)
			end

			slot0:addSubLayers(Context.New({
				viewComponent = ResolveEquipmentLayer,
				mediator = ResolveEquipmentMediator,
				data = {
					Equipments = slot4
				}
			}))
		end
	end
end

return slot0_0
