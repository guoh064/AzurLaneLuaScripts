local slot0_0
slot0_0 = class("CourtYardMediator", import("..base.ContextMediator"))
slot0_0.SET_UP = "CourtYardMediator:SET_UP"
slot0_0.RENAME = "CourtYardMediator:RENAME"
slot0_0.FOLD = "CourtYardMediator:FOLD"
slot0_0.SWITCH = "CourtYardMediator:SWITCH"
slot0_0.GO_SHOP = "CourtYardMediator:GO_SHOP"
slot0_0.OPEN_DECORATION = "CourtYardMediator:OPEN_DECORATION"
slot0_0.SEL_TRAIN_SHIP = "CourtYardMediator:SEL_TRAIN_SHIP"
slot0_0.SEL_REST_SHIP = "CourtYardMediator:SEL_REST_SHIP"
slot0_0.GO_GRANARY = "CourtYardMediator:GO_GRANARY"
slot0_0.OPEN_ADD_EXP = "CourtYardMediator:OPEN_ADD_EXP"
slot0_0.CLOSE_ADD_EXP = "CourtYardMediator:CLOSE_ADD_EXP"
slot0_0.UN_LOCK_2FLOOR = "CourtYardMediator:UN_LOCK_2FLOOR"
slot0_0.GO_THEME_TEMPLATE = "CourtYardMediator:GO_THEME_TEMPLATE"
slot0_0.ON_ADD_VISITOR_SHIP = "CourtYardMediator:ON_ADD_VISITOR_SHIP"
slot0_0.ONE_KEY = "CourtYardMediator:ONE_KEY"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ONE_KEY, function (slot0)
		slot0_1:sendNotification(GAME.BACKYARD_ONE_KEY)
	end)
	slot0_1:bind(slot0_0.ON_ADD_VISITOR_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BACKYARD_GET_VISITOR_SHIP, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.GO_THEME_TEMPLATE, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BACKYARD_THEME_TEMPLATE)
	end)
	slot0_1:bind(slot0_0.UN_LOCK_2FLOOR, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.GO_GRANARY, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = BackyardFeedMediator,
			viewComponent = BackyardFeedLayer
		}))
	end)
	slot0_1:bind(slot0_0.SEL_TRAIN_SHIP, function (slot0)
		local slot1
		slot1 = _courtyard:GetController():GetMaxCntForShip()

		slot0_1:addSubLayers(Context.New({
			mediator = NewBackYardShipInfoMediator,
			viewComponent = NewBackYardShipInfoLayer,
			data = {
				type = DormShip.FLOOR_1,
				MaxRsetPos = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.SEL_REST_SHIP, function (slot0)
		local slot1
		slot1 = _courtyard:GetController():GetMaxCntForShip()

		slot0_1:addSubLayers(Context.New({
			mediator = NewBackYardShipInfoMediator,
			viewComponent = NewBackYardShipInfoLayer,
			data = {
				type = DormShip.FLOOR_2,
				MaxRsetPos = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.GO_SHOP, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = NewBackYardShopMediator,
			viewComponent = NewBackYardShopLayer,
			data = slot1 and {
				onDeattch = function ()
					slot0_1.viewComponent:emit(slot0_0.OPEN_DECORATION)
				end
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_DECORATION, function (slot0)
		_courtyard:GetController():EnterEditMode()
	end)
	slot0_1:bind(slot0_0.SWITCH, function (slot0, slot1)
		if getProxy(DormProxy).floor == slot1 then
			return
		end

		_courtyard:Dispose()

		_courtyard = nil

		gcAll()
		slot0_1.viewComponent:emit(slot0_0.SET_UP, slot1)
		slot0_1.viewComponent:SwitchFloorDone()
	end)
	slot0_1:bind(slot0_0.FOLD, function (slot0, slot1)
		slot0_1.viewComponent:FoldPanel(slot1)
	end)
	slot0_1:bind(slot0_0.RENAME, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BACKYARD_RENAME, slot1)
	end)
	slot0_1:bind(slot0_0.SET_UP, function (slot0, slot1)
		getProxy(DormProxy).floor = slot1
		slot0_1.contextData.floor = slot1
		_courtyard = CourtYardBridge.New(slot0_1:GenCourtYardData(slot1))
	end)
	slot0_1.viewComponent:SetDorm(slot0_1.contextData.dorm or getProxy(DormProxy):getRawData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		DormProxy.DORM_UPDATEED,
		DormProxy.INIMACY_AND_MONEY_ADD,
		DormProxy.SHIPS_EXP_ADDED,
		GAME.EXTEND_BACKYARD_AREA_DONE,
		GAME.BACKYARD_ADD_MONEY_DONE,
		GAME.BACKYARD_ADD_INTIMACY_DONE,
		GAME.BACKYARD_ONE_KEY_DONE,
		GAME.BACKYARD_SHIP_EXP_ADDED,
		GAME.OPEN_BACKYARD_SHOP,
		GAME.EXIT_SHIP_DONE,
		GAME.ADD_SHIP_DONE,
		GAME.LOAD_LAYERS,
		GAME.REMOVE_LAYERS,
		GAME.ON_APPLICATION_PAUSE,
		GAME.BUY_FURNITURE_DONE,
		GAME.ON_RECONNECTION,
		CourtYardEvent._EXTEND,
		CourtYardEvent._QUIT,
		CourtYardEvent._ENTER_MODE,
		CourtYardEvent._EXIT_MODE,
		CourtYardEvent._INITED,
		CourtYardEvent._NO_POS_TO_ADD_SHIP,
		CourtYardEvent._DRAG_ITEM,
		CourtYardEvent._DRAG_ITEM_END,
		CourtYardEvent._TOUCH_SHIP,
		CourtYardEvent._ADD_ITEM_FAILED,
		BackYardDecorationMediator.START_TAKE_THEME_PHOTO,
		BackYardDecorationMediator.END_TAKE_THEME_PHOTO
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = slot1:getType()

	if slot2 == DormProxy.SHIPS_EXP_ADDED then
		if slot0.contextData.OpenShop then
			return
		end

		if slot3.isTipSettle and not pg.NewGuideMgr.GetInstance():IsBusy() then
			slot0:SettleExp(slot3)
		elseif not slot0.isTipFood then
			slot0.viewComponent:ShowAddFoodTip()
		end

		slot0.isTipFood = true
	elseif slot2 == GAME.LOAD_LAYERS then
		-- Nothing
	elseif slot2 == GAME.REMOVE_LAYERS then
		if slot0.viewComponent.OnRemoveLayer then
			slot0.viewComponent:OnRemoveLayer(slot3)
		end
	elseif slot2 == CourtYardEvent._NO_POS_TO_ADD_SHIP then
		slot0:sendNotification(GAME.EXIT_SHIP, {
			shipId = slot3
		})
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_notPosition_shipExit"))
		slot0.viewComponent:UpdateDorm(getProxy(DormProxy):getRawData(), BackYardConst.DORM_UPDATE_TYPE_SHIP)
	elseif slot2 == CourtYardEvent._ADD_ITEM_FAILED then
		getProxy(DormProxy):getRawData():GetTheme(getProxy(DormProxy).floor):DeleteFurniture(slot3)
	end

	slot0:handleCourtyardNotification(slot2, slot3, slot4)
end

slot0_0.handleCourtyardNotification = function(slot0, slot1, slot2, slot3)
	local slot4
	if not _courtyard or not _courtyard:IsLoaed() then
		return
	end

	if slot1 == CourtYardEvent._QUIT then
		slot0.viewComponent:emit(BaseUI.ON_BACK)
	elseif slot1 == CourtYardEvent._INITED then
		slot0.viewComponent:OnCourtYardLoaded()
	elseif slot1 == GAME.LOAD_LAYERS then
		_courtyard:GetController():OnOpenLayerOrCloseLayer(true, slot2.context.mediator == NewBackYardShipInfoMediator)
	elseif slot1 == GAME.REMOVE_LAYERS then
		_courtyard:GetController():OnOpenLayerOrCloseLayer(false, slot2.context.mediator == NewBackYardShipInfoMediator)
	elseif slot1 == GAME.ON_APPLICATION_PAUSE and slot2 then
		_courtyard:GetController():OnApplicationPaused()
	end

	if slot0.contextData.mode == CourtYardConst.SYSTEM_VISIT then
		return
	end

	if slot1 == GAME.BACKYARD_ADD_MONEY_DONE then
		_courtyard:GetController():ClearShipCoin(slot2.id)
	elseif slot1 == GAME.EXIT_SHIP_DONE then
		_courtyard:GetController():ExitShip(slot2.id)
	elseif slot1 == GAME.BUY_FURNITURE_DONE then
		slot0.viewComponent:OnAddFurniture()
	elseif slot1 == GAME.ON_RECONNECTION then
		slot0.viewComponent:OnReconnection()
	elseif slot1 == GAME.ADD_SHIP_DONE then
		slot4 = getProxy(BayProxy):getShipById(slot2.id)

		if getProxy(DormProxy).floor == slot2.type then
			_courtyard:GetController():AddShip(slot4, 0, 0)
		end
	elseif slot1 == GAME.BACKYARD_ADD_INTIMACY_DONE then
		_courtyard:GetController():ClearShipIntimacy(slot2.id)
	elseif slot1 == GAME.BACKYARD_ONE_KEY_DONE then
		for slot7, slot8 in ipairs(slot2.shipIds) do
			_courtyard:GetController():ClearShipCoin(slot8.id)
			_courtyard:GetController():ClearShipIntimacy(slot8.id)
		end
	elseif slot1 == GAME.EXTEND_BACKYARD_AREA_DONE then
		_courtyard:GetController():LevelUp()
	elseif slot1 == DormProxy.INIMACY_AND_MONEY_ADD then
		_courtyard:GetController():UpdateShipCoinAndIntimacy(slot2.id, slot2.money, slot2.intimacy)
	elseif slot1 == GAME.BACKYARD_SHIP_EXP_ADDED then
		_courtyard:GetController():AddShipExp(slot2.id, slot2.exp)
	elseif slot1 == DormProxy.DORM_UPDATEED then
		slot0.viewComponent:UpdateDorm(getProxy(DormProxy):getRawData(), slot3)
	elseif slot1 == CourtYardEvent._ENTER_MODE then
		slot0:addSubLayers(Context.New({
			mediator = BackYardDecorationMediator,
			viewComponent = BackYardDecrationLayer
		}))
		slot0.viewComponent:OnEnterOrExitEdit(true)
	elseif slot1 == CourtYardEvent._EXIT_MODE then
		slot0.viewComponent:OnEnterOrExitEdit(false)
	elseif slot1 == GAME.OPEN_BACKYARD_SHOP then
		slot0.viewComponent:emit(slot0_0.GO_SHOP, true)
	elseif slot1 == CourtYardEvent._EXTEND then
		slot0:OnExtend()
	elseif slot1 == BackYardDecorationMediator.START_TAKE_THEME_PHOTO then
		GetOrAddComponent(slot0.viewComponent.mainTF, typeof(CanvasGroup)).alpha = 0

		_courtyard:GetController():OnTakeThemePhoto()
	elseif slot1 == BackYardDecorationMediator.END_TAKE_THEME_PHOTO then
		GetOrAddComponent(slot0.viewComponent.mainTF, typeof(CanvasGroup)).alpha = 1

		_courtyard:GetController():OnEndTakeThemePhoto()
	elseif slot1 == CourtYardEvent._DRAG_ITEM then
		slot0.viewComponent:BlockEvents()
	elseif slot1 == CourtYardEvent._DRAG_ITEM_END then
		slot0.viewComponent:UnBlockEvents()
	elseif slot1 == CourtYardEvent._TOUCH_SHIP then
		slot4 = getProxy(TaskProxy):GetBackYardInterActionTaskList()

		if slot4 and #slot4 > 0 then
			for slot8, slot9 in ipairs(slot4) do
				pg.m02:sendNotification(GAME.UPDATE_TASK_PROGRESS, {
					taskId = slot9.id
				})
			end
		end
	end
end

slot0_0.SettleExp = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot6
	if slot0_1.contextData.mode == CourtYardConst.SYSTEM_VISIT then
		return
	end

	slot3 = getProxy(DormProxy):getRawData()
	slot4 = getProxy(BayProxy)
	slot5 = slot3:GetFloorShipCnt(DormShip.FLOOR_1)
	slot6 = slot1_1.exp * slot5

	if slot5 ~= 0 and (slot6 ~= 0 or slot3.food ~= 0) then
		onNextTick(function ()
			slot0_1:addSubLayers(Context.New({
				mediator = BackYardSettlementMediator,
				viewComponent = BackYardSettlementLayer,
				data = {
					oldShips = slot1_1.oldShips,
					newShips = slot1_1.newShips,
					exp = slot1_1.exp,
					food = slot1_1.food,
					time = slot1_1.time
				}
			}))
		end)

		slot0_1.contextData.settleShipExp = true
	end
end

slot0_0.OnExtend = function(slot0_1)
	local slot3
	if getProxy(BagProxy):getItemCountById(ITEM_BACKYARD_AREA_EXTEND) <= 0 then
		local slot2_1
		slot2_1 = getProxy(DormProxy):getRawData():GetExpandId()
		slot3 = ShopConst.GetShopConfig(slot2_1)

		_BackyardMsgBoxMgr:Show({
			content = i18n("backyard_buyExtendItem_question", slot3.resource_num .. Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = slot3.resource_type
			}):getName()),
			onYes = function ()
				slot0_1:sendNotification(GAME.SHOPPING, {
					count = 1,
					id = slot2_1
				})
			end
		})

		return
	end

	slot0_1:sendNotification(GAME.USE_ITEM, {
		count = 1,
		id = ITEM_BACKYARD_AREA_EXTEND
	})
end

slot0_0.remove = function(slot0)
	if _courtyard then
		_courtyard:Dispose()

		_courtyard = nil
	end
end

slot0_0.GenCourtYardData = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.contextData.mode
	slot2 = slot2 or CourtYardConst.SYSTEM_DEFAULT
	slot3, slot4 = nil

	if slot2 == CourtYardConst.SYSTEM_VISIT then
		slot3 = slot0.contextData.dorm
		slot4 = CourtYardConst.STYLE_INNER
	elseif slot2 == CourtYardConst.SYSTEM_DEFAULT then
		slot3 = getProxy(DormProxy):getRawData()
		slot4 = CourtYardConst.STYLE_INNER
	elseif slot2 == CourtYardConst.SYSTEM_FEAST then
		slot3 = getProxy(FeastProxy):getRawData()
		slot4 = CourtYardConst.STYLE_FEAST
	elseif slot2 == CourtYardConst.SYSTEM_OUTSIDE then
		assert(false)

		slot4 = CourtYardConst.STYLE_OUTSIDE
	elseif slot2 == CourtYardConst.SYSTEM_EDIT_FEAST then
		slot3 = getProxy(DormProxy):getRawData()
		slot4 = CourtYardConst.STYLE_FEAST
	elseif slot2 == CourtYardConst.SYSTEM_REVERSE_PACMAN then
		slot3 = getProxy(ReversePacmanDormProxy):getRawData()
		slot4 = CourtYardConst.STYLE_REVERSE_PACMAN
	end

	slot5 = slot3:GetMapSize()

	if slot2 == CourtYardConst.SYSTEM_EDIT_FEAST then
		slot5 = getProxy(FeastProxy):getRawData():GetMapSize()
	end

	return {
		system = slot2,
		storeys = {
			[slot1] = {
				id = slot1,
				level = slot3.level,
				furnitures = slot3:GetPutFurnitureList(slot1),
				ships = slot3:GetBayShipOnFloor(slot1),
				popList = slot3:GetShipsMoneyAndIntimacy()
			}
		},
		storeyId = slot1,
		style = slot4,
		mapSize = slot5,
		name = slot0.viewComponent:getUIName(),
		core = pg.m02
	}
end

return slot0_0
