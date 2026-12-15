local slot0_0
slot0_0 = class("BackYardDecorationMediator", import("...base.ContextMediator"))
slot0_0.ADD_FURNITURE = "BackYardDecorationMediator:ADD_FURNITURE"
slot0_0.REMOVE_PAPER = "BackYardDecorationMediator:REMOVE_PAPER"
slot0_0.SAVE_ALL = "BackYardDecorationMediator:SAVE_ALL"
slot0_0.ClEAR_ALL = "BackYardDecorationMediator:ClEAR_ALL"
slot0_0.OPEN_SHOP = "BackYardDecorationMediator:OPEN_SHOP"
slot0_0.GET_CUSTOM_THEME = "BackYardDecorationMediator:GET_CUSTOM_THEME"
slot0_0.DELETE_THEME = "BackYardDecorationMediator:DELETE_THEME"
slot0_0.SAVE_THEME = "BackYardDecorationMediator:SAVE_THEME"
slot0_0.APPLY_THEME = "BackYardDecorationMediator:APPLY_THEME"
slot0_0.ADD_FURNITURES = "BackYardDecorationMediator:ADD_FURNITURES"
slot0_0.ON_SELECTED_FURNITRUE = "BackYardDecorationMediator:ON_SELECTED_FURNITRUE"
slot0_0.GET_CURR_FURNITURE = "BackYardDecorationMediator:GET_CURR_FURNITURE"
slot0_0.GET_OTHER_FURNITURE = "BackYardDecorationMediator:GET_OTHER_FURNITURE"
slot0_0.GET_ALL_FURNITURE = "BackYardDecorationMediator:GET_ALL_FURNITURE"
slot0_0.START_TAKE_THEME_PHOTO = "BackYardDecorationMediator:START_TAKE_THEME_PHOTO"
slot0_0.END_TAKE_THEME_PHOTO = "BackYardDecorationMediator:END_TAKE_THEME_PHOTO"
slot0_0.ON_SET_UP = "BackYardDecorationMediator:ON_SET_UP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SELECTED_FURNITRUE, function (slot0, slot1)
		_courtyard:GetController():SelectFurnitureByConfigId(slot1)
	end)
	slot0_1:bind(slot0_0.APPLY_THEME, function (slot0, slot1, slot2)
		local slot3, slot4
		slot3, slot4 = slot0_1:GetCanPutFurnitureForTheme(slot0_1.dorm, slot1)

		if slot2 then
			slot2(slot4, slot3)
		end
	end)
	slot0_1:bind(slot0_0.SAVE_THEME, function (slot0, slot1_2, slot2_2)
		local slot4_2, slot5_2, slot6_2, slot7_2
		if not slot0_1:AnyFurnitureInFloor(slot0_1.dorm, getProxy(DormProxy).floor) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_save_empty_theme"))

			return
		end

		slot4_2 = pg.UIMgr.GetInstance()

		slot4_2:LoadingOn()

		slot4_2 = BackYardBaseThemeTemplate.BuildId(slot1_2)
		slot5_2, slot6_2 = nil
		slot7_2 = pg.UIMgr.GetInstance().uiCamera
		slot7_2 = slot7_2:GetComponent(typeof(Camera))

		seriesAsync({
			function (slot0_3)
				local slot1
				slot1 = slot0_1

				slot1:sendNotification(slot0_0.START_TAKE_THEME_PHOTO)
				BackYardThemeTempalteUtil.TakePreview(slot7_2, function (slot0)
					slot5_2 = slot0

					slot0_3()
				end)
			end,
			function (slot0)
				onNextTick(slot0)
			end,
			function (slot0_3)
				BackYardThemeTempalteUtil.TakeIcon(slot7_2, function (slot0)
					slot6_2 = slot0

					slot0_3()
				end)
			end,
			function (slot0)
				slot0_1:sendNotification(slot0_0.END_TAKE_THEME_PHOTO)
				onNextTick(slot0)
			end,
			function (slot0)
				if not slot5_2 or not slot6_2 then
					return
				end

				BackYardThemeTempalteUtil.SavePhoto(slot4_2, slot5_2, slot6_2, slot0)
			end,
			function (slot0)
				onNextTick(slot0)
			end,
			function (slot0)
				local slot1, slot2, slot3
				slot1 = BackYardThemeTempalteUtil.GetMd5(slot4_2)
				slot2 = BackYardThemeTempalteUtil.GetIconMd5(slot4_2)
				slot3 = _courtyard:GetController():GetStoreyData()

				pg.UIMgr.GetInstance():LoadingOff()
				slot0_1:sendNotification(GAME.BACKYARD_SAVE_THEME_TEMPLATE, {
					id = slot1_2,
					name = slot2_2,
					furnitureputList = slot3,
					iconMd5 = slot2,
					imageMd5 = slot1
				})
				slot0()
			end
		})
	end)
	slot0_1:bind(slot0_0.DELETE_THEME, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BACKYARD_DELETE_THEME_TEMPLATE, {
			templateId = slot1
		})
	end)
	slot0_1:bind(slot0_0.GET_CUSTOM_THEME, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE, {
			type = BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM,
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_SHOP, function (slot0)
		_courtyard:GetController():SaveFurnitures()
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
		slot0_1:sendNotification(GAME.OPEN_BACKYARD_SHOP)
	end)
	slot0_1:bind(slot0_0.SAVE_ALL, function (slot0)
		_courtyard:GetController():SaveFurnitures()
	end)
	slot0_1:bind(slot0_0.ClEAR_ALL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ON_APPLY_SELF_THEME)
		_courtyard:GetController():ClearFurnitures()
	end)
	slot0_1:bind(slot0_0.ADD_FURNITURE, function (slot0, slot1, slot2)
		local slot4
		slot4 = _courtyard:GetController()

		slot4:AddFurniture({
			selected = true,
			id = slot0_1:GenUniqueID(slot0_1.dorm, slot1.configId),
			configId = slot1.configId,
			date = slot1.date
		})
		getProxy(DormProxy):getRawData():ClearNewFlagById(slot1.configId)

		slot4 = slot0_1.dorm:GetFurniture(slot1.configId)

		slot4:ClearNewFlag()
		slot0_1.viewComponent:UpdateFurnitrue(slot4)

		if slot2 then
			slot2()
		end
	end)
	slot0_1:bind(slot0_0.ADD_FURNITURES, function (slot0, slot1_2, slot2_2, slot3_2)
		local slot4, slot7, slot5_2, slot6_2
		slot4 = {}

		table.insert(slot4, function (slot0)
			slot0_1.viewComponent:emit(slot0_0.ClEAR_ALL)
			onNextTick(slot0)
		end)

		slot5_2 = function(slot0)
			local slot1
			slot1 = _courtyard:GetController()

			slot1:AddFurniture({
				id = slot0.id,
				configId = slot0.configId,
				parent = slot0.parent,
				position = slot0.position,
				dir = slot0.dir,
				date = slot0.date
			})
		end

		slot6_2 = math.ceil(#slot2_2 / 3)

		for slot10_2, slot11_2 in pairs(slot2_2) do
			assert(slot11_2.position)
			table.insert(slot4, function (slot0)
				slot5_2(slot11_2)

				if (slot10_2 - 1) % slot6_2 == 0 then
					onNextTick(slot0)
				else
					slot0()
				end
			end)
		end

		slot7 = pg.UIMgr.GetInstance()

		slot7:LoadingOn()
		seriesAsync(slot4, function ()
			if slot3_2 then
				slot3_2(slot2_2)
			end

			slot0_1:sendNotification(GAME.ON_APPLY_SELF_THEME_DONE, {
				id = slot1_2
			})
			pg.UIMgr.GetInstance():LoadingOff()
		end)
	end)
	slot0_1:bind(slot0_0.REMOVE_PAPER, function (slot0, slot1)
		_courtyard:GetController():RemovePaper(slot1.id)
	end)
	slot0_1:bind(slot0_0.ON_SET_UP, function (slot0)
		slot0_1:SetUp()
	end)
end

slot0_0.AnyFurnitureInFloor = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot1:GetThemeList()[slot2]

	if not slot4 then
		return false
	end

	return table.getCount(slot4:GetAllFurniture()) > 0
end

slot0_0.GetCanPutFurnitureForTheme = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = getProxy(DormProxy).floor
	slot4 = slot0:GetAllFloorFurnitures(slot1)
	slot6 = {}
	slot7 = false

	if slot2:IsOccupyed(slot4, slot3) then
		slot6 = slot2:GetUsableFurnituresForFloor(slot4, slot3)
		slot7 = false
	else
		for slot12, slot13 in pairs(slot2:GetAllFurniture()) do
			table.insert(slot6, slot13)
		end

		slot7 = true
	end

	slot6 = slot0:FilterOwnCount(slot6)

	table.sort(slot6, BackyardThemeFurniture._LoadWeight)

	return slot6, slot7
end

slot0_0.FilterOwnCount = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = {}
	slot3 = {}
	slot4 = {}
	slot5 = getProxy(DormProxy):getRawData()

	for slot9, slot10 in ipairs(slot1) do
		slot3[slot10.configId] = (slot3[slot10.configId] or 0) + 1

		if slot3[slot10.configId] <= slot5:GetOwnFurnitureCount(slot10.configId) then
			table.insert(slot2, slot10)
		else
			table.insert(slot4, slot10.id)
		end
	end

	for slot9, slot10 in ipairs(slot4) do
		for slot14, slot15 in ipairs(slot2) do
			if slot15.parent == slot10 then
				slot15.parent = 0
			end
		end
	end

	return slot2
end

slot0_0.GetAllFloorFurnitures = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot1:GetThemeList()) do
		for slot11, slot12 in pairs(slot7:GetAllFurniture()) do
			slot2[slot11] = slot12
		end
	end

	return slot2
end

slot0_0.GenUniqueID = function(slot0, slot1, slot2)
	local slot9
	slot3 = slot0:GetAllFloorFurnitures(slot1)

	for slot8 = 0, slot1:GetOwnFurnitureCount(slot2) - 1 do
		slot9 = BackyardThemeFurniture.GetUniqueId(slot2, slot8)

		if not slot3[slot9] then
			return slot9
		end
	end

	return BackyardThemeFurniture.GetUniqueId(slot2, 0)
end

slot0_0.SetUp = function(slot0_1)
	seriesAsync({
		function (slot0)
			local slot1
			slot1 = getProxy(DormProxy)
			slot0_1.dorm = slot1:getData()

			slot0_1.viewComponent:SetDorm(slot0_1.dorm)
			slot0_1.viewComponent:SetThemes(slot1:GetCustomThemeTemplates())
			onNextTick(slot0)
		end,
		function (slot0)
			if slot0_1.viewComponent.themes then
				slot0()

				return
			end

			slot0_1.viewComponent:emit(BackYardDecorationMediator.GET_CUSTOM_THEME, slot0)
		end
	}, function ()
		slot0_1.viewComponent:InitPages()
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		CourtYardEvent._SYN_FURNITURE,
		CourtYardEvent._EXIT_MODE,
		CourtYardEvent._FURNITURE_SELECTED,
		DormProxy.THEME_TEMPLATE_ADDED,
		DormProxy.THEME_TEMPLATE_DELTETED,
		GAME.BACKYARD_GET_THEME_TEMPLATE_DONE,
		GAME.ON_APPLY_SELF_THEME,
		GAME.ON_APPLY_SELF_THEME_DONE,
		CourtYardEvent._DRAG_ITEM,
		CourtYardEvent._DRAG_ITEM_END,
		slot0_0.START_TAKE_THEME_PHOTO,
		slot0_0.END_TAKE_THEME_PHOTO
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot13
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == CourtYardEvent._SYN_FURNITURE then
		slot5 = slot3[2]
		slot6 = getProxy(DormProxy).floor
		slot7 = slot0.dorm:GetTheme(slot6)

		for slot11, slot12 in ipairs(slot3[1]) do
			slot13 = slot7:GetFurniture(slot12.id)

			if slot13 then
				slot13:UpdatePosition(slot12.position)
				slot13:UpdateDir(slot12.dir)
				slot13:UpdateParent(slot12.parent)
				slot13:UpdateChildList(slot12.child)
				slot13:UpdateFloor(slot6)
			else
				slot13 = slot7:AddFurniture(slot12, slot6)
			end

			slot0.viewComponent:UpdateDorm(slot0.dorm)
			slot0.viewComponent:UpdateFurnitrue(slot0.dorm:GetFurniture(slot12.configId))
		end

		for slot11, slot12 in ipairs(slot5) do
			slot13 = slot7:GetFurniture(slot12)

			slot7:DeleteFurniture(slot12)

			if slot13 then
				slot0.viewComponent:UpdateDorm(slot0.dorm)
				slot0.viewComponent:UpdateFurnitrue(slot0.dorm:GetFurniture(slot13.configId))
			end
		end
	elseif slot2 == DormProxy.THEME_TEMPLATE_ADDED then
		slot0.viewComponent:CustomThemeAdded(slot3.template)
	elseif slot2 == DormProxy.THEME_TEMPLATE_DELTETED then
		slot0.viewComponent:CustomThemeDeleted(slot3.templateId)
	elseif slot2 == GAME.BACKYARD_GET_THEME_TEMPLATE_DONE then
		slot0.viewComponent:SetThemes(getProxy(DormProxy):GetCustomThemeTemplates())
	elseif slot2 == GAME.ON_APPLY_SELF_THEME then
		slot0.viewComponent:OnApplyThemeBefore()
	elseif slot2 == GAME.ON_APPLY_SELF_THEME_DONE then
		slot0.viewComponent:OnApplyThemeAfter(slot3.id)
	elseif slot2 == CourtYardEvent._EXIT_MODE then
		slot0.viewComponent:emit(BaseUI.ON_CLOSE)
	elseif slot2 == CourtYardEvent._DRAG_ITEM then
		GetOrAddComponent(slot0.viewComponent._tf, typeof(CanvasGroup)).blocksRaycasts = false
	elseif slot2 == CourtYardEvent._DRAG_ITEM_END then
		GetOrAddComponent(slot0.viewComponent._tf, typeof(CanvasGroup)).blocksRaycasts = true
	elseif slot2 == slot0_0.START_TAKE_THEME_PHOTO then
		GetOrAddComponent(slot0.viewComponent._tf, typeof(CanvasGroup)).alpha = 0
	elseif slot2 == slot0_0.END_TAKE_THEME_PHOTO then
		GetOrAddComponent(slot0.viewComponent._tf, typeof(CanvasGroup)).alpha = 1
	elseif slot2 == CourtYardEvent._FURNITURE_SELECTED then
		slot0.viewComponent:emit(BackYardDecrationLayer.INNER_SELECTED_FURNITRUE, slot3)
	end
end

return slot0_0
