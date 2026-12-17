local slot0_0, slot1_0
slot0_0 = class("WorldInventoryLayer", import("..base.BaseUI"))
slot1_0 = require("view.equipment.EquipmentSortCfg")
slot0_0.PAGE = {
	Equipment = 2,
	Property = 1,
	Material = 3
}

slot0_0.getUIName = function(slot0)
	return "WorldInventoryUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot0_1.itemUpdateListenerFunc = function(...)
		slot0_1:setItemList(slot0_1.inventoryProxy:GetItemList())
	end

	slot0_1.blurPanel = slot0_1._tf:Find("adapt/blur_panel")
	slot0_1.backBtn = slot0_1.blurPanel:Find("adapt/top/back_btn")
	slot0_1.topItems = slot0_1._tf:Find("adapt/topItems")
	slot0_1.itemView = slot0_1._tf:Find("adapt/item_scrollview")
	slot0_1.equipmentView = slot0_1._tf:Find("adapt/equipment_scrollview")
	slot0_1.materialtView = slot0_1._tf:Find("adapt/material_scrollview")
	slot1 = nil
	slot2 = getProxy(SettingsProxy)
	slot1 = (NotchAdapt.CheckNotchRatio == 2 or not slot2:CheckLargeScreen()) and slot0_1.itemView.rect.width > 2000 or NotchAdapt.CheckNotchRatio >= 2
	slot0_1.itemView:Find("Viewport/item_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = slot1 and 8 or 7
	slot0_1.equipmentView:Find("Viewport/moudle_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = slot1 and 8 or 7
	slot0_1.materialtView:Find("Viewport/item_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = slot1 and 8 or 7
	slot0_1.itemUsagePanel = ItemUsagePanel.New(slot0_1._tf:Find("adapt/item_usage_panel"), slot0_1._tf:Find("adapt"))
	slot0_1.itemResetPanel = ItemResetPanel.New(slot0_1._tf:Find("adapt/reset_info_panel"), slot0_1._tf:Find("adapt"))
	slot0_1.assignedItemView = WorldAssignedItemView.New(slot0_1._tf:Find("adapt"), slot0_1.event)
	slot0_1.itemCards = {}
	slot0_1.equipmetItems = {}
	slot0_1.materialCards = {}
	slot0_1._itemToggle = slot0_1.topItems:Find("bottom_back/types/properties")
	slot0_1._weaponToggle = slot0_1.topItems:Find("bottom_back/types/siren_weapon")
	slot0_1._materialToggle = slot0_1.topItems:Find("bottom_back/types/material")
	slot0_1.exchangeTips = slot0_1.topItems:Find("bottom_back/reset_exchange")

	setText(slot0_1.topItems:Find("bottom_back/reset_exchange/Text"), i18n("world_inventory_tip"))

	slot0_1.filterBusyToggle = slot0_1.blurPanel:Find("adapt/left_length/frame/toggle_equip")
	slot0_1.sortBtn = slot0_1.blurPanel:Find("adapt/top/buttons/sort_button")
	slot0_1.indexBtn = slot0_1.blurPanel:Find("adapt/top/buttons/index_button")
	slot0_1.decBtn = slot0_1.blurPanel:Find("adapt/top/buttons/dec_btn")
	slot0_1.upOrderTF = slot0_1.decBtn:Find("asc")
	slot0_1.downOrderTF = slot0_1.decBtn:Find("desc")
	slot0_1.sortPanel = slot0_1.topItems:Find("sort")
	slot0_1.sortContain = slot0_1.sortPanel:Find("adapt/mask/panel")
	slot0_1.sortTpl = slot0_1.sortContain:Find("tpl")

	setActive(slot0_1.sortTpl, false)
	slot0_1:initData()
	slot0_1:addListener()
	print(slot0_1._tf:Find("bg").rect.width)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:initItems()
	slot0_1:initEquipments()
	slot0_1:InitMaterials()
	setActive(slot0_1._weaponToggle, true)
	setActive(slot0_1._itemToggle, true)

	slot1 = slot0_1.contextData.pageNum
	slot0_1.contextData.pageNum = nil

	if slot1 == slot0_0.PAGE.Property then
		triggerToggle(slot0_1._itemToggle, true)
	elseif slot1 == slot0_0.PAGE.Equipment then
		triggerToggle(slot0_1._weaponToggle, true)
	elseif slot1 == slot0_0.PAGE.Material then
		triggerToggle(slot0_1._materialToggle, true)
	end

	if slot0_1.contextData.equipScrollPos then
		slot0_1:ScrollEquipPos(slot0_1.contextData.equipScrollPos.y)
	end

	onButton(slot0_1, slot0_1.exchangeTips:Find("capcity"), function ()
		slot0_1:emit(slot0_0.ON_DROP, {
			type = DROP_TYPE_RESOURCE,
			id = WorldConst.ResourceID
		})
	end, SFX_PANEL)
	slot0_1:OverlayPanel(slot0_1._tf)
end

slot0_0.onBackPressed = function(slot0)
	print(slot0._tf:Find("bg").rect.width)

	if isActive(slot0.itemResetPanel._go) then
		slot0.itemResetPanel:Close()
	elseif isActive(slot0.itemUsagePanel._go) then
		slot0.itemUsagePanel:Close()
	elseif slot0.assignedItemView:isShowing() then
		slot0.assignedItemView:Hide()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(slot0.backBtn)
	end
end

slot0_0.willExit = function(slot0)
	slot0.assignedItemView:Destroy()
	slot0.inventoryProxy:RemoveListener(WorldInventoryProxy.EventUpdateItem, slot0.itemUpdateListenerFunc)
	slot0:UnOverlayPanel(slot0._tf)
end

slot0_0.initData = function(slot0)
	slot0.contextData.pageNum = slot0.contextData.pageNum or slot0_0.PAGE.Property
	slot0.contextData.asc = slot0.contextData.asc or false

	if not slot0.contextData.sortData then
		slot0.contextData.sortData = slot1_0.sort[1]
	end

	slot0.contextData.indexDatas = slot0.contextData.indexDatas or {}
	slot0.isEquipingOn = false
end

slot0_0.GetShowBusyFlag = function(slot0)
	return slot0.isEquipingOn
end

slot0_0.SetShowBusyFlag = function(slot0, slot1)
	slot0.isEquipingOn = slot1
end

slot0_0.addListener = function(slot0_1)
	local slot4, slot6, slot5_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		print(slot0_1._tf:Find("bg").rect.width)
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot4 = function()
		slot0_1.contextData.asc = not slot0_1.contextData.asc

		if slot0_1.contextData.pageNum == slot0_0.PAGE.Equipment then
			slot0_1:filterEquipment()
		end
	end

	slot5_1 = SFX_PANEL

	onButton(slot0_1, slot0_1.decBtn, slot4, slot5_1)

	slot0_1.sortButtons = {}

	eachChild(slot0_1.sortContain, function (slot0)
		setActive(slot0, false)
	end)

	for slot4, slot5_1 in ipairs(slot1_0.sort) do
		slot6 = slot4 <= slot0_1.sortContain.childCount and slot0_1.sortContain:GetChild(slot4 - 1)
		slot6 = slot6 or cloneTplTo(slot0_1.sortTpl, slot0_1.sortContain)

		setActive(slot6, true)
		setImageSprite(findTF(slot6, "Image"), LoadSprite("ui/equipmentui_atlas", slot5_1.spr), true)
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1.contextData.sortData = slot5_1

				slot0_1:filterEquipment()
				triggerToggle(slot0_1.sortBtn, false)
			end
		end, SFX_PANEL)

		slot0_1.sortButtons[slot4] = slot6
	end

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
	onToggle(slot0_1, slot0_1.filterBusyToggle, function (slot0)
		slot0_1:SetShowBusyFlag(slot0)

		if slot0_1.contextData.pageNum == slot0_0.PAGE.Equipment then
			slot0_1:filterEquipment()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(WorldInventoryMediator.OPEN_EQUIPMENT_INDEX, {
			indexDatas = Clone(slot0_1.contextData.indexDatas),
			customPanels = {
				minHeight = 650,
				typeIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipmentTypeIndexs,
					names = IndexConst.EquipmentTypeNames
				},
				equipPropertyIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipPropertyIndexs,
					names = IndexConst.EquipPropertyNames
				},
				equipPropertyIndex2 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipPropertyIndexs,
					names = IndexConst.EquipPropertyNames
				},
				equipAmmoIndex1 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipAmmoIndexs_1,
					names = IndexConst.EquipAmmoIndexs_1_Names
				},
				equipAmmoIndex2 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipAmmoIndexs_2,
					names = IndexConst.EquipAmmoIndexs_2_Names
				},
				equipCampIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.EquipCampIndexs,
					names = IndexConst.EquipCampNames
				},
				rarityIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.EquipmentRarityIndexs,
					names = IndexConst.RarityNames
				},
				extraIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipmentExtraIndexs,
					names = IndexConst.EquipmentExtraNames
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
					dropdown = true,
					titleENTxt = "indexsort_indexeng",
					titleTxt = "indexsort_index",
					tags = {
						"equipPropertyIndex",
						"equipPropertyIndex2",
						"equipAmmoIndex1",
						"equipAmmoIndex2"
					}
				},
				{
					dropdown = false,
					titleENTxt = "indexsort_campeng",
					titleTxt = "indexsort_camp",
					tags = {
						"equipCampIndex"
					}
				},
				{
					dropdown = false,
					titleENTxt = "indexsort_rarityeng",
					titleTxt = "indexsort_rarity",
					tags = {
						"rarityIndex"
					}
				},
				{
					dropdown = false,
					titleENTxt = "indexsort_indexeng",
					titleTxt = "indexsort_extraindex",
					tags = {
						"extraIndex"
					}
				}
			},
			dropdownLimit = {
				equipPropertyIndex = {
					include = {
						typeIndex = IndexConst.EquipmentTypeAll
					},
					exclude = {}
				},
				equipPropertyIndex2 = {
					include = {
						typeIndex = IndexConst.EquipmentTypeEquip
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				},
				equipAmmoIndex1 = {
					include = {
						typeIndex = IndexConst.BitAll({
							IndexConst.EquipmentTypeSmallCannon,
							IndexConst.EquipmentTypeMediumCannon,
							IndexConst.EquipmentTypeBigCannon
						})
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				},
				equipAmmoIndex2 = {
					include = {
						typeIndex = IndexConst.BitAll({
							IndexConst.EquipmentTypeWarshipTorpedo,
							IndexConst.EquipmentTypeSubmaraineTorpedo
						})
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				}
			},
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
		})
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1._itemToggle, function (slot0)
		if slot0 and slot0_1.contextData.pageNum ~= slot0_0.PAGE.Property then
			slot0_1.contextData.pageNum = slot0_0.PAGE.Property

			slot0_1:activeResetExchange(slot0_1.contextData.pageNum == slot0_0.PAGE.Property)
			slot0_1:sortItems()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1._weaponToggle, function (slot0)
		if slot0 and slot0_1.contextData.pageNum ~= slot0_0.PAGE.Equipment then
			slot0_1.contextData.pageNum = slot0_0.PAGE.Equipment

			slot0_1:activeResetExchange(slot0_1.contextData.pageNum == slot0_0.PAGE.Property)
			slot0_1:filterEquipment()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1._materialToggle, function (slot0)
		if slot0 and slot0_1.contextData.pageNum ~= slot0_0.PAGE.Material then
			slot0_1.contextData.pageNum = slot0_0.PAGE.Material

			slot0_1:activeResetExchange(slot0_1.contextData.pageNum == slot0_0.PAGE.Property)
			slot0_1:SortMaterials()
		end
	end, SFX_PANEL)
end

slot0_0.setWorldFleet = function(slot0, slot1)
	slot0.worldFleetList = slot1
end

slot0_0.setInventoryProxy = function(slot0, slot1)
	slot0.inventoryProxy = slot1

	slot0.inventoryProxy:AddListener(WorldInventoryProxy.EventUpdateItem, slot0.itemUpdateListenerFunc)
	slot0:setItemList(slot0.inventoryProxy:GetItemList())
end

slot0_0.setItemList = function(slot0, slot1)
	slot0.itemList = slot1

	if slot0.isInitItems then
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
end

slot0_0.initItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = WSInventoryItem.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		local slot0
		slot0 = slot2_1.itemVO:getWorldItemType()

		if slot0 == WorldItem.UsageBuff or slot0 == WorldItem.UsageHPRegenerate or slot0 == WorldItem.UsageHPRegenerateValue then
			slot0_1:emit(WorldInventoryMediator.OnOpenAllocateLayer, {
				itemVO = slot2_1.itemVO,
				fleetList = slot0_1.worldFleetList,
				fleetIndex = slot0_1.contextData.currentFleetIndex,
				confirmCallback = function (slot0, slot1)
					slot0_1:emit(WorldInventoryMediator.OnUseItem, slot0, 1, slot1)
				end,
				onResetInfo = function (slot0)
					slot0_1.itemResetPanel:Open(slot0)
				end
			})
		elseif slot0 == WorldItem.UsageWorldMap then
			slot0_1.itemUsagePanel:Open({
				item = slot2_1.itemVO,
				mode = ItemUsagePanel.SEE,
				onUse = function ()
					slot0_1:PlayOpenBox(slot2_1.itemVO:getWorldItemOpenDisplay(), function ()
						slot0_1:emit(WorldInventoryMediator.OnMap, slot2_1.itemVO.id)
						slot0_1:closeView()
					end)
				end,
				onResetInfo = function (slot0)
					slot0_1.itemResetPanel:Open(slot0)
				end
			})
		elseif slot0 == WorldItem.UsageDrop or slot0 == WorldItem.UsageRecoverAp or slot0 == WorldItem.UsageWorldItem or slot0 == WorldItem.UsageWorldBuff then
			slot0_1.itemUsagePanel:Open({
				item = slot2_1.itemVO,
				mode = ItemUsagePanel.BATCH,
				onUseBatch = function (slot0)
					slot0_1:emit(WorldInventoryMediator.OnUseItem, slot2_1.itemVO.id, slot0, {})
				end,
				onUseOne = function ()
					slot0_1:emit(WorldInventoryMediator.OnUseItem, slot2_1.itemVO.id, 1, {})
				end,
				onResetInfo = function (slot0)
					slot0_1.itemResetPanel:Open(slot0)
				end
			})
		elseif slot0 == WorldItem.UsageLoot then
			slot0_1.itemUsagePanel:Open({
				item = slot2_1.itemVO,
				mode = ItemUsagePanel.INFO,
				onResetInfo = function (slot0)
					slot0_1.itemResetPanel:Open(slot0)
				end
			})
		elseif slot0 == WorldItem.UsageWorldClean or slot0 == WorldItem.UsageWorldFlag then
			slot0_1.itemUsagePanel:Open({
				item = slot2_1.itemVO,
				onUse = function ()
					slot0_1:emit(WorldInventoryMediator.OnUseItem, slot2_1.itemVO.id, 1, {})
				end,
				onResetInfo = function (slot0)
					slot0_1.itemResetPanel:Open(slot0)
				end
			})
		elseif slot0 == WorldItem.UsageDropAppointed then
			slot0_1.assignedItemView:Load()
			slot0_1.assignedItemView:ActionInvoke("update", slot2_1.itemVO)
			slot0_1.assignedItemView:ActionInvoke("Show")
		end
	end, SFX_PANEL)

	slot0_1.itemCards[slot1] = slot2_1
end

slot0_0.updateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.itemCards[slot2]

	if not slot3 then
		slot0:initItem(slot2)

		slot3 = slot0.itemCards[slot2]
	end

	slot3:update(slot0.itemList[slot1 + 1])
end

slot0_0.returnItem = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.itemCards[slot2]

	if slot3 then
		slot3:clear()
	end
end

slot0_0.sortItems = function(slot0)
	table.sort(slot0.itemList, CompareFuncs({
		function (slot0)
			return -slot0:getConfig("sort_priority")
		end,
		function (slot0)
			return slot0:getConfig("id")
		end
	}))
	slot0.itemRect:SetTotalCount(#slot0.itemList, -1)
	slot0:updateResetExchange()
end

slot0_0.updateResetExchange = function(slot0)
	local slot3, slot6
	slot3 = slot0.exchangeTips:Find("capcity/Text")
	slot6 = slot0.inventoryProxy:CalcResetExchangeResource()

	setText(slot3, defaultValue(checkExist(slot6, {
		DROP_TYPE_RESOURCE
	}, {
		WorldConst.ResourceID
	}), 0))
end

slot0_0.activeResetExchange = function(slot0, slot1)
	setActive(slot0.exchangeTips, nowWorld():IsSystemOpen(WorldConst.SystemResetExchange) and slot1)
end

slot0_0.PlayOpenBox = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	if not slot1_1 or slot1_1 == "" then
		slot2_1()

		return
	end

	slot3 = {}
	slot4 = slot0_1._tf:Find(slot1_1 .. "(Clone)")

	if slot4 then
		slot0_1[slot1_1] = go(slot4)
	end

	if not slot0_1[slot1_1] then
		table.insert(slot3, function (slot0_2)
			local slot2, slot1_2
			slot1_2 = nil
			slot2 = slot0_1._loader
			slot1_2 = slot2:GetPrefab("ui/" .. string.lower(slot1_1), "", true, function (slot0)
				if slot0_1[slot1_1] then
					slot0_1._loader:CancelRequest(slot1_2)

					return
				end

				slot0:SetActive(true)

				slot0_1[slot1_1] = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot3, function ()
		local slot0, slot1
		if slot0_1.playing or not slot0_1[slot1_1] then
			return
		end

		slot0_1.playing = true

		slot0_1[slot1_1]:SetActive(true)

		slot0 = tf(slot0_1[slot1_1])

		slot0:SetParent(slot0_1._tf:Find("adapt"), false)
		slot0:SetAsLastSibling()

		slot1 = slot0:GetComponent("DftAniEvent")

		slot1:SetTriggerEvent(function (slot0)
			slot2_1()
		end)
		slot1:SetEndEvent(function (slot0)
			if slot0_1[slot1_1] then
				SetActive(slot0_1[slot1_1], false)

				slot0_1.playing = false
			end
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_EQUIPMENT_OPEN)
	end)
end

slot0_0.setEquipments = function(slot0, slot1)
	slot0.equipmentVOs = slot1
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
	else
		table.remove(slot0.equipmentVOs, slot2)
	end

	if slot0.contextData.pageNum == slot0_0.PAGE.Equipment then
		slot0:filterEquipment()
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

	slot0_1.equipmentRect.decelerationRate = 0.07
end

slot0_0.initEquipment = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = EquipmentItem.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		local slot0
		if slot0_1.equipmentRect.GetContentAnchoredPositionOriginal then
			slot0_1.contextData.equipScrollPos = slot0_1.equipmentRect:GetContentAnchoredPositionOriginal()
		end

		if slot2_1.equipmentVO == nil or slot2_1.equipmentVO.mask then
			return
		end

		if slot0_1.shipVO then
			slot0 = {
				type = EquipmentInfoMediator.TYPE_REPLACE,
				equipmentId = slot2_1.equipmentVO.id,
				shipId = slot0_1.contextData.shipId,
				pos = slot0_1.contextData.pos,
				oldShipId = slot2_1.equipmentVO.shipId,
				oldPos = slot2_1.equipmentVO.shipPos
			}

			if not slot0 then
				slot0 = slot2_1.equipmentVO.shipId and {
					type = EquipmentInfoMediator.TYPE_DISPLAY,
					equipmentId = slot2_1.equipmentVO.id,
					shipId = slot2_1.equipmentVO.shipId,
					pos = slot2_1.equipmentVO.shipPos
				}
				slot0 = slot0 or {
					destroy = true,
					type = EquipmentInfoMediator.TYPE_DEFAULT,
					equipmentId = slot2_1.equipmentVO.id
				}
			end
		end

		slot0_1:emit(slot0_0.ON_EQUIPMENT, slot0)
	end, SFX_PANEL)

	slot0_1.equipmetItems[slot1] = slot2_1
end

slot0_0.updateEquipment = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.equipmetItems[slot2]

	if not slot3 then
		slot0:initEquipment(slot2)

		slot3 = slot0.equipmetItems[slot2]
	end

	slot3:update(slot0.loadEquipmentVOs[slot1 + 1])
end

slot0_0.returnEquipment = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.equipmetItems[slot2]

	if slot3 then
		slot3:clear()
	end
end

slot0_0.filterEquipment = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.contextData.sortData
	slot0.loadEquipmentVOs = slot0.loadEquipmentVOs or {}

	table.clean(slot0.loadEquipmentVOs)

	slot2 = slot0.loadEquipmentVOs
	slot3 = {
		slot0.contextData.indexDatas.equipPropertyIndex,
		slot0.contextData.indexDatas.equipPropertyIndex2
	}

	for slot7, slot8 in pairs(slot0.equipmentVOs) do
		if (not slot8.shipId or slot0:GetShowBusyFlag()) and not slot8.isSkin and IndexConst.filterEquipByType(slot8, slot0.contextData.indexDatas.typeIndex) and IndexConst.filterEquipByProperty(slot8, slot3) and IndexConst.filterEquipAmmo1(slot8, slot0.contextData.indexDatas.equipAmmoIndex1) and IndexConst.filterEquipAmmo2(slot8, slot0.contextData.indexDatas.equipAmmoIndex2) and IndexConst.filterEquipByCamp(slot8, slot0.contextData.indexDatas.equipCampIndex) and IndexConst.filterEquipByRarity(slot8, slot0.contextData.indexDatas.rarityIndex) and IndexConst.filterEquipByExtra(slot8, slot0.contextData.indexDatas.extraIndex) then
			table.insert(slot0.loadEquipmentVOs, slot8)
		end
	end

	if slot1 then
		table.sort(slot2, CompareFuncs(slot1_0.sortFunc(slot1, slot0.contextData.asc)))
	end

	slot0:updateEquipmentCount()
	setImageSprite(slot0.sortBtn:Find("Image"), LoadSprite("ui/equipmentui_atlas", slot1.spr), true)
	setActive(slot0.downOrderTF, not slot0.contextData.asc)
	setActive(slot0.upOrderTF, slot0.contextData.asc)
end

slot0_0.updateEquipmentCount = function(slot0, slot1)
	slot0.equipmentRect:SetTotalCount(slot1 or #slot0.loadEquipmentVOs, -1)
	Canvas.ForceUpdateCanvases()
end

slot0_0.Scroll2Equip = function(slot0, slot1)
	local slot7
	if slot0.contextData.pageNum ~= slot0_0.PAGE.Equipment then
		return
	end

	for slot5, slot6 in ipairs(slot0.loadEquipmentVOs) do
		if EquipmentProxy.SameEquip(slot6, slot1) then
			slot7 = slot0.equipmentView:Find("Viewport/moudle_grid"):GetComponent(typeof(GridLayoutGroup))

			slot0:ScrollEquipPos((slot7.cellSize.y + slot7.spacing.y) * math.floor((slot5 - 1) / slot7.constraintCount) + slot0.equipmentRect.paddingFront + slot0.equipmentView.rect.height * 0.5 - slot0.equipmentRect.paddingFront)

			break
		end
	end
end

slot0_0.ScrollEquipPos = function(slot0, slot1)
	local slot4, slot5
	slot2 = slot0.equipmentView:Find("Viewport/moudle_grid"):GetComponent(typeof(GridLayoutGroup))
	slot4 = (slot2.cellSize.y + slot2.spacing.y) * math.ceil(#slot0.loadEquipmentVOs / slot2.constraintCount) - slot2.spacing.y + slot0.equipmentRect.paddingFront + slot0.equipmentRect.paddingEnd
	slot5 = slot4 - slot0.equipmentView.rect.height

	slot0.equipmentRect:ScrollTo((slot1 - slot0.equipmentView.rect.height * 0.5) / (slot5 > 0 and slot5 or slot4))
end

slot0_0.SetMaterials = function(slot0, slot1)
	slot0.materials = slot1

	if slot0.isInitMaterials and slot0.contextData.pageNum == slot0_0.PAGE.Material then
		slot0:SortMaterials()
	end
end

slot0_0.InitMaterials = function(slot0_1)
	local slot1
	slot0_1.isInitMaterials = true
	slot1 = slot0_1.materialtView
	slot0_1.materialRect = slot1:GetComponent("LScrollRect")

	slot0_1.materialRect.onInitItem = function(slot0)
		slot0_1:InitMaterial(slot0)
	end

	slot0_1.materialRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateMaterial(slot0, slot1)
	end

	slot0_1.materialRect.onReturnItem = function(slot0, slot1)
		slot0_1:ReturnMaterial(slot0, slot1)
	end

	slot0_1.materialRect.decelerationRate = 0.07
end

slot0_0.SortMaterials = function(slot0)
	table.sort(slot0.materials, CompareFuncs({
		function (slot0)
			return -slot0:getConfig("rarity")
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0.materialRect:SetTotalCount(#slot0.materials, -1)
	Canvas.ForceUpdateCanvases()
end

slot0_0.InitMaterial = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ItemCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if slot2_1.itemVO == nil then
			return
		end

		if slot2_1.itemVO:getConfig("type") == Item.INVITATION_TYPE then
			slot0_1:emit(EquipmentMediator.ITEM_GO_SCENE, SCENE.INVITATION, {
				itemVO = slot2_1.itemVO
			})
		else
			slot0_1:emit(slot0_0.ON_ITEM, slot2_1.itemVO.id)
		end
	end, SFX_PANEL)

	slot0_1.materialCards[slot1] = slot2_1
end

slot0_0.UpdateMaterial = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.materialCards[slot2]

	if not slot3 then
		slot0:initItem(slot2)

		slot3 = slot0.materialCards[slot2]
	end

	slot3:update(slot0.materials[slot1 + 1])
end

slot0_0.ReturnMaterial = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.materialCards[slot2]

	if slot3 then
		slot3:clear()
	end
end

return slot0_0
