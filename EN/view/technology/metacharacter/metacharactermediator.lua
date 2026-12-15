local slot0_0
slot0_0 = class("MetaCharacterMediator", import("...base.ContextMediator"))
slot0_0.OPEN_PT_PREVIEW_LAYER = "MetaCharacterMediator:OPEN_PT_PREVIEW_LAYER"
slot0_0.OPEN_PT_GET_WAY_LAYER = "MetaCharacterMediator:OPEN_PT_GET_WAY_LAYER"
slot0_0.OPEN_INDEX_LAYER = "MetaCharacterMediator:OPEN_INDEX_LAYER"
slot0_0.ON_REPAIR = "MetaCharacterMediator:ON_REPAIR"
slot0_0.ON_ENERGY = "MetaCharacterMediator:ON_ENERGY"
slot0_0.ON_TACTICS = "MetaCharacterMediator:ON_TACTICS"
slot0_0.ON_SYN = "MetaCharacterMediator:ON_SYN"
slot0_0.ON_UNLOCK = "MetaCharacterMediator:ON_UNLOCK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_PT_PREVIEW_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = MetaPTAwardPreviewLayer,
			mediator = MetaPTAwardPreviewMediator,
			data = {
				metaProgressVO = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_PT_GET_WAY_LAYER, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = MetaPTGetPreviewLayer,
			mediator = MetaPTGetPreviewMediator,
			data = {}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_INDEX_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.ON_REPAIR, function (slot0, slot1, slot2)
		slot0_1:enbalePage(Context.New({
			viewComponent = MetaCharacterRepairLayer,
			mediator = MetaCharacterRepairMediator,
			data = {
				shipID = slot1,
				groupName = slot0_1.viewComponent:getGroupName()
			},
			onRemoved = function ()
				slot0_1.viewComponent:enterMenuPage(false)

				slot0_1.viewComponent.curPageIndex = nil

				slot0_1.viewComponent:resetToggleList()
				slot0_1.viewComponent:refreshBannerTF()
				slot0_1.viewComponent:updateRedPoints()
			end
		}), slot2)
	end)
	slot0_1:bind(slot0_0.ON_ENERGY, function (slot0, slot1, slot2)
		slot0_1.viewComponent.isMainOpenLayerTag = nil

		slot0_1:enbalePage(Context.New({
			viewComponent = MetaCharacterEnergyLayer,
			mediator = MetaCharacterEnergyMediator,
			data = {
				shipID = slot1,
				groupName = slot0_1.viewComponent:getGroupName(),
				isMainOpen = slot0_1.viewComponent.isMainOpenLayerTag and true or nil
			},
			onRemoved = function ()
				slot0_1.viewComponent:enterMenuPage(false)

				slot0_1.viewComponent.curPageIndex = nil

				slot0_1.viewComponent:resetToggleList()
				slot0_1.viewComponent:refreshBannerTF()
				slot0_1.viewComponent:updateRedPoints()
			end
		}), slot2)
	end)
	slot0_1:bind(slot0_0.ON_TACTICS, function (slot0, slot1, slot2)
		slot0_1.viewComponent.isMainOpenLayerTag = nil

		slot0_1:enbalePage(Context.New({
			viewComponent = MetaCharacterTacticsLayer,
			mediator = MetaCharacterTacticsMediator,
			data = {
				shipID = slot1,
				groupName = slot0_1.viewComponent:getGroupName(),
				isMainOpen = slot0_1.viewComponent.isMainOpenLayerTag and true or nil
			},
			onRemoved = function ()
				if slot0_1.contextData.isFromNavalMeta == true then
					slot0_1.viewComponent:closeView()

					slot0_1.contextData.isFromNavalMeta = nil
				else
					slot0_1.viewComponent:enterMenuPage(false)

					slot0_1.viewComponent.curPageIndex = nil

					slot0_1.viewComponent:resetToggleList()
					slot0_1.viewComponent:updateRedPoints()
				end
			end
		}), slot2)
	end)
	slot0_1:bind(slot0_0.ON_SYN, function (slot0, slot1, slot2)
		slot0_1.viewComponent.isMainOpenLayerTag = nil

		slot0_1:enbalePage(Context.New({
			viewComponent = MetaCharacterSynLayer,
			mediator = MetaCharacterSynMediator,
			data = {
				shipID = slot1,
				groupName = slot0_1.viewComponent:getGroupName(),
				isMainOpen = slot0_1.viewComponent.isMainOpenLayerTag and true or nil
			},
			onRemoved = function ()
				slot0_1.viewComponent:enterMenuPage(false)

				slot0_1.viewComponent.curPageIndex = nil

				slot0_1.viewComponent:resetToggleList()
				slot0_1.viewComponent:updateRedPoints()
			end
		}), slot2)
	end)
end

slot0_0.enbalePage = function(slot0, slot1, slot2)
	local slot4
	if slot2 then
		slot0:addSubLayers(slot1)
	else
		slot4 = getProxy(ContextProxy):getContextByMediator(slot1.mediator)

		if slot4 then
			slot0:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot4
			})
		end
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACT_NEW_PT_DONE,
		BayProxy.SHIP_ADDED,
		GAME.GET_META_PT_AWARD_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == BayProxy.SHIP_ADDED then
		slot4 = slot0_1.viewComponent:getCurMetaProgressVO()

		slot4:updateDataAfterAddShip()

		if slot4:isPassType() or slot4:isBuildType() then
			slot0_1.viewComponent:refreshBannerTF()
			slot0_1.viewComponent:updateMain()
		end
	elseif slot2 == GAME.GET_META_PT_AWARD_DONE then
		slot5 = slot0_1.viewComponent

		slot5:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
			if slot3_1.callback then
				slot3_1.callback()
			end

			slot0_1.viewComponent:refreshBannerTF()
			slot0_1.viewComponent:updateMain(true)
		end)
	end
end

return slot0_0
