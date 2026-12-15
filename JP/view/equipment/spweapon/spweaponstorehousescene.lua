local slot0_0, slot1_0
slot0_0 = class("SpWeaponStoreHouseScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "SpWeaponStoreHouseUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot4, slot5, slot9, slot11, slot1_1
	slot1_1 = {
		"ui/equipmentui_atlas",
		"ui/share/index_atlas",
		"weaponframes",
		"ui/iconcolorful",
		"ui/CustomIndexUI",
		"ui/MsgBox",
		"ui/SpWeaponUpgradeUI"
	}

	slot2 = function(slot0)
		local slot1, slot2
		if not slot0 then
			return
		end

		table.insert(slot1_1, slot0:GetIconPath())

		slot1 = slot0:GetShipId()

		if slot1 and slot1 > 0 then
			slot2 = getProxy(BayProxy):RawGetShipById(slot1)

			if slot2 then
				table.insert(slot1_1, "qicon/" .. slot2:getPainting())
			end
		end
	end

	slot3 = getProxy(BayProxy)
	slot4 = slot0.contextData.shipId
	slot5 = slot4 and slot3:RawGetShipById(slot4)
	slot9 = slot5

	for slot9, slot10 in ipairs(slot3:GetSpWeaponsInShips(slot9)) do
		slot2(slot10)
	end

	for slot9, slot10 in pairs(getProxy(EquipmentProxy):GetSpWeapons()) do
		if not slot5 or not slot5:IsSpWeaponForbidden(slot10) then
			slot2(slot10)
		end
	end

	for slot9, slot10 in ipairs(SpWeapon.bindConfigTable().all) do
		slot11 = SpWeapon.New({
			id = slot10
		})

		if slot11:IsCraftable() and (not slot5 or not slot5:IsSpWeaponForbidden(slot11)) then
			slot2(slot11)
		end
	end

	table.insertto(slot1_1, slot0_0.super.getResource(slot0))

	return slot1_1
end

slot0_0.setEquipments = function(slot0, slot1)
	slot0.equipmentVOs = slot1
end

slot0_0.SetCraftList = function(slot0, slot1)
	slot0.craftList = slot1
end

slot1_0 = require("view.equipment.SpWeaponSortCfg")

slot0_0.init = function(slot0)
	local slot1, slot2
	slot0.topItems = slot0._tf:Find("topItems")
	slot0.equipmentView = slot0.rtAdapt:Find("ScrollView")
	slot0.equipmentsGrid = slot0.equipmentView:Find("Viewport/Content/StoreHouse/Grid")
	slot0.craftsGrid = slot0.equipmentView:Find("Viewport/Content/Craft/Grid")

	setActive(slot0.equipmentView:Find("Template"), false)

	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.topPanel = slot0.blurPanel:Find("adapt/top")
	slot0.indexBtn = slot0.topPanel:Find("buttons/index_button")
	slot0.sortBtn = slot0.topPanel:Find("buttons/sort_button")
	slot0.sortPanel = slot0.topItems:Find("sort")
	slot0.sortContain = slot0.sortPanel:Find("adapt/mask/panel")
	slot0.sortTpl = slot0.sortContain:Find("tpl")

	setActive(slot0.sortTpl, false)

	slot1 = nil
	slot2 = getProxy(SettingsProxy)
	slot1 = (NotchAdapt.CheckNotchRatio == 2 or not slot2:CheckLargeScreen()) and slot0.equipmentView.rect.width > 2000 or NotchAdapt.CheckNotchRatio >= 2
	slot0.equipmentsGrid:GetComponent(typeof(GridLayoutGroup)).constraintCount = slot1 and 8 or 7
	slot0.craftsGrid:GetComponent(typeof(GridLayoutGroup)).constraintCount = slot1 and 8 or 7
	slot0.decBtn = findTF(slot0.topPanel, "buttons/dec_btn")
	slot0.sortImgAsc = findTF(slot0.decBtn, "asc")
	slot0.sortImgDec = findTF(slot0.decBtn, "desc")
	slot0.filterBusyToggle = slot0._tf:Find("blur_panel/adapt/left_length/frame/toggle_equip")

	setActive(slot0.filterBusyToggle, false)

	slot0.bottomBack = slot0.topItems:Find("adapt/bottom_back")
	slot0.capacityTF = slot0.bottomBack:Find("bottom_left/tip/capcity/Text")
	slot0.tipTF = slot0.bottomBack:Find("bottom_left/tip")
	slot0.tip = slot0.tipTF:Find("label")
	slot0.helpBtn = slot0.topItems:Find("adapt/help_btn")

	setActive(slot0.helpBtn, true)

	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back_btn")
	slot0.listEmptyTF = slot0._tf:Find("empty")

	setActive(slot0.listEmptyTF, false)

	slot0.listEmptyTxt = slot0.listEmptyTF:Find("Text")

	setText(slot0.listEmptyTxt, i18n("list_empty_tip_storehouseui_equip"))
	setText(slot0.equipmentView:Find("Viewport/Content/Craft/Banner/Text"), i18n("spweapon_ui_create"))
	setText(slot0.equipmentView:Find("Viewport/Content/StoreHouse/Banner/Text"), i18n("spweapon_ui_storage"))

	slot0.isEquipingOn = false
	slot0.filterImportance = nil
end

slot0_0.setEquipmentUpdate = function(slot0)
	slot0:filterEquipment()
	slot0:updateCapacity()
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot1
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.spweapon_help_storage.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.sortBtn, function (slot0)
		if slot0 then
			slot0_1:OverlayPanel(slot0_1.sortPanel)
			setActive(slot0_1.sortPanel, true)
		else
			slot0_1:UnOverlayPanel(slot0_1.sortPanel, slot0_1.topItems)
			setActive(slot0_1.sortPanel, false)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sortPanel, function ()
		triggerToggle(slot0_1.sortBtn, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(SpWeaponStoreHouseMediator.OPEN_EQUIPMENT_INDEX, {
			indexDatas = Clone(slot0_1.contextData.indexDatas),
			customPanels = {
				typeIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.SpWeaponTypeIndexs,
					names = IndexConst.SpWeaponTypeNames
				},
				rarityIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.SpWeaponRarityIndexs,
					names = IndexConst.SpWeaponRarityNames
				}
			},
			groupList = {
				{
					dropdown = false,
					titleENTxt = "indexsort_typeeng",
					titleTxt = "indexsort_type",
					tags = {
						"typeIndex"
					}
				},
				{
					dropdown = false,
					titleENTxt = "indexsort_rarityeng",
					titleTxt = "indexsort_rarity",
					tags = {
						"rarityIndex"
					}
				}
			},
			callback = function (slot0)
				slot0_1.contextData.indexDatas.typeIndex = slot0.typeIndex
				slot0_1.contextData.indexDatas.rarityIndex = slot0.rarityIndex

				slot0_1:filterEquipment()
			end
		})
	end, SFX_PANEL)

	slot1 = slot0_1.equipmentView:Find("Viewport/Content/Craft/Banner/Arrow")

	onToggle(slot0_1, slot1, function (slot0)
		slot0_1.hideCraft = not slot0

		slot0_1:UpdateCraftCount()
	end, SFX_PANEL, SFX_PANEL)

	slot2 = slot0_1.equipmentView:Find("Viewport/Content/StoreHouse/Banner/Arrow")

	onToggle(slot0_1, slot2, function (slot0)
		slot0_1.hideSpweapon = not slot0

		slot0_1:updateEquipmentCount()
	end, SFX_PANEL, SFX_PANEL)

	slot0_1.equipmetItems = {}
	slot0_1.craftItems = {}

	slot0_1:initEquipments()

	slot0_1.asc = slot0_1.contextData.asc or false
	slot0_1.contextData.sortData = slot0_1.contextData.sortData or slot1_0.sort[1]
	slot0_1.contextData.indexDatas = slot0_1.contextData.indexDatas or {}

	slot0_1:initSort()
	onToggle(slot0_1, slot0_1.filterBusyToggle, function (slot0)
		slot0_1:SetShowBusyFlag(slot0)
		slot0_1:filterEquipment()
	end, SFX_PANEL)
	triggerToggle(slot0_1.filterBusyToggle, slot0_1.shipVO)
	slot0_1:OverlayPanel(slot0_1.blurPanel)
	slot0_1:OverlayPanel(slot0_1.topItems)

	slot0_1.contextData.mode = slot0_1.contextData.mode or StoreHouseConst.OVERVIEW

	slot0_1:updateCapacity()
	setActive(slot0_1.tip, false)
	setActive(slot0_1.capacityTF.parent, true)
	setActive(slot0_1.filterBusyToggle, true)
	setActive(slot0_1.indexBtn, true)
	setActive(slot0_1.sortBtn, false)
	triggerToggle(slot1, true)
	triggerToggle(slot2, true)
end

slot0_0.isDefaultStatus = function(slot0)
	return (not slot0.contextData.indexDatas.typeIndex or slot0.contextData.indexDatas.typeIndex == IndexConst.SpWeaponTypeAll) and (not slot0.contextData.indexDatas.rarityIndex or slot0.contextData.indexDatas.rarityIndex == IndexConst.SpWeaponRarityAll)
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if isActive(slot0.sortPanel) then
		triggerButton(slot0.sortPanel)
	else
		triggerButton(slot0.backBtn)
	end
end

slot0_0.updateCapacity = function(slot0)
	setText(slot0.tip, "")
	setText(slot0.capacityTF, getProxy(EquipmentProxy):GetSpWeaponCount() .. "/" .. getProxy(EquipmentProxy):GetSpWeaponCapacity())
end

slot0_0.setShip = function(slot0, slot1)
	slot0.shipVO = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.initSort = function(slot0_1)
	local slot4, slot6
	slot4 = function()
		slot0_1.asc = not slot0_1.asc
		slot0_1.contextData.asc = slot0_1.asc

		slot0_1:filterEquipment()
	end

	onButton(slot0_1, slot0_1.decBtn, slot4)

	slot0_1.sortButtons = {}

	eachChild(slot0_1.sortContain, function (slot0)
		setActive(slot0, false)
	end)

	for slot4, slot5_1 in ipairs(slot1_0.sort) do
		slot6 = slot4 <= slot0_1.sortContain.childCount and slot0_1.sortContain:GetChild(slot4 - 1)
		slot6 = slot6 or cloneTplTo(slot0_1.sortTpl, slot0_1.sortContain)

		setActive(slot6, true)
		setImageSprite(findTF(slot6, "Image"), GetSpriteFromAtlas("ui/equipmentui_atlas", slot5_1.spr), true)
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1.contextData.sortData = slot5_1

				slot0_1:filterEquipment()
				triggerToggle(slot0_1.sortBtn, false)
			end
		end, SFX_PANEL)

		slot0_1.sortButtons[slot4] = slot6
	end
end

slot0_0.initEquipments = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1.equipmentView
	slot0_1.equipmentRect = UIItemList.New(slot0_1.equipmentsGrid, slot3:Find("Template"))
	slot1 = slot0_1.equipmentRect

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		slot3 = go(slot2)

		if slot0 == UIItemList.EventInit then
			slot0_1:InitSpWeapon(slot3)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateSpWeapon(slot1, slot3)
		elseif slot0 == UIItemList.EventExcess then
			slot0_1:ReturnSpWeapon(slot1, slot3)
		end
	end)

	slot3 = slot0_1.equipmentView
	slot0_1.craftRect = UIItemList.New(slot0_1.craftsGrid, slot3:Find("Template"))
	slot1 = slot0_1.craftRect

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		slot3 = go(slot2)

		if slot0 == UIItemList.EventInit then
			slot0_1:InitCraftItem(slot3)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCraftItem(slot1, slot3)
		elseif slot0 == UIItemList.EventExcess then
			slot0_1:ReturnCraftItem(slot1, slot3)
		end
	end)
end

slot0_0.InitSpWeapon = function(slot0_1, slot1)
	local slot2
	slot2 = SpWeaponItemView.New(slot1)

	onButton(slot0_1, slot2.unloadBtn, function ()
		slot0_1:emit(SpWeaponStoreHouseMediator.ON_UNEQUIP)
	end, SFX_PANEL)

	slot0_1.equipmetItems[slot1] = slot2
end

slot0_0.UpdateSpWeapon = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0_1.equipmetItems[slot2]

	assert(slot3, "without init item")

	slot4_1 = slot0_1.loadEquipmentVOs[slot1 + 1]

	slot3:update(slot4_1)

	if not slot4_1 or slot4_1.mask then
		removeOnButton(slot3.go)
	else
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
	end
end

slot0_0.ReturnSpWeapon = function(slot0, slot1, slot2)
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

slot0_0.updateEquipmentCount = function(slot0)
	local slot2, slot3
	slot1 = slot0.hideSpweapon and 0 or #slot0.loadEquipmentVOs

	slot0.equipmentRect:align(slot1)

	slot2 = slot0.equipmentsGrid:GetComponent(typeof(GridLayoutGroup))
	slot3 = slot2.padding

	if slot1 then
		slot3.top = 31
		slot3.bottom = 25
	else
		slot3.top = 0
		slot3.bottom = 0
	end

	slot2.padding = slot3
end

slot0_0.filterEquipment = function(slot0_1)
	local slot2_1
	GetSpriteFromAtlasAsync("ui/share/index_atlas", slot0_1:isDefaultStatus() and "shaixuan_off" or "shaixuan_on", function (slot0)
		setImageSprite(slot0_1.indexBtn, slot0, true)
	end)

	slot2_1 = slot0_1.contextData.sortData;

	(function ()
		local slot0
		slot0_1.loadEquipmentVOs = {}
		slot0 = {}

		for slot4, slot5 in pairs(slot0_1.equipmentVOs) do
			table.insert(slot0, slot5)
		end

		for slot4, slot5 in pairs(slot0) do
			if slot0_1:checkFitBusyCondition(slot5) and IndexConst.filterSpWeaponByType(slot5, slot0_1.contextData.indexDatas.typeIndex) and IndexConst.filterSpWeaponByRarity(slot5, slot0_1.contextData.indexDatas.rarityIndex) and (slot0_1.filterImportance == nil or slot5:IsImportant()) then
				table.insert(slot0_1.loadEquipmentVOs, slot5)
			end
		end

		if slot2_1 then
			table.sort(slot0_1.loadEquipmentVOs, CompareFuncs(slot1_0.sortFunc(slot2_1, slot0_1.asc)))
		end

		if slot0_1.contextData.qiutBtn then
			table.insert(slot0_1.loadEquipmentVOs, 1, false)
		end
	end)()
	slot0_1:updateEquipmentCount();
	(function ()
		local slot0
		slot0_1.showCraftList = {}
		slot0 = {}

		for slot4, slot5 in pairs(slot0_1.craftList) do
			table.insert(slot0, slot5)
		end

		for slot4, slot5 in pairs(slot0) do
			if slot0_1:checkFitBusyCondition(slot5) and IndexConst.filterSpWeaponByType(slot5, slot0_1.contextData.indexDatas.typeIndex) and IndexConst.filterSpWeaponByRarity(slot5, slot0_1.contextData.indexDatas.rarityIndex) and (slot0_1.filterImportance == nil or slot5:IsImportant()) then
				table.insert(slot0_1.showCraftList, slot5)
			end
		end

		if slot2_1 then
			table.sort(slot0_1.showCraftList, CompareFuncs(slot1_0.sortFunc(slot2_1, slot0_1.asc)))
		end
	end)()
	slot0_1:UpdateCraftCount()
	setImageSprite(slot0_1.sortBtn:Find("Image"), GetSpriteFromAtlas("ui/equipmentui_atlas", slot2_1.spr), true)
	setActive(slot0_1.sortImgAsc, slot0_1.asc)
	setActive(slot0_1.sortImgDec, not slot0_1.asc)
end

slot0_0.InitCraftItem = function(slot0, slot1)
	slot0.craftItems[slot1] = SpWeaponItemView.New(slot1)
end

slot0_0.UpdateCraftItem = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0_1.craftItems[slot2]

	assert(slot3, "without init item")

	slot4_1 = slot0_1.showCraftList[slot1 + 1]

	slot3:update(slot4_1)
	onButton(slot0_1, slot3.go, function ()
		slot0_1:emit(SpWeaponStoreHouseMediator.ON_COMPOSITE, slot4_1:GetConfigID())
	end, SFX_PANEL)
end

slot0_0.ReturnCraftItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.craftItems[slot2]

	if slot3 then
		removeOnButton(slot3.go)
		slot3:clear()
	end
end

slot0_0.UpdateCraftCount = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.hideCraft and 0 or #slot0.showCraftList

	slot0.craftRect:align(slot1)

	slot2 = slot0.craftsGrid:GetComponent(typeof(GridLayoutGroup))
	slot3 = slot2.padding

	if slot1 > 0 then
		slot3.top = 31
		slot3.bottom = 25
	else
		slot3.top = 0
		slot3.bottom = 0
	end

	slot2.padding = slot3
end

slot0_0.GetShowBusyFlag = function(slot0)
	return slot0.isEquipingOn
end

slot0_0.SetShowBusyFlag = function(slot0, slot1)
	slot0.isEquipingOn = slot1
end

slot0_0.checkFitBusyCondition = function(slot0, slot1)
	return slot0:GetShowBusyFlag() or not slot1:GetShipId()
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
	slot0:UnOverlayPanel(slot0.topItems, slot0._tf)
end

return slot0_0
