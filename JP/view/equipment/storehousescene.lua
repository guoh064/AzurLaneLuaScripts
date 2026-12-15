local slot1, slot0_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = class("StoreHouseScene", import("view.base.BaseUI"))
slot1 = 1
slot2_0 = 0
slot3_0 = 1
slot4_0 = 2
slot5_0 = 1
slot6_0 = 2
slot7_0 = 3

slot0_0.getResource = function(slot0)
	return table.insertto({
		"ui/share/index_atlas",
		"ui/storehouseui",
		"ui/equipmentui_atlas",
		"ui/recordablesearchbarui",
		"ui/iconcolorful"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "StoreHouseUI"
end

slot0_0.setEquipments = function(slot0, slot1)
	slot0.equipmentVOs = slot1

	slot0:setEquipmentByIds(slot1)
end

slot0_0.setEquipmentByIds = function(slot0, slot1)
	slot0.equipmentVOByIds = {}

	for slot5, slot6 in pairs(slot1) do
		if not slot6.isSkin then
			slot0.equipmentVOByIds[slot6.id] = slot6
		end
	end
end

slot8_0 = require("view.equipment.EquipmentSortCfg")
slot9_0 = require("view.equipment.SpWeaponSortCfg")

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1.filterEquipWaitting = 0
	slot1 = slot0_1.contextData
	slot0_1.topItems = slot0_1._tf:Find("topItems")
	slot0_1.equipmentView = slot0_1._tf:Find("adapt/equipment_scrollview")
	slot0_1.blurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1.topPanel = slot0_1.blurPanel:Find("adapt/top")
	slot0_1.indexBtn = slot0_1.topPanel:Find("buttons/index_button")
	slot0_1.sortBtn = slot0_1.topPanel:Find("buttons/sort_button")
	slot0_1.sortPanel = slot0_1.topItems:Find("sort")
	slot0_1.sortPanelTG = slot0_1.sortPanel:GetComponent("ToggleGroup")
	slot0_1.sortPanelTG.allowSwitchOff = true
	slot0_1.sortContain = slot0_1.sortPanel:Find("adapt/mask/panel")
	slot0_1.sortTpl = slot0_1.sortContain:Find("tpl")

	setActive(slot0_1.sortTpl, false)

	slot0_1.equipSkinFilteBtn = slot0_1.topPanel:Find("buttons/EquipSkinFilteBtn")
	slot0_1.searchBar = RecordableSearchBar.New(RecordableSearchBar.CreateData({
		enabledFlag = false,
		holder = i18n("search_equipment"),
		onInputChanged = function ()
			slot0_1:filterEquipment()
		end,
		key = slot0_1.__cname,
		parent = slot0_1.topPanel:Find("buttons"),
		expand_parent = slot0_1.blurPanel:Find("adapt"),
		anchoredPosition = Vector3(-1305, slot0_1.topPanel.sizeDelta.y * -0.5, 0)
	}))
	slot0_1.itemView = slot0_1._tf:Find("adapt/item_scrollview")
	slot2 = nil
	slot3 = getProxy(SettingsProxy)
	slot2 = (NotchAdapt.CheckNotchRatio == 2 or not slot3:CheckLargeScreen()) and slot0_1.itemView.rect.width > 2000 or NotchAdapt.CheckNotchRatio >= 2
	slot0_1.equipmentView:Find("equipment_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = slot2 and 8 or 7
	slot0_1.itemView:Find("item_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = slot2 and 8 or 7
	slot0_1.decBtn = findTF(slot0_1.topPanel, "buttons/dec_btn")
	slot0_1.sortImgAsc = findTF(slot0_1.decBtn, "asc")
	slot0_1.sortImgDec = findTF(slot0_1.decBtn, "desc")
	slot0_1.equipmentToggle = slot0_1._tf:Find("blur_panel/adapt/left_length/frame/toggle_root")

	setActive(slot0_1.equipmentToggle, false)

	slot0_1.filterBusyToggle = slot0_1._tf:Find("blur_panel/adapt/left_length/frame/toggle_equip")

	setActive(slot0_1.filterBusyToggle, false)

	slot0_1.designTabRoot = slot0_1._tf:Find("blur_panel/adapt/left_length/frame/toggle_design")

	setActive(slot0_1.designTabRoot, false)

	slot0_1.designTabs = CustomIndexLayer.Clone2Full(slot0_1.designTabRoot, 3)
	slot0_1.bottomBack = slot0_1.topItems:Find("adapt/bottom_back")
	slot0_1.bottomPanel = slot0_1.bottomBack:Find("types")
	slot0_1.materialToggle = slot0_1.bottomPanel:Find("material")
	slot0_1.weaponToggle = slot0_1.bottomPanel:Find("weapon")
	slot0_1.designToggle = slot0_1.bottomPanel:Find("design")
	slot0_1.capacityTF = slot0_1.bottomBack:Find("bottom_left/tip/capcity/Text")
	slot0_1.tipTF = slot0_1.bottomBack:Find("bottom_left/tip")
	slot0_1.tip = slot0_1.tipTF:Find("label")
	slot0_1.helpBtn = slot0_1.topItems:Find("adapt/help_btn")

	setActive(slot0_1.helpBtn, true)

	slot0_1.backBtn = slot0_1._tf:Find("blur_panel/adapt/top/back_btn")
	slot0_1.selectedMin = defaultValue(slot1.selectedMin, 1)
	slot0_1.selectedMax = defaultValue(slot1.selectedMax, pg.gameset.equip_select_limit.key_value or 0)
	slot0_1.selectedIds = Clone(slot1.selectedIds or {})
	slot0_1.checkEquipment = slot1.onEquipment or function (slot0, slot1, slot2)
		return true
	end
	slot0_1.onSelected = slot1.onSelected or function ()
		warning("not implemented.")
	end
	slot0_1.BatchDisposeBtn = slot0_1.bottomPanel:Find("dispos")

	if not slot0_1.BatchDisposeBtn then
		slot0_1.BatchDisposeBtn = slot0_1.bottomBack:Find("dispos")
	end

	slot0_1.selectPanel = slot0_1.topItems:Find("adapt/select_panel")

	setActive(slot0_1.selectPanel, true)
	setAnchoredPosition(slot0_1.selectPanel, {
		y = -124
	})

	slot0_1.selectTransformPanel = slot0_1.topItems:Find("adapt/select_transform_panel")

	setActive(slot0_1.selectTransformPanel, false)

	slot0_1.listEmptyTF = slot0_1._tf:Find("adapt/empty")

	setActive(slot0_1.listEmptyTF, false)

	slot0_1.listEmptyTxt = slot0_1.listEmptyTF:Find("Text")
	slot0_1.destroyConfirmView = DestroyConfirmView.New(slot0_1.topItems, slot0_1.event)
	slot0_1.assignedItemView = AssignedItemView.New(slot0_1.topItems, slot0_1.event)
	slot0_1.blueprintAssignedItemView = BlueprintAssignedItemView.New(slot0_1.topItems, slot0_1.event)
	slot0_1.equipDestroyConfirmWindow = EquipDestoryConfirmWindow.New(slot0_1.topItems, slot0_1.event)
	slot0_1.isEquipingOn = false
	slot0_1.msgBox = SelectSkinMsgbox.New(slot0_1._tf, slot0_1.event)
end

slot0_0.setEquipment = function(slot0, slot1)
	local slot2
	slot2 = #slot0.equipmentVOs + 1

	for slot6, slot7 in ipairs(slot0.equipmentVOs) do
		if not slot7.shipId and slot7.id == slot1.id then
			slot2 = slot6

			break
		end
	end

	if slot1.count > 0 then
		slot0.equipmentVOs[slot2] = slot1
		slot0.equipmentVOByIds[slot1.id] = slot1
	else
		table.remove(slot0.equipmentVOs, slot2)

		slot0.equipmentVOByIds[slot1.id] = nil
	end
end

slot0_0.setEquipmentUpdate = function(slot0)
	if slot0.contextData.warp == StoreHouseConst.WARP_TO_WEAPON then
		slot0:filterEquipment()
		slot0:updateCapacity()
	end
end

slot0_0.addShipEquipment = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.equipmentVOs) do
		if EquipmentProxy.SameEquip(slot6, slot1) then
			slot0.equipmentVOs[slot5] = slot1

			return
		end
	end

	table.insert(slot0.equipmentVOs, slot1)
end

slot0_0.removeShipEquipment = function(slot0, slot1)
	for slot5 = #slot0.equipmentVOs, 1, -1 do
		if EquipmentProxy.SameEquip(slot0.equipmentVOs[slot5], slot1) then
			table.remove(slot0.equipmentVOs, slot5)
		end
	end
end

slot0_0.setEquipmentSkin = function(slot0, slot1)
	slot2 = true

	for slot6, slot7 in pairs(slot0.equipmentVOs) do
		if slot7.id == slot1.id and slot7.isSkin then
			slot0.equipmentVOs[slot6] = {
				isSkin = true,
				id = slot1.id,
				count = slot1.count
			}
			slot2 = false
		end
	end

	if slot2 then
		table.insert(slot0.equipmentVOs, {
			isSkin = true,
			id = slot1.id,
			count = slot1.count
		})
	end
end

slot0_0.setEquipmentSkinUpdate = function(slot0)
	if slot0.contextData.warp == StoreHouseConst.WARP_TO_WEAPON then
		slot0:filterEquipment()
		slot0:updateCapacity()
	end
end

slot0_0.SetSpWeapons = function(slot0, slot1)
	slot0.spweaponVOs = slot1
end

slot0_0.SetSpWeaponUpdate = function(slot0)
	if slot0.contextData.warp == StoreHouseConst.WARP_TO_WEAPON and slot0.page == slot4_0 then
		slot0:filterEquipment()
		slot0:UpdateSpweaponCapacity()
	elseif slot0.contextData.warp == StoreHouseConst.WARP_TO_DESIGN and slot0.contextData.designPage == slot6_0 then
		slot0:UpdateSpweaponCapacity()
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	setText(slot0_1.selectPanel:Find("tip"), i18n("equipment_select_device_destroy_tip"))
	setActive(slot0_1.topItems:Find("adapt/stamp"), getProxy(TaskProxy):mingshiTouchFlagEnabled())
	onButton(slot0_1, slot0_1.topItems:Find("adapt/stamp"), function ()
		getProxy(TaskProxy):dealMingshiTouchFlag(2)
	end, SFX_CONFIRM)
	slot0_1:InitEasterEgg()
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0, slot1
		slot0 = nil

		if slot0_1.contextData.warp == StoreHouseConst.WARP_TO_WEAPON then
			if slot0_1.page == slot2_0 then
				slot0 = pg.gametip.help_equipment.tip
			elseif slot0_1.page == slot3_0 then
				slot0 = pg.gametip.help_equipment_skin.tip
			elseif slot0_1.page == slot4_0 then
				slot0 = pg.gametip.spweapon_help_storage.tip
			end
		elseif slot0_1.contextData.warp == StoreHouseConst.WARP_TO_DESIGN then
			if slot0_1.contextData.designPage == slot5_0 then
				slot0 = pg.gametip.help_equipment.tip
			elseif slot0_1.contextData.designPage == slot6_0 then
				slot0 = pg.gametip.spweapon_help_storage.tip
			end
		end

		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0
		})
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.equipmentToggle:Find("equipment"), function (slot0)
		if slot0 then
			slot0_1.page = slot2_0

			slot0_1:SwitchEquipmentType(slot2_0)
			slot0_1:UpdateWeaponWrapButtons()
			slot0_1:filterEquipment()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.equipmentToggle:Find("skin"), function (slot0)
		if slot0 then
			slot0_1.page = slot3_0

			slot0_1:SwitchEquipmentType(slot3_0)
			slot0_1:UpdateWeaponWrapButtons()
			slot0_1:filterEquipment()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.equipmentToggle:Find("spweapon"), function (slot0)
		if slot0 then
			slot0_1.page = slot4_0

			slot0_1:SwitchEquipmentType(slot4_0)
			slot0_1:UpdateWeaponWrapButtons()
			slot0_1:filterEquipment()
		end
	end, SFX_PANEL)
	setActive(slot0_1.equipmentToggle:Find("spweapon"), not LOCK_SP_WEAPON)
	onToggle(slot0_1, slot0_1.designTabs[slot5_0], function (slot0)
		if slot0 then
			slot0_1.contextData.designPage = slot5_0

			slot0_1:emit(EquipmentMediator.OPEN_DESIGN)
			slot0_1:updateCapacity()
			setActive(slot0_1.tip, false)
			setActive(slot0_1.listEmptyTF, false)
		else
			slot0_1:emit(EquipmentMediator.CLOSE_DESIGN_LAYER)
		end

		setActive(slot0_1.designTabs[slot7_0], slot0)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.designTabs[slot6_0], function (slot0)
		if slot0 then
			slot0_1.contextData.designPage = slot6_0

			slot0_1:emit(EquipmentMediator.OPEN_SPWEAPON_DESIGN)
			slot0_1:UpdateSpweaponCapacity()
			setActive(slot0_1.tip, false)
			setActive(slot0_1.listEmptyTF, false)
		else
			slot0_1:emit(EquipmentMediator.CLOSE_SPWEAPON_DESIGN_LAYER)
		end
	end, SFX_PANEL)
	setActive(slot0_1.designTabs[slot7_0], slot0_1.contextData.designPage == slot5_0)

	slot0_1.isShowAllDesign = false

	onToggle(slot0_1, slot0_1.designTabs[slot7_0], function (slot0)
		slot0_1.isShowAllDesign = slot0

		slot0_1:emit(EquipmentMediator.DESIGN_FILTER_CHANGED, slot0_1.isShowAllDesign)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1.mode == StoreHouseConst.DESTROY then
			triggerButton(slot0_1.BatchDisposeBtn)

			return
		end

		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.sortBtn, function (slot0)
		if slot0 then
			slot0_1:OverlayPanel(slot0_1.sortPanel)
			setActive(slot0_1.sortPanel, true)
			onNextTick(function ()
				slot0_1.sortPanelTG.allowSwitchOff = false
			end)
		else
			slot0_1:UnOverlayPanel(slot0_1.sortPanel, slot0_1.topItems)
			setActive(slot0_1.sortPanel, false)

			slot0_1.sortPanelTG.allowSwitchOff = true
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sortPanel, function ()
		triggerToggle(slot0_1.sortBtn, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(EquipmentMediator.OPEN_EQUIPMENT_INDEX, switch(slot0_1.page, {
			[slot2_0] = function ()
				return setmetatable({
					indexDatas = Clone(slot0_1.contextData.indexDatas),
					callback = function (slot0)
						slot0_1.contextData.indexDatas.typeIndex = slot0.typeIndex
						slot0_1.contextData.indexDatas.equipPropertyIndex = slot0.equipPropertyIndex
						slot0_1.contextData.indexDatas.equipPropertyIndex2 = slot0.equipPropertyIndex2
						slot0_1.contextData.indexDatas.equipAmmoIndex1 = slot0.equipAmmoIndex1
						slot0_1.contextData.indexDatas.equipAmmoIndex2 = slot0.equipAmmoIndex2
						slot0_1.contextData.indexDatas.equipCampIndex = slot0.equipCampIndex
						slot0_1.contextData.indexDatas.rarityIndex = slot0.rarityIndex
						slot0_1.contextData.indexDatas.extraIndex = slot0.extraIndex

						if slot0_1.filterBusyToggle:GetComponent(typeof(Toggle)) then
							if bit.band(slot0.extraIndex, IndexConst.EquipmentExtraEquiping) > 0 then
								slot0_1:SetShowBusyFlag(true)
							end

							triggerToggle(slot0_1.filterBusyToggle, slot0_1:GetShowBusyFlag())
						else
							slot0_1:filterEquipment()
						end
					end
				}, {
					__index = StoreHouseConst.EQUIPMENT_INDEX_COMMON
				})
			end,
			[slot4_0] = function ()
				return setmetatable({
					indexDatas = Clone(slot0_1.contextData.spweaponIndexDatas),
					callback = function (slot0)
						slot0_1.contextData.spweaponIndexDatas.typeIndex = slot0.typeIndex
						slot0_1.contextData.spweaponIndexDatas.rarityIndex = slot0.rarityIndex

						slot0_1:filterEquipment()
					end
				}, {
					__index = StoreHouseConst.SPWEAPON_INDEX_COMMON
				})
			end
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.equipSkinFilteBtn, function ()
		local slot0
		slot0 = {
			display = {
				equipSkinIndex = IndexConst.FlagRange2Bits(IndexConst.EquipSkinIndexAll, IndexConst.EquipSkinIndexAux),
				equipSkinTheme = IndexConst.FlagRange2Str(IndexConst.EquipSkinThemeAll, IndexConst.EquipSkinThemeEnd)
			},
			equipSkinSort = slot0_1.equipSkinSort or IndexConst.EquipSkinSortType,
			equipSkinIndex = slot0_1.equipSkinIndex or IndexConst.Flags2Bits({
				IndexConst.EquipSkinIndexAll
			}),
			equipSkinTheme = slot0_1.equipSkinTheme or IndexConst.Flags2Str({
				IndexConst.EquipSkinThemeAll
			}),
			callback = function (slot0)
				slot0_1.equipSkinSort = slot0.equipSkinSort
				slot0_1.equipSkinIndex = slot0.equipSkinIndex
				slot0_1.equipSkinTheme = slot0.equipSkinTheme

				slot0_1:filterEquipment()
			end
		}

		slot0_1:emit(EquipmentMediator.OPEN_EQUIPSKIN_INDEX_LAYER, slot0)
	end, SFX_PANEL)

	slot0_1.equipmetItems = {}
	slot0_1.itemCards = {}

	slot0_1:initItems()
	slot0_1:initEquipments()

	slot0_1.asc = slot0_1.contextData.asc or false
	slot0_1.contextData.sortData = slot0_1.contextData.sortData or slot8_0.sort[1]
	slot0_1.contextData.indexDatas = slot0_1.contextData.indexDatas or {}
	slot0_1.contextData.spweaponIndexDatas = slot0_1.contextData.spweaponIndexDatas or {}
	slot0_1.contextData.spweaponSortData = slot0_1.contextData.spweaponSortData or slot9_0.sort[1]

	slot0_1:initSort()
	setActive(slot0_1.itemView, false)
	setActive(slot0_1.equipmentView, false)
	onToggle(slot0_1, slot0_1.materialToggle, function (slot0)
		slot0_1.inMaterial = slot0

		if slot0 then
			if slot0_1.contextData.warp ~= StoreHouseConst.WARP_TO_MATERIAL then
				slot0_1.contextData.warp = StoreHouseConst.WARP_TO_MATERIAL

				setText(slot0_1.tip, i18n("equipment_select_materials_tip"))
				setActive(slot0_1.capacityTF.parent, false)
				setActive(slot0_1.tip, true)
				slot0_1:sortItems()
				slot0_1:ShowEasterEgg()
			end
		else
			slot0_1:HideEasterEgg()
		end

		setActive(slot0_1.helpBtn, not slot0)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.weaponToggle, function (slot0)
		if slot0 then
			if slot0_1.contextData.warp ~= StoreHouseConst.WARP_TO_WEAPON then
				slot0_1.contextData.warp = StoreHouseConst.WARP_TO_WEAPON

				setActive(slot0_1.tip, false)
				setActive(slot0_1.capacityTF.parent, true)

				if slot0_1.page == slot3_0 then
					triggerToggle(slot0_1.equipmentToggle:Find("skin"), true)
				elseif slot0_1.page == slot4_0 then
					triggerToggle(slot0_1.equipmentToggle:Find("spweapon"), true)
				else
					triggerToggle(slot0_1.equipmentToggle:Find("equipment"), true)
				end
			end
		else
			setActive(slot0_1.BatchDisposeBtn, false)
			setActive(slot0_1.filterBusyToggle, false)
			setActive(slot0_1.equipmentToggle, false)
		end

		slot0_1.searchBar:EnableOrDisable(slot0)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.designToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.warp = StoreHouseConst.WARP_TO_DESIGN

			triggerToggle(slot0_1.designTabs[slot0_1.contextData.designPage or slot5_0], true)
			setActive(slot0_1.capacityTF.parent, true)
		else
			slot0_1:emit(EquipmentMediator.CLOSE_DESIGN_LAYER)
			slot0_1:emit(EquipmentMediator.CLOSE_SPWEAPON_DESIGN_LAYER)
		end

		setActive(slot0_1.designTabRoot, slot0 and not LOCK_SP_WEAPON)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.filterBusyToggle, function (slot0)
		slot0_1:SetShowBusyFlag(slot0)
		slot0_1:filterEquipment()
	end, SFX_PANEL)

	slot0_1.filterEquipWaitting = slot0_1.filterEquipWaitting + 1

	triggerToggle(slot0_1.filterBusyToggle, slot0_1.shipVO)
	onButton(slot0_1, slot0_1.BatchDisposeBtn, function ()
		if slot0_1.mode == StoreHouseConst.DESTROY then
			slot0_1.mode = StoreHouseConst.OVERVIEW
			slot0_1.asc = slot0_1.lastasc
			slot0_1.lastasc = nil
			slot0_1.filterImportance = nil

			shiftPanel(slot0_1.bottomBack, nil, 0, nil, 0, true, true)
			shiftPanel(slot0_1.selectPanel, nil, -124, nil, 0, true, true)
			slot0_1:filterEquipment()
		else
			slot0_1.mode = StoreHouseConst.DESTROY
			slot0_1.lastasc = slot0_1.asc
			slot0_1.filterImportance = true
			slot0_1.asc = true

			shiftPanel(slot0_1.bottomBack, nil, -124, nil, 0, true, true)
			shiftPanel(slot0_1.selectPanel, nil, 0, nil, 0, true, true)

			slot0_1.contextData.asc = slot0_1.asc
			slot0_1.contextData.sortData = slot8_0.sort[1]

			slot0_1:filterEquipment()
		end

		slot0_1:UpdateWeaponWrapButtons()
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1.selectPanel, "cancel_button"), function ()
		slot0_1:unselecteAllEquips()
		triggerButton(slot0_1.BatchDisposeBtn)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.selectPanel, "confirm_button"), function ()
		local slot0
		slot0 = {}

		if underscore.any(slot0_1.selectedIds, function (slot0)
			local slot1
			slot1 = slot0_1.equipmentVOByIds[slot0[1]]

			return slot1:getConfig("rarity") >= 4 or slot1:getConfig("level") > 1
		end) then
			table.insert(slot0, function (slot0)
				slot0_1.equipDestroyConfirmWindow:Load()
				slot0_1.equipDestroyConfirmWindow:ActionInvoke("Show", underscore.map(slot0_1.selectedIds, function (slot0)
					return setmetatable({
						count = slot0[2]
					}, {
						__index = slot0_1.equipmentVOByIds[slot0[1]]
					})
				end), slot0)
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1.destroyConfirmView:Load()
			slot0_1.destroyConfirmView:ActionInvoke("Show")
			slot0_1.destroyConfirmView:ActionInvoke("DisplayDestroyBonus", slot0_1.selectedIds)
			slot0_1.destroyConfirmView:ActionInvoke("SetConfirmBtnCB", function ()
				slot0_1:unselecteAllEquips()
			end)
		end)
	end, SFX_CONFIRM)
	slot0_1:OverlayPanel(slot0_1.blurPanel)
	slot0_1:PlayUIAnimation(slot0_1.blurPanel, "enter")
	slot0_1:OverlayPanel(slot0_1.topItems)

	slot1 = slot0_1.contextData.warp
	slot1 = slot1 or StoreHouseConst.WARP_TO_MATERIAL
	slot2 = slot0_1.contextData.mode
	slot2 = slot2 or StoreHouseConst.OVERVIEW
	slot0_1.contextData.warp = nil
	slot0_1.contextData.mode = nil
	slot0_1.mode = slot0_1.mode or StoreHouseConst.OVERVIEW

	if slot1 == StoreHouseConst.WARP_TO_DESIGN then
		triggerToggle(slot0_1.designToggle, true)
	elseif slot1 == StoreHouseConst.WARP_TO_MATERIAL then
		triggerToggle(slot0_1.materialToggle, true)
	elseif slot1 == StoreHouseConst.WARP_TO_WEAPON then
		if slot2 == StoreHouseConst.DESTROY then
			slot0_1.filterEquipWaitting = slot0_1.filterEquipWaitting + 1

			triggerToggle(slot0_1.weaponToggle, true)
			triggerButton(slot0_1.BatchDisposeBtn)
		else
			if slot2 == StoreHouseConst.SKIN then
				slot0_1.page = slot3_0
			elseif slot2 == StoreHouseConst.SPWEAPON then
				slot0_1.page = slot4_0
			else
				slot0_1.page = slot2_0
			end

			triggerToggle(slot0_1.weaponToggle, true)
		end
	end

	slot0_1.bulinTip = AprilFoolBulinSubView.ShowAprilFoolBulin(slot0_1, slot0_1.topItems)
end

slot0_0.isDefaultStatus = function(slot0_1)
	return underscore(slot0_1.contextData.indexDatas):chain():keys():all(function (slot0)
		return slot0_1.contextData.indexDatas[slot0] == StoreHouseConst.EQUIPMENT_INDEX_COMMON.customPanels[slot0].options[1]
	end):value()
end

slot0_0.isDefaultSpWeaponIndexData = function(slot0_1)
	return underscore(slot0_1.contextData.spweaponIndexDatas):chain():keys():all(function (slot0)
		return slot0_1.contextData.spweaponIndexDatas[slot0] == StoreHouseConst.SPWEAPON_INDEX_COMMON.customPanels[slot0].options[1]
	end):value()
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if isActive(slot0.sortPanel) then
		triggerButton(slot0.sortPanel)
	elseif slot0.destroyConfirmView:isShowing() then
		slot0.destroyConfirmView:Hide()
	elseif slot0.assignedItemView:isShowing() then
		slot0.assignedItemView:Hide()
	elseif slot0.blueprintAssignedItemView:isShowing() then
		slot0.blueprintAssignedItemView:Hide()
	elseif slot0.equipDestroyConfirmWindow:isShowing() then
		slot0.equipDestroyConfirmWindow:Hide()
	else
		triggerButton(slot0.backBtn)
	end
end

slot0_0.updateCapacity = function(slot0)
	if slot0.contextData.warp == StoreHouseConst.WARP_TO_MATERIAL then
		return
	end

	setText(slot0.tip, "")
	setText(slot0.capacityTF, slot0.capacity .. "/" .. slot0.player:getMaxEquipmentBag())
end

slot0_0.setCapacity = function(slot0, slot1)
	slot0.capacity = slot1
end

slot0_0.UpdateSpweaponCapacity = function(slot0)
	slot1 = getProxy(EquipmentProxy)

	setText(slot0.capacityTF, slot1:GetSpWeaponCount() .. "/" .. slot1:GetSpWeaponCapacity())
end

slot0_0.setShip = function(slot0, slot1)
	slot0.shipVO = slot1

	setActive(slot0.bottomPanel, not tobool(slot1))
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	if slot0.contextData.warp == StoreHouseConst.WARP_TO_WEAPON and slot0.page == slot2_0 then
		slot0:updateCapacity()
	elseif slot0.contextData.warp == StoreHouseConst.WARP_TO_DESIGN and slot0.contextData.designPage == slot5_0 then
		slot0:updateCapacity()
	end
end

slot0_0.initSort = function(slot0_1)
	local slot6, slot4_1
	slot4_1 = function()
		slot0_1.asc = not slot0_1.asc
		slot0_1.contextData.asc = slot0_1.asc

		slot0_1:filterEquipment()
	end

	onButton(slot0_1, slot0_1.decBtn, slot4_1)

	slot0_1.sortButtons = {}

	eachChild(slot0_1.sortContain, function (slot0)
		setActive(slot0, false)
	end)

	for slot4_1, slot5_1 in ipairs(slot8_0.sort) do
		slot6 = slot4_1 <= slot0_1.sortContain.childCount and slot0_1.sortContain:GetChild(slot4_1 - 1)
		slot6 = slot6 or cloneTplTo(slot0_1.sortTpl, slot0_1.sortContain)

		setActive(slot6, true)
		setImageSprite(findTF(slot6, "Image"), GetSpriteFromAtlas("ui/equipmentui_atlas", slot5_1.spr), true)
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				if slot0_1.page == slot2_0 then
					slot0_1.contextData.sortData = slot5_1
				elseif slot0_1.page == slot4_0 then
					slot0_1.contextData.spweaponSortData = slot9_0.sort[slot4_1]
				end

				slot0_1:filterEquipment()
				triggerToggle(slot0_1.sortBtn, false)
			end
		end, SFX_PANEL)

		slot0_1.sortButtons[slot4_1] = slot6
	end
end

slot0_0.UpdateWeaponWrapButtons = function(slot0)
	local slot1
	slot1 = slot0.page

	setActive(slot0.indexBtn, slot1 == slot2_0 or slot1 == slot4_0)
	setActive(slot0.sortBtn, slot1 == slot2_0 or slot1 == slot4_0)
	setActive(slot0.BatchDisposeBtn, slot1 == slot2_0)
	setActive(slot0.capacityTF.parent, slot1 == slot2_0 or slot1 == slot4_0)
	setActive(slot0.equipSkinFilteBtn, slot1 == slot3_0)
	setActive(slot0.filterBusyToggle, slot0.mode == StoreHouseConst.OVERVIEW)
	setActive(slot0.equipmentToggle, slot0.mode == StoreHouseConst.OVERVIEW and not slot0.contextData.shipId)
	slot0:updatePageFilterButtons(slot1)
end

slot0_0.updatePageFilterButtons = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot8_0.sort) do
		triggerToggle(slot0.sortButtons[slot5], false)
		setActive(slot0.sortButtons[slot5], table.contains(slot6.pages, slot1))
	end
end

slot0_0.initEquipments = function(slot0_1)
	local slot1
	slot0_1.isInitWeapons = true
	slot1 = slot0_1.equipmentView
	slot0_1.equipmentRect = slot1:GetComponent("LScrollRect")

	slot0_1.equipmentRect.onInitItem = function(slot0)
		slot0_1:initEquipment(slot0)
	end

	slot0_1.equipmentRect.onUpdateItem = function(slot0, slot1)
		slot0_1:updateEquipment(slot0, slot1)
	end

	slot0_1.equipmentRect.onReturnItem = function(slot0, slot1)
		slot0_1:returnEquipment(slot0, slot1)
	end

	slot0_1.equipmentRect.onStart = function()
		slot0_1:updateSelected()
	end

	slot0_1.equipmentRect.decelerationRate = 0.07
end

slot0_0.initEquipment = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = EquipmentItem.New(slot1)

	onButton(slot0_1, slot2_1.unloadBtn, function ()
		if slot0_1.page == slot3_0 then
			slot0_1:emit(EquipmentMediator.ON_UNEQUIP_EQUIPMENT_SKIN)
		elseif slot0_1.page == slot2_0 then
			slot0_1:emit(EquipmentMediator.ON_UNEQUIP_EQUIPMENT)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.reduceBtn, function ()
		slot0_1:selectEquip(slot2_1.equipmentVO, 1)
	end, SFX_PANEL)

	slot0_1.equipmetItems[slot1] = slot2_1
end

slot0_0.updateEquipment = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot4_1
	slot3 = slot0_1.equipmetItems[slot2]

	assert(slot3, "without init item")

	slot4_1 = slot0_1.loadEquipmentVOs[slot1 + 1]

	slot3:update(slot4_1)

	slot5 = false
	slot6 = 0

	if slot4_1 then
		for slot10, slot11 in ipairs(slot0_1.selectedIds) do
			if slot4_1.id == slot11[1] then
				slot5 = true
				slot6 = slot11[2]

				break
			end
		end
	end

	slot3:updateSelected(slot5, slot6)

	if not slot4_1 then
		removeOnButton(slot3.go)
	elseif isa(slot4_1, SpWeapon) then
		onButton(slot0_1, slot3.go, function ()
			local slot0
			if slot0_1.shipVO then
				slot0 = {
					type = EquipmentInfoMediator.TYPE_REPLACE,
					shipId = slot0_1.contextData.shipId,
					oldSpWeaponUid = slot4_1:GetUID(),
					oldShipId = slot4_1:GetShipId()
				}

				if not slot0 then
					slot0 = slot4_1:GetShipId() and {
						type = EquipmentInfoMediator.TYPE_DISPLAY,
						spWeaponUid = slot4_1:GetUID(),
						shipId = slot4_1:GetShipId()
					}
					slot0 = slot0 or {
						type = EquipmentInfoMediator.TYPE_DEFAULT,
						spWeaponUid = slot4_1:GetUID()
					}
				end
			end

			slot0_1:emit(slot0_0.ON_SPWEAPON, slot0)
		end, SFX_PANEL)
	elseif slot3.equipmentVO.isSkin then
		if slot4_1.shipId then
			onButton(slot0_1, slot3.go, function ()
				local slot1
				slot1 = slot4_1.shipPos

				assert(slot1, "equipment skin pos is nil")
				slot0_1:emit(EquipmentMediator.ON_EQUIPMENT_SKIN_INFO, slot4_1.id, slot0_1.contextData.pos, {
					id = slot4_1.shipId,
					pos = slot1
				})
			end, SFX_PANEL)
		else
			onButton(slot0_1, slot3.go, function ()
				slot0_1:emit(EquipmentMediator.ON_EQUIPMENT_SKIN_INFO, slot4_1.id, slot0_1.contextData.pos)
			end, SFX_PANEL)
		end
	elseif slot4_1.mask then
		removeOnButton(slot3.go)
	elseif slot0_1.mode == StoreHouseConst.DESTROY then
		onButton(slot0_1, slot3.go, function ()
			slot0_1:selectEquip(slot4_1, slot4_1.count)
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot3.go, function ()
			local slot0
			if slot0_1.shipVO then
				slot0 = {
					type = EquipmentInfoMediator.TYPE_REPLACE,
					equipmentId = slot4_1.id,
					shipId = slot0_1.contextData.shipId,
					pos = slot0_1.contextData.pos,
					oldShipId = slot4_1.shipId,
					oldPos = slot4_1.shipPos
				}

				if not slot0 then
					slot0 = slot4_1.shipId and {
						showTransformTip = true,
						type = EquipmentInfoMediator.TYPE_DISPLAY,
						equipmentId = slot4_1.id,
						shipId = slot4_1.shipId,
						pos = slot4_1.shipPos
					}
					slot0 = slot0 or {
						destroy = true,
						type = EquipmentInfoMediator.TYPE_DEFAULT,
						equipmentId = slot4_1.id
					}
				end
			end

			slot0_1:emit(slot0_0.ON_EQUIPMENT, slot0)
		end, SFX_PANEL)
	end
end

slot0_0.returnEquipment = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.equipmetItems[slot2]

	if slot3 then
		removeOnButton(slot3.go)
		slot3:clear()
	end
end

slot0_0.updateEquipmentCount = function(slot0, slot1)
	local slot4
	slot4 = slot1 or #slot0.loadEquipmentVOs

	slot0.equipmentRect:SetTotalCount(slot4, -1)
	setActive(slot0.listEmptyTF, (slot1 or #slot0.loadEquipmentVOs) <= 0)
	setText(slot0.listEmptyTxt, i18n("list_empty_tip_storehouseui_equip"))
	Canvas.ForceUpdateCanvases()
end

slot0_0.filterEquipment = function(slot0_1)
	local slot2, slot3, slot5, slot8, slot4_1
	if slot0_1.filterEquipWaitting > 0 then
		slot0_1.filterEquipWaitting = slot0_1.filterEquipWaitting - 1

		return
	end

	if slot0_1.page == slot3_0 then
		slot0_1:filterEquipSkin()

		return
	elseif slot0_1.page == slot4_0 then
		slot0_1:filterSpWeapon()

		return
	end

	GetSpriteFromAtlasAsync("ui/share/index_atlas", slot0_1:isDefaultStatus() and "shaixuan_off" or "shaixuan_on", function (slot0)
		setImageSprite(slot0_1.indexBtn, slot0, true)
	end)

	slot2 = {}
	slot0_1.loadEquipmentVOs = {}

	for slot6, slot7 in pairs(slot0_1.equipmentVOs) do
		if not slot7.isSkin then
			table.insert(slot2, slot7)
		end
	end

	slot3 = {
		slot0_1.contextData.indexDatas.equipPropertyIndex,
		slot0_1.contextData.indexDatas.equipPropertyIndex2
	}

	for slot7, slot8 in pairs(slot2) do
		if (slot8.count > 0 or slot8.shipId) and slot0_1:checkFitBusyCondition(slot8) and IndexConst.filterEquipByType(slot8, slot0_1.contextData.indexDatas.typeIndex) and IndexConst.filterEquipByProperty(slot8, slot3) and IndexConst.filterEquipAmmo1(slot8, slot0_1.contextData.indexDatas.equipAmmoIndex1) and IndexConst.filterEquipAmmo2(slot8, slot0_1.contextData.indexDatas.equipAmmoIndex2) and IndexConst.filterEquipByCamp(slot8, slot0_1.contextData.indexDatas.equipCampIndex) and IndexConst.filterEquipByRarity(slot8, slot0_1.contextData.indexDatas.rarityIndex) and IndexConst.filterEquipByExtra(slot8, slot0_1.contextData.indexDatas.extraIndex) then
			table.insert(slot0_1.loadEquipmentVOs, slot8)
		end
	end

	if slot0_1.filterImportance ~= nil then
		for slot7 = #slot0_1.loadEquipmentVOs, 1, -1 do
			slot8 = slot0_1.loadEquipmentVOs[slot7]

			if slot8.isSkin or not slot8.isSkin and slot8:isImportance() then
				table.remove(slot0_1.loadEquipmentVOs, slot7)
			end
		end
	end

	slot4_1 = slot0_1.searchBar:GetInputText()

	if slot4_1 and slot4_1 ~= "" then
		slot0_1.loadEquipmentVOs = underscore.filter(slot0_1.loadEquipmentVOs, function (slot0)
			return slot0:IsMatchKey(slot4_1)
		end)
	end

	slot5 = slot0_1.contextData.sortData

	if slot5 then
		table.sort(slot0_1.loadEquipmentVOs, CompareFuncs(slot8_0.sortFunc(slot5, slot0_1.asc)))
	end

	if slot0_1.contextData.qiutBtn then
		table.insert(slot0_1.loadEquipmentVOs, 1, false)
	end

	slot0_1:updateSelected()
	slot0_1:updateEquipmentCount()
	setImageSprite(slot0_1.sortBtn:Find("Image"), GetSpriteFromAtlas("ui/equipmentui_atlas", slot5.spr), true)
	setActive(slot0_1.sortImgAsc, slot0_1.asc)
	setActive(slot0_1.sortImgDec, not slot0_1.asc)
	slot0_1:updateCapacity()
end

slot0_0.filterEquipSkin = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot10
	slot1 = slot0.equipSkinIndex
	slot2 = slot0.equipSkinTheme
	slot4 = {}
	slot0.loadEquipmentVOs = {}

	if slot0.page ~= slot3_0 then
		assert(false, "不是外观分页")
	end

	slot5 = slot0.searchBar:GetInputText()

	for slot9, slot10 in pairs(slot0.equipmentVOs) do
		if slot10.isSkin and slot10.count > 0 and (slot5 == "" or EquipmentTools.IsMatchEquipmentSkinKey(slot10.id, slot5)) then
			table.insert(slot4, slot10)
		end
	end

	for slot9, slot10 in pairs(slot4) do
		if IndexConst.filterEquipSkinByIndex(slot10, slot1) and IndexConst.filterEquipSkinByTheme(slot10, slot2) and slot0:checkFitBusyCondition(slot10) then
			table.insert(slot0.loadEquipmentVOs, slot10)
		end
	end

	if slot0.filterImportance ~= nil then
		for slot9 = #slot0.loadEquipmentVOs, 1, -1 do
			slot10 = slot0.loadEquipmentVOs[slot9]

			if slot10.isSkin or not slot10.isSkin and slot10:isImportance() then
				table.remove(slot0.loadEquipmentVOs, slot9)
			end
		end
	end

	slot6 = slot0.contextData.sortData

	if slot6 then
		table.sort(slot0.loadEquipmentVOs, CompareFuncs(slot8_0.sortFunc(slot6, slot0.asc)))
	end

	if slot0.contextData.qiutBtn then
		table.insert(slot0.loadEquipmentVOs, 1, false)
	end

	slot0:updateSelected()
	slot0:updateEquipmentCount()
	setActive(slot0.sortImgAsc, slot0.asc)
	setActive(slot0.sortImgDec, not slot0.asc)
end

slot0_0.filterSpWeapon = function(slot0_1)
	local slot3, slot4, slot6, slot5_1
	if slot0_1.page ~= slot4_0 then
		assert(false, "不是特殊兵装分页")
	end

	GetSpriteFromAtlasAsync("ui/share/index_atlas", slot0_1:isDefaultSpWeaponIndexData() and "shaixuan_off" or "shaixuan_on", function (slot0)
		setImageSprite(slot0_1.indexBtn, slot0, true)
	end)

	slot0_1.loadEquipmentVOs = {}
	slot3 = slot0_1.contextData.spweaponIndexDatas.typeIndex
	slot4 = slot0_1.contextData.spweaponIndexDatas.rarityIndex

	for slot8, slot9 in pairs(slot0_1.spweaponVOs) do
		if IndexConst.filterSpWeaponByType(slot9, slot3) and IndexConst.filterSpWeaponByRarity(slot9, slot4) and slot0_1:checkFitBusyCondition(slot9) and (slot0_1.filterImportance == nil or slot9:IsImportant()) then
			table.insert(slot0_1.loadEquipmentVOs, slot9)
		end
	end

	slot5_1 = slot0_1.searchBar:GetInputText()

	if slot5_1 and slot5_1 ~= "" then
		local slot6_1
		slot6_1 = EquipmentTools.GetMatchSpEquipmentListKeyByShip(slot5_1)
		slot0_1.loadEquipmentVOs = underscore.filter(slot0_1.loadEquipmentVOs, function (slot0)
			return slot0:IsMatchKey(slot5_1) or table.contains(slot6_1, slot0.id)
		end)
	end

	slot6 = slot0_1.contextData.spweaponSortData

	if slot6 then
		table.sort(slot0_1.loadEquipmentVOs, CompareFuncs(slot9_0.sortFunc(slot6, slot0_1.asc)))
	end

	if slot0_1.contextData.qiutBtn then
		table.insert(slot0_1.loadEquipmentVOs, 1, false)
	end

	slot0_1:updateSelected()
	slot0_1:updateEquipmentCount()
	setImageSprite(slot0_1.sortBtn:Find("Image"), GetSpriteFromAtlas("ui/equipmentui_atlas", slot6.spr), true)
	setActive(slot0_1.sortImgAsc, slot0_1.asc)
	setActive(slot0_1.sortImgDec, not slot0_1.asc)
	slot0_1:UpdateSpweaponCapacity()
end

slot0_0.GetShowBusyFlag = function(slot0)
	return slot0.isEquipingOn
end

slot0_0.SetShowBusyFlag = function(slot0, slot1)
	slot0.isEquipingOn = slot1
end

slot0_0.Scroll2Equip = function(slot0, slot1)
	local slot7
	if slot0.contextData.warp ~= StoreHouseConst.WARP_TO_WEAPON or slot0.page ~= slot2_0 then
		return
	end

	for slot5, slot6 in ipairs(slot0.loadEquipmentVOs) do
		if EquipmentProxy.SameEquip(slot6, slot1) then
			slot7 = slot0.equipmentView:Find("equipment_grid"):GetComponent(typeof(GridLayoutGroup))

			slot0:ScrollEquipPos((slot7.cellSize.y + slot7.spacing.y) * math.floor((slot5 - 1) / slot7.constraintCount) + slot0.equipmentRect.paddingFront + slot0.equipmentView.rect.height * 0.5 - slot0.equipmentRect.paddingFront)

			break
		end
	end
end

slot0_0.ScrollEquipPos = function(slot0, slot1)
	local slot4, slot5
	slot2 = slot0.equipmentView:Find("equipment_grid"):GetComponent(typeof(GridLayoutGroup))
	slot4 = (slot2.cellSize.y + slot2.spacing.y) * math.ceil(#slot0.loadEquipmentVOs / slot2.constraintCount) - slot2.spacing.y + slot0.equipmentRect.paddingFront + slot0.equipmentRect.paddingEnd
	slot5 = slot4 - slot0.equipmentView.rect.height

	slot0.equipmentRect:ScrollTo((slot1 - slot0.equipmentView.rect.height * 0.5) / (slot5 > 0 and slot5 or slot4))
end

slot0_0.checkFitBusyCondition = function(slot0, slot1)
	return not slot1.shipId or slot0:GetShowBusyFlag() and slot0.mode ~= StoreHouseConst.DESTROY
end

slot0_0.setItems = function(slot0, slot1)
	slot0.itemVOs = slot1

	if slot0.isInitItems and slot0.contextData.warp == StoreHouseConst.WARP_TO_MATERIAL then
		slot0:sortItems()
	end
end

slot0_0.initItems = function(slot0_1)
	local slot1
	slot0_1.isInitItems = true
	slot1 = slot0_1.itemView
	slot0_1.itemRect = slot1:GetComponent("LScrollRect")

	slot0_1.itemRect.onInitItem = function(slot0)
		slot0_1:initItem(slot0)
	end

	slot0_1.itemRect.onUpdateItem = function(slot0, slot1)
		slot0_1:updateItem(slot0, slot1)
	end

	slot0_1.itemRect.onReturnItem = function(slot0, slot1)
		slot0_1:returnItem(slot0, slot1)
	end

	slot0_1.itemRect.decelerationRate = 0.07
end

slot0_0.sortItems = function(slot0)
	table.sort(slot0.itemVOs, CompareFuncs({
		function (slot0)
			return -slot0:getConfig("order")
		end,
		function (slot0)
			return -slot0:getConfig("rarity")
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0.itemRect:SetTotalCount(#slot0.itemVOs, -1)
	setActive(slot0.listEmptyTF, #slot0.itemVOs <= 0)
	setText(slot0.listEmptyTxt, i18n("list_empty_tip_storehouseui_item"))
	Canvas.ForceUpdateCanvases()
end

slot0_0.initItem = function(slot0, slot1)
	slot0.itemCards[slot1] = ItemCard.New(slot1)
end

slot0_0.updateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0_1.itemCards[slot2]

	assert(slot3, "without init item")

	slot4_1 = slot0_1.itemVOs[slot1 + 1]

	slot3:update(slot4_1)

	if not slot4_1 then
		removeOnButton(slot3.go)
	else
		if tobool(getProxy(TechnologyProxy):getItemCanUnlockBluePrint(slot4_1.id)) then
			local slot5_1, slot6_1, slot7_1
			slot5_1 = getProxy(TechnologyProxy)
			slot6_1 = underscore.map(slot5_1:getItemCanUnlockBluePrint(slot4_1.id), function (slot0)
				return slot5_1:getBluePrintById(slot0)
			end)
			slot7_1 = underscore.detect(slot6_1, function (slot0)
				return not slot0:isUnlock()
			end)

			if slot7_1 then
				onButton(slot0_1, slot3.go, function ()
					local slot0
					slot0 = pg.MsgboxMgr.GetInstance()

					slot0:ShowMsgBox({
						type = MSGBOX_TYPE_BLUEPRINT_UNLOCK_ITEM,
						item = slot4_1,
						blueprints = slot6_1,
						onYes = function ()
							slot0_1:emit(EquipmentMediator.ITEM_GO_SCENE, SCENE.SHIPBLUEPRINT, {
								shipBluePrintVO = slot7_1
							})
						end,
						yesText = i18n("text_forward")
					})
				end, SFX_PANEL)
			else
				onButton(slot0_1, slot3.go, function ()
					local slot0
					slot0 = pg.MsgboxMgr.GetInstance()

					slot0:ShowMsgBox({
						type = MSGBOX_TYPE_BLUEPRINT_UNLOCK_ITEM,
						windowSize = Vector2(1010, 685),
						item = slot4_1,
						blueprints = slot6_1,
						onYes = function ()
							local slot0
							slot0 = pg.MsgboxMgr.GetInstance()

							slot0:ShowMsgBox({
								type = MSGBOX_TYPE_ITEM_BOX,
								content = i18n("techpackage_item_use_confirm"),
								items = underscore.map(slot4_1:getConfig("display_icon"), function (slot0)
									return {
										type = slot0[1],
										id = slot0[2],
										count = slot0[3]
									}
								end),
								onYes = function ()
									slot0_1:emit(EquipmentMediator.ON_USE_ITEM, slot4_1.id, 1)
								end
							})
						end
					})
				end, SFX_PANEL)
			end

			return
		end

		if slot4_1:getConfig("type") == Item.INVITATION_TYPE then
			onButton(slot0_1, slot3.go, function ()
				slot0_1:emit(EquipmentMediator.ITEM_GO_SCENE, SCENE.INVITATION, {
					itemVO = slot4_1
				})
			end, SFX_PANEL)
		elseif slot4_1:getConfig("type") == Item.ASSIGNED_TYPE or slot4_1:getConfig("type") == Item.EQUIPMENT_ASSIGNED_TYPE then
			if slot4_1:getConfig("usage") == ItemUsage.EX_RE_MAP then
				onButton(slot0_1, slot3.go, function ()
					slot0_1:emit(slot0_0.ON_ITEM, slot4_1.id)
				end, SFX_PANEL)
			elseif underscore.any(pg.gameset.general_blueprint_list.description, function (slot0)
				return slot4_1.id == slot0
			end) then
				onButton(slot0_1, slot3.go, function ()
					slot0_1.blueprintAssignedItemView:Load()
					slot0_1.blueprintAssignedItemView:ActionInvoke("Show")
					slot0_1.blueprintAssignedItemView:ActionInvoke("update", slot4_1)
				end, SFX_PANEL)
			else
				onButton(slot0_1, slot3.go, function ()
					slot0_1.assignedItemView:Load()
					slot0_1.assignedItemView:ActionInvoke("Show")
					slot0_1.assignedItemView:ActionInvoke("update", slot4_1)
				end, SFX_PANEL)
			end
		elseif Item.IsLoveLetterCheckItem(slot4_1.id) then
			onButton(slot0_1, slot3.go, function ()
				slot0_1:emit(slot0_0.ON_ITEM_EXTRA, slot4_1.id, slot4_1.extra)
			end, SFX_PANEL)
		elseif slot4_1:getConfig("type") == Item.LOVE_LETTER_TYPE then
			onButton(slot0_1, slot3.go, function ()
				slot0_1:emit(slot0_0.ON_ITEM_EXTRA, slot4_1.id, slot4_1.extra)
			end, SFX_PANEL)
		elseif slot4_1:IsExchangeSkinType() then
			onButton(slot0_1, slot3.go, function ()
				local slot0
				slot0 = slot0_1

				slot0:emit(slot0_0.ON_ITEM, slot4_1.id, function ()
					local slot0, slot1_3
					slot0 = slot4_1:getConfig("usage_arg")

					if slot4_1:IsAllSkinOwner() then
						slot1_3 = Drop.New({
							count = 1,
							type = DROP_TYPE_ITEM,
							id = slot0[5]
						})

						slot0_1.msgBox:ExecuteAction("Show", {
							content = i18n("blackfriday_pack_select_skinall_dialog", slot4_1:getConfig("name"), slot1_3:getName()),
							leftDrop = {
								count = 1,
								type = DROP_TYPE_ITEM,
								id = slot4_1.id
							},
							rightDrop = slot1_3,
							onYes = function ()
								slot0_1:emit(EquipmentMediator.ON_USE_ITEM, slot4_1.id, 1, {
									0
								})
							end
						})
					else
						slot1_3 = {}

						for slot5, slot6 in ipairs(slot0[2]) do
							slot1_3[slot6] = true
						end

						slot0_1:emit(EquipmentMediator.ITEM_ADD_LAYER, Context.New({
							viewComponent = NewSelectSkinLayer,
							mediator = NewSkinAtlasMediator,
							data = {
								mode = SelectSkinLayer.MODE_SELECT,
								itemId = slot4_1.id,
								selectableSkinList = underscore.map(slot4_1:GetValidSkinList(), function (slot0)
									return SelectableSkin.New({
										id = slot0,
										isTimeLimit = slot1_3[slot0] or false
									})
								end),
								OnConfirm = function (slot0)
									slot0_1:emit(EquipmentMediator.ON_USE_ITEM, slot4_1.id, 1, {
										slot0
									})
								end
							}
						}))
					end
				end)
			end, SFX_PANEL)
		else
			onButton(slot0_1, slot3.go, function ()
				slot0_1:emit(slot0_0.ON_ITEM, slot4_1.id)
			end, SFX_PANEL)
		end
	end
end

slot0_0.returnItem = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.itemCards[slot2]

	if slot3 then
		removeOnButton(slot3.go)
		slot3:clear()
	end
end

slot0_0.selectCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.selectedIds) do
		slot1 = slot1 + slot6[2]
	end

	return slot1
end

slot0_0.selectEquip = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	if not slot0_1:checkDestroyGold(slot1_1, slot2_1) then
		return
	end

	if slot0_1.mode == StoreHouseConst.DESTROY then
		slot3 = false
		slot4 = nil
		slot5 = 0

		for slot9, slot10 in pairs(slot0_1.selectedIds) do
			if slot10[1] == slot1_1.id then
				slot3 = true
				slot4 = slot9
				slot5 = slot10[2]

				break
			end
		end

		if not slot3 then
			slot6, slot7 = slot0_1.checkEquipment(slot1_1, function ()
				slot0_1:selectEquip(slot1_1, slot2_1)
			end, slot0_1.selectedIds)

			if not slot6 then
				if slot7 then
					pg.TipsMgr.GetInstance():ShowTips(slot7)
				end

				return
			end

			slot8 = slot0_1:selectCount()

			if slot0_1.selectedMax > 0 and slot0_1.selectedMax < slot8 + slot2_1 then
				slot2_1 = slot0_1.selectedMax - slot8
			end

			if slot0_1.selectedMax == 0 or slot8 < slot0_1.selectedMax then
				table.insert(slot0_1.selectedIds, {
					slot1_1.id,
					slot2_1
				})
			elseif slot0_1.selectedMax == 1 then
				slot0_1.selectedIds[1] = {
					slot1_1.id,
					slot2_1
				}
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_equipmentScene_selectError_more", slot0_1.selectedMax))

				return
			end
		elseif slot5 - slot2_1 > 0 then
			slot0_1.selectedIds[slot4][2] = slot5 - slot2_1
		else
			table.remove(slot0_1.selectedIds, slot4)
		end
	end

	slot0_1:updateSelected()
end

slot0_0.unselecteAllEquips = function(slot0)
	slot0.selectedIds = {}

	slot0:updateSelected()
end

slot0_0.checkDestroyGold = function(slot0, slot1, slot2)
	local slot3
	slot3 = 0
	slot4 = false

	for slot8, slot9 in pairs(slot0.selectedIds) do
		slot10 = slot9[2]

		if Equipment.CanInBag(slot9[1]) then
			slot3 = slot3 + (Equipment.getConfigData(slot9[1]).destory_gold or 0) * slot10
		end

		if slot1 and slot9[1] == slot1.configId then
			slot4 = true
		end
	end

	if not slot4 and slot1 and slot2 > 0 then
		slot3 = slot3 + (slot1:getConfig("destory_gold") or 0) * slot2
	end

	if slot0.player:GoldMax(slot3) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_destroy"))

		return false
	end

	return true
end

slot0_0.updateSelected = function(slot0)
	local slot1
	for slot4, slot5 in pairs(slot0.equipmetItems) do
		if slot5.equipmentVO then
			slot6 = false
			slot7 = 0

			for slot11, slot12 in pairs(slot0.selectedIds) do
				if slot5.equipmentVO.id == slot12[1] then
					slot6 = true
					slot7 = slot12[2]

					break
				end
			end

			slot5:updateSelected(slot6, slot7)
		end
	end

	if slot0.mode == StoreHouseConst.DESTROY then
		slot1 = slot0:selectCount()

		if slot0.selectedMax == 0 then
			setText(findTF(slot0.selectPanel, "bottom_info/bg_input/count"), slot1)
		else
			setText(findTF(slot0.selectPanel, "bottom_info/bg_input/count"), slot1 .. "/" .. slot0.selectedMax)
		end

		if #slot0.selectedIds < slot0.selectedMin then
			setActive(findTF(slot0.selectPanel, "confirm_button/mask"), true)
		else
			setActive(findTF(slot0.selectPanel, "confirm_button/mask"), false)
		end
	end
end

slot0_0.SwitchToDestroy = function(slot0)
	slot0.page = slot2_0
	slot0.filterEquipWaitting = slot0.filterEquipWaitting + 1

	triggerToggle(slot0.weaponToggle, true)
	triggerButton(slot0.BatchDisposeBtn)
end

slot0_0.SwitchToSpWeaponStoreHouse = function(slot0)
	slot0.page = slot4_0

	triggerToggle(slot0.weaponToggle, true)
end

slot0_0.SwitchEquipmentType = function(slot0, slot1)
	local slot2
	slot2 = nil

	slot0.searchBar:UpdateHolder((slot1 ~= slot4_0 or i18n("search_sp_equipment")) and (slot1 ~= slot3_0 or i18n("search_equipment_appearance")) and i18n("search_equipment"))
	slot0.searchBar:ClearInputText()
end

slot0_0.Scroll2Item = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot8, slot9, slot10, slot11, slot12
	if slot0_1.contextData.warp ~= StoreHouseConst.WARP_TO_MATERIAL or not slot0_1.itemRect or not slot0_1.itemRect.isStart then
		return
	end

	slot3 = ipairs
	slot4 = slot0_1.itemVOs or {}

	for slot6, slot7 in slot3(slot4) do
		if slot7.id == slot1 then
			slot8 = math.clamp(slot0_1.itemRect:HeadIndexToValue(slot6 - 1), 0, 1)
			slot9 = slot0_1.itemRect.value

			if math.abs(slot8 - slot9) < 0.001 then
				return
			end

			if slot2 then
				slot0_1.itemRect:ScrollTo(slot8, false)

				break
			end

			slot10 = math.clamp(math.abs(slot8 - slot9) * 1.5, 0.2, 0.8)
			slot11 = go(slot0_1.itemView)

			LeanTween.cancel(slot11)

			slot12 = LeanTween.value(slot11, slot9, slot8, slot10)
			slot12 = slot12:setEase(LeanTweenType.easeInOutCirc)

			slot12:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.itemRect:ScrollTo(slot0, false)
			end))

			break
		end
	end
end

slot0_0.InitEasterEgg = function(slot0_1)
	local slot4
	if EasterEggTools.IsEnabled(EasterEggTools.GetActivity(), EasterEggConst.SCENE.StoreHouseScene) then
		local slot3_1
		slot0_1.easterEggView = EasterEggView.New(findTF(slot0_1.topItems, "adapt/easterEggBtn"), slot0_1, EasterEggConst.SCENE.StoreHouseScene)
		slot3_1 = nil
		slot4 = slot0_1.easterEggView

		slot4:SetEasterEggCallBack(function (slot0, slot1)
			slot3_1 = slot0

			slot1()
		end, function (slot0_2)
			local slot2
			slot2 = slot0_1

			slot2:emit(BaseUI.ON_ACHIEVE, PlayerConst.addTranDrop(slot3_1.award_list), function ()
				local slot0
				slot0 = pg.UIMgr.GetInstance()

				slot0:LoadingOn(false)

				slot0 = slot0_1

				slot0:Scroll2Item(slot3_1.award_list[1].id, true)

				slot0 = slot0_1.easterEggView

				slot0:AddHideEasterEggTimer(1, function ()
					pg.UIMgr.GetInstance():LoadingOff()
					slot0_2()
				end)
			end)
		end)
	end
end

slot0_0.ShowEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:ShowEasterEgg()
	end
end

slot0_0.HideEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:HideEasterEgg()
	end
end

slot0_0.ExitEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:willExit()
	end

	slot0.easterEggView = nil
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
	slot0:UnOverlayPanel(slot0.topItems, slot0._tf)
	slot0:ExitEasterEgg()

	if slot0.bulinTip then
		slot0.bulinTip:Destroy()

		slot0.bulinTip = nil
	end

	if slot0.searchBar then
		slot0.searchBar:Dispose()

		slot0.searchBar = nil
	end

	slot0.destroyConfirmView:Destroy()
	slot0.assignedItemView:Destroy()
	slot0.blueprintAssignedItemView:Destroy()
	slot0.equipDestroyConfirmWindow:Destroy()
	slot0.msgBox:Destroy()
end

return slot0_0
