local slot2, slot3, slot0_0, slot1_0
slot0_0 = class("ShipDetailView", import("...base.BaseSubView"))
slot1_0 = require("view.equipment.EquipmentSortCfg")
slot2 = {
	equipCampIndex = 2047,
	equipAmmoIndex2 = 3,
	typeIndex = 2047,
	extraIndex = 0,
	equipPropertyIndex = 4095,
	equipPropertyIndex2 = 4095,
	equipAmmoIndex1 = 15,
	rarityIndex = 31
}

slot0_0.getUIName = function(slot0)
	return "ShipDetailView"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"ui/RecordableSearchBarUI4ShipDetailView",
		"template/intimacytpl"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.OnInit = function(slot0)
	slot0:InitDetail()
	slot0:InitEvent()
	setParent(slot0.randomFlagToggle, slot0._tf.parent)
	triggerToggle(slot0.showQuickBtn, false)
	triggerToggle(slot0.showRecordBtn, false)
end

slot0_0.InitDetail = function(slot0_1)
	local slot1, slot2
	slot0_1.mainPanel = slot0_1._parentTf.parent
	slot0_1.detailPanel = slot0_1._tf
	slot1 = slot0_1.detailPanel
	slot0_1.attrs = slot1:Find("attrs")

	setActive(slot0_1.attrs, false)

	slot0_1.shipDetailLogicPanel = ShipDetailLogicPanel.New(slot0_1.attrs)
	slot1 = slot0_1.shipDetailLogicPanel

	slot1:attach(slot0_1)

	slot1 = slot0_1.detailPanel
	slot0_1.equipments = slot1:Find("equipments")
	slot1 = slot0_1.equipments
	slot0_1.equipmentsGrid = slot1:Find("equipments")
	slot1 = slot0_1.equipments
	slot0_1.detailEquipmentTpl = slot1:Find("equipment_tpl")
	slot1 = slot0_1.equipments
	slot0_1.emptyGridTpl = slot1:Find("empty_tpl")
	slot1 = slot0_1.equipments
	slot0_1.showRecordBtn = slot1:Find("unload_all")
	slot1 = slot0_1.equipments
	slot0_1.showQuickBtn = slot1:Find("quickButton")
	slot1 = slot0_1.equipments
	slot0_1.showECodeShareBtn = slot1:Find("shareButton")
	slot1 = slot0_1.equipments
	slot0_1.equipCodeBtn = slot1:Find("equip_code")
	slot1 = slot0_1.detailPanel
	slot0_1.lockBtn = slot1:Find("lock_btn")
	slot1 = slot0_1.detailPanel
	slot0_1.unlockBtn = slot1:Find("unlock_btn")
	slot1 = slot0_1.detailPanel
	slot0_1.viewBtn = slot1:Find("view_btn")
	slot1 = slot0_1.detailPanel
	slot0_1.evaluationBtn = slot1:Find("evaluation_btn")
	slot1 = slot0_1.detailPanel
	slot0_1.profileBtn = slot1:Find("profile_btn")
	slot1 = slot0_1.detailPanel
	slot0_1.fashionToggle = slot1:Find("fashion_toggle")
	slot1 = slot0_1.detailPanel
	slot0_1.randomFlagToggle = slot1:Find("random_flag_toggle")
	slot1 = slot0_1.fashionToggle
	slot0_1.fashionTag = slot1:Find("Tag")
	slot1 = slot0_1.detailPanel
	slot0_1.commonTagToggle = slot1:Find("common_toggle")
	slot1 = slot0_1.equipments
	slot0_1.spWeaponSlot = slot1:Find("SpSlot")
	slot1 = slot0_1.detailPanel
	slot0_1.propertyIcons = slot1:Find("attrs/attrs/property/icons")
	slot1 = slot0_1._tf
	slot0_1.intimacyTF = slot1:Find("intimacy")
	slot0_1.updateItemTick = 0
	slot1 = slot0_1.detailPanel
	slot0_1.quickPanel = slot1:Find("quick_panel")
	slot1 = slot0_1.quickPanel
	slot0_1.equiping = slot1:Find("equiping")
	slot1 = slot0_1.quickPanel
	slot0_1.fillter = slot1:Find("fillter")
	slot1 = slot0_1.quickPanel
	slot0_1.selectTitle = slot1:Find("frame/selectTitle")
	slot1 = slot0_1.quickPanel
	slot0_1.emptyTitle = slot1:Find("frame/emptyTitle")
	slot1 = slot0_1.quickPanel
	slot1 = slot1:Find("frame/container/Content")
	slot0_1.list = slot1:GetComponent("LScrollRect")
	slot0_1.indexData = {}

	slot0_1:CloseQuickPanel()

	slot2 = slot0_1.quickPanel

	setText(slot2:Find("fillter/on/text2"), i18n("quick_equip_tip2"))

	slot2 = slot0_1.quickPanel

	setText(slot2:Find("fillter/off/text2"), i18n("quick_equip_tip2"))

	slot2 = slot0_1.quickPanel

	setText(slot2:Find("equiping/on/text2"), i18n("quick_equip_tip1"))

	slot2 = slot0_1.quickPanel

	setText(slot2:Find("equiping/off/text2"), i18n("quick_equip_tip1"))

	slot2 = slot0_1.quickPanel

	setText(slot2:Find("title/text"), i18n("quick_equip_tip3"))

	slot2 = slot0_1.quickPanel

	setText(slot2:Find("frame/emptyTitle/text"), i18n("quick_equip_tip4"))

	slot2 = slot0_1.quickPanel

	setText(slot2:Find("frame/selectTitle/text"), i18n("quick_equip_tip5"))

	slot2 = slot0_1.randomFlagToggle

	setText(slot2:Find("bg/Text"), i18n("ship_random_secretary_tag"))

	slot0_1.equipmentProxy = getProxy(EquipmentProxy)
	slot1 = slot0_1.detailPanel
	slot0_1.recordPanel = slot1:Find("record_panel")
	slot1 = slot0_1.recordPanel
	slot0_1.unloadAllBtn = slot1:Find("frame/unload_all")
	slot0_1.recordBars = _.map({
		1,
		2,
		3
	}, function (slot0)
		return slot0_1.recordPanel:Find("frame/container"):GetChild(slot0 - 1)
	end)
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot0_1.recordBtns = {
		slot2:Find("frame/container/record_1/record_btn"),
		slot2:Find("frame/container/record_2/record_btn"),
		slot2:Find("frame/container/record_3/record_btn")
	}
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot0_1.recordEquipmentsTFs = {
		slot2:Find("frame/container/record_1/equipments"),
		slot2:Find("frame/container/record_2/equipments"),
		slot2:Find("frame/container/record_3/equipments")
	}
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot0_1.equipRecordBtns = {
		slot2:Find("frame/container/record_1/equip_btn"),
		slot2:Find("frame/container/record_2/equip_btn"),
		slot2:Find("frame/container/record_3/equip_btn")
	}
	slot0_1.searchBar = RecordableSearchBar.New(RecordableSearchBar.CreateData({
		uiName = "RecordableSearchBarUI4ShipDetailView",
		holder = i18n("search_equipment"),
		onInputChanged = function ()
			slot0_1:updateQuickPanel(true)
		end,
		key = slot0_1.__cname,
		parent = slot0_1.quickPanel,
		anchoredPosition = Vector3(-623, -34, 0)
	}))

	setActive(slot0_1.detailPanel, true)
	setActive(slot0_1.attrs, true)
	setActive(slot0_1.recordPanel, false)
	setActive(slot0_1.detailEquipmentTpl, false)
	setActive(slot0_1.emptyGridTpl, false)
	setActive(slot0_1.detailPanel, true)

	slot0_1.onSelected = false

	if PLATFORM_CODE == PLATFORM_CHT and LOCK_SP_WEAPON then
		setActive(slot0_1.showRecordBtn, false)
		setActive(slot0_1.showQuickBtn, false)
		setActive(slot0_1.spWeaponSlot, false)

		slot0_1.showRecordBtn = slot0_1.equipments:Find("unload_all_2")
		slot0_1.showQuickBtn = slot0_1.equipments:Find("quickButton_2")

		setActive(slot0_1.showRecordBtn, true)
		setActive(slot0_1.showQuickBtn, true)
	end
end

slot0_0.InitEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.fashionToggle, function ()
		slot0_1:emit(ShipViewConst.SWITCH_TO_PAGE, ShipViewConst.PAGE.FASHION)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.propertyIcons, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_attr.tip,
			onClose = function ()
			end
		})
	end)
	onToggle(slot0_1, slot0_1.commonTagToggle, function (slot0)
		local slot1
		slot1 = slot0_1:GetShipVO().preferenceTag

		if slot1 == Ship.PREFERENCE_TAG_COMMON ~= slot0 then
			slot0_1:emit(ShipMainMediator.ON_TAG, slot0_1:GetShipVO().id, (slot1 ~= Ship.PREFERENCE_TAG_COMMON or Ship.PREFERENCE_TAG_NONE) and Ship.PREFERENCE_TAG_COMMON)
		end
	end, SFX_CONFIRM)
	onToggle(slot0_1, slot0_1.randomFlagToggle, function (slot0)
		if slot0_1:GetShipVO():getRandomFlag() ~= slot0 then
			slot0_1:emit(ShipMainMediator.CHANGE_RANDOM_FLAG, slot0_1:GetShipVO():GetShipPhantomMark(), slot0)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.lockBtn, function ()
		slot0_1:emit(ShipMainMediator.ON_LOCK, {
			slot0_1:GetShipVO().id
		}, slot0_1:GetShipVO().LOCK_STATE_LOCK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.unlockBtn, function ()
		slot0_1:emit(ShipMainMediator.ON_LOCK, {
			slot0_1:GetShipVO().id
		}, slot0_1:GetShipVO().LOCK_STATE_UNLOCK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.viewBtn, function ()
		Input.multiTouchEnabled = true

		slot0_1:emit(ShipViewConst.PAINT_VIEW, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.evaluationBtn, function ()
		slot0_1:emit(ShipMainMediator.OPEN_EVALUATION, slot0_1:GetShipVO():getGroupId(), slot0_1:GetShipVO():isActivityNpc())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.profileBtn, function ()
		slot0_1:emit(ShipMainMediator.OPEN_SHIPPROFILE, slot0_1:GetShipVO():getGroupId(), slot0_1:GetShipVO():isRemoulded())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.intimacyTF, function ()
		local slot0, slot3
		if slot0_1:GetShipVO():isActivityNpc() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("npc_propse_tip"))

			return
		end

		if LOCK_PROPOSE then
			return
		end

		slot0 = slot0_1
		slot3 = slot0_1

		slot0:emit(ShipMainMediator.PROPOSE, slot3:GetShipVO().id, function ()
		end)
	end)
	onToggle(slot0_1, slot0_1.showRecordBtn, function (slot0)
		local slot1, slot2, slot3
		slot1, slot2 = ShipStatus.ShipStatusCheck("onModify", slot0_1:GetShipVO())

		if not slot1 then
			if slot0 then
				slot3 = pg.TipsMgr.GetInstance()

				slot3:ShowTips(slot2)
				onNextTick(function ()
					triggerToggle(slot0_1.showRecordBtn, false)
				end)
			end

			return
		end

		if slot0 then
			slot0_1:displayRecordPanel()

			if slot0_1.isShowQuick then
				triggerToggle(slot0_1.showQuickBtn, false)
			end
		else
			slot0_1:CloseRecordPanel(true)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.showQuickBtn, function (slot0)
		local slot1, slot2, slot3
		slot1, slot2 = ShipStatus.ShipStatusCheck("onModify", slot0_1:GetShipVO())

		if not slot1 then
			if slot0 then
				slot3 = pg.TipsMgr.GetInstance()

				slot3:ShowTips(slot2)
				onNextTick(function ()
					triggerToggle(slot0_1.showQuickBtn, false)
				end)
			end

			slot0_1:CloseRecordPanel(true)
			slot0_1:CloseQuickPanel()

			return
		end

		if slot0 then
			slot0_1:displayQuickPanel()

			if slot0_1.selectedEquip then
				slot0_1:selectedEquipItem(slot0_1.selectedEquip.index)
			else
				slot0_1:quickSelectEmpty()
			end

			if slot0_1.isShowRecord then
				triggerToggle(slot0_1.showRecordBtn, false)
			end
		else
			slot0_1:CloseQuickPanel()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.equipCodeBtn, function ()
		slot0_1:emit(ShipMainMediator.OPEN_EQUIP_CODE, {})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.showECodeShareBtn, function ()
		local slot0
		slot0 = slot0_1:GetShipVO()

		slot0_1:emit(ShipMainMediator.OPEN_EQUIP_CODE_SHARE, slot0.id, slot0:getGroupId())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.unloadAllBtn, function ()
		local slot0, slot1, slot2
		slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot0_1:GetShipVO())

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)
		else
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("ship_unequip_all_tip"),
				onYes = function ()
					slot0_1:emit(ShipMainMediator.UNEQUIP_FROM_SHIP_ALL, slot0_1:GetShipVO().id)
				end
			})
		end
	end, SFX_PANEL)

	slot0_1.list.onInitItem = function(slot0)
		ClearTweenItemAlphaAndWhite(slot0)
	end

	slot0_1.list.onReturnItem = function(slot0, slot1)
		ClearTweenItemAlphaAndWhite(slot1)
	end

	slot0_1.list.onUpdateItem = function(slot0, slot1)
		setActive(findTF(tf(slot1), "IconTpl/icon_bg/icon"), false)
		TweenItemAlphaAndWhite(slot1)

		if slot0 == 0 and not slot0_1.selectedEquip.empty then
			setActive(findTF(tf(slot1), "unEquip"), true)
			setActive(findTF(tf(slot1), "bg"), false)
			setActive(findTF(tf(slot1), "IconTpl"), false)
			onButton(slot0_1, tf(slot1), function ()
				local slot1, slot3, slot4
				slot1 = slot0_1:GetShipVO()
				slot3 = slot1:getEquip(slot0_1.selectedEquip.index):getConfig("name")
				slot4 = slot1:getName()

				slot0_1:emit(ShipMainMediator.UNEQUIP_FROM_SHIP, {
					shipId = slot1.id,
					pos = slot0_1.selectedEquip.index
				})
			end, SFX_PANEL)
		else
			local slot3_2
			setActive(findTF(tf(slot1), "unEquip"), false)
			setActive(findTF(tf(slot1), "bg"), true)
			setActive(findTF(tf(slot1), "IconTpl"), true)

			slot3_2 = slot0_1.fillterEquipments[slot0_1.selectedEquip.empty and slot0 + 1 or slot0]

			if not slot3_2 then
				return
			end

			setActive(findTF(tf(slot1), "IconTpl/icon_bg/icon"), true)
			updateEquipment(findTF(tf(slot1), "IconTpl"), slot3_2)

			if slot3_2.shipId then
				setImageSprite(findTF(tf(slot1), "IconTpl/icon_bg/equip_flag/Image"), LoadSprite("qicon/" .. getProxy(BayProxy):getShipById(slot3_2.shipId):getPainting()))
			end

			setActive(findTF(tf(slot1), "IconTpl/icon_bg/equip_flag"), slot3_2.shipId and slot3_2.shipId > 0)
			setActive(findTF(tf(slot1), "IconTpl/mask"), slot3_2.mask)
			onButton(slot0_1, tf(slot1), function ()
				if slot3_2.mask then
					return
				end

				slot0_1:changeEquip(slot3_2)
			end, SFX_PANEL)
		end
	end

	onToggle(slot0_1, slot0_1.equiping, function (slot0)
		slot0_1.equipingFlag = slot0

		if slot0_1.selectedEquip then
			slot0_1:updateQuickPanel(true)
		end
	end, SFX_PANEL)
	triggerToggle(slot0_1.equiping, true)
	onButton(slot0_1, slot0_1.fillter, function ()
		slot0_1.indexData = slot0_1.indexData or {}

		if not slot0_0.EQUIPMENT_INDEX then
			slot0_0.EQUIPMENT_INDEX = Clone(StoreHouseConst.EQUIPMENT_INDEX_COMMON)

			table.removebyvalue(slot0_0.EQUIPMENT_INDEX.customPanels.extraIndex.options, IndexConst.EquipmentExtraEquiping)
			table.removebyvalue(slot0_0.EQUIPMENT_INDEX.customPanels.extraIndex.names, "index_equip")
		end

		slot0_1:emit(ShipMainMediator.OPEN_EQUIPMENT_INDEX, setmetatable({
			indexDatas = Clone(slot0_1.indexData),
			callback = function (slot0)
				local slot1
				slot0_1.indexData.typeIndex = slot0.typeIndex
				slot0_1.indexData.equipPropertyIndex = slot0.equipPropertyIndex
				slot0_1.indexData.equipPropertyIndex2 = slot0.equipPropertyIndex2
				slot0_1.indexData.equipAmmoIndex1 = slot0.equipAmmoIndex1
				slot0_1.indexData.equipAmmoIndex2 = slot0.equipAmmoIndex2
				slot0_1.indexData.equipCampIndex = slot0.equipCampIndex
				slot0_1.indexData.rarityIndex = slot0.rarityIndex
				slot0_1.indexData.extraIndex = slot0.extraIndex
				slot1 = underscore(slot0_1.indexData):chain():keys():all(function (slot0)
					return slot0_1.indexData[slot0] == slot0_0.EQUIPMENT_INDEX.customPanels[slot0].options[1]
				end):value()

				setActive(findTF(slot0_1.fillter, "on"), not slot1)
				setActive(findTF(slot0_1.fillter, "off"), slot1)
				slot0_1:updateQuickPanel(true)
			end
		}, {
			__index = slot0_0.EQUIPMENT_INDEX
		}))
	end, SFX_PANEL)
end

slot0_0.changeEquip = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.selectedEquip.index
	slot3 = slot0:GetShipVO()
	slot4 = {
		quickFlag = true,
		type = EquipmentInfoMediator.TYPE_REPLACE,
		equipmentId = slot1.id,
		shipId = slot3.id,
		pos = slot2,
		oldShipId = slot1.shipId,
		oldPos = slot1.shipPos
	}

	if slot4 then
		if SettingsConst.GetConfigSettingsActivate(SettingsConst.ConfirmOnQuickChangeEquip) then
			slot0:emit(BaseUI.ON_EQUIPMENT, slot4)
		else
			slot5, slot6 = slot3:canEquipAtPos(slot1, slot2)

			if not slot5 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_equipmentInfoLayer_error_canNotEquip", slot6))

				return
			end

			if slot1.shipId then
				slot9, slot10 = ShipStatus.ShipStatusCheck("onModify", getProxy(BayProxy):getShipById(slot1.shipId))

				if not slot9 then
					pg.TipsMgr.GetInstance():ShowTips(slot10)
				else
					slot0:emit(ShipMainMediator.EQUIP_CHANGE_NOTICE, {
						notice = GAME.EQUIP_FROM_SHIP,
						data = slot4
					})
				end
			else
				slot0:emit(ShipMainMediator.EQUIP_CHANGE_NOTICE, {
					notice = GAME.EQUIP_TO_SHIP,
					data = slot4
				})
			end
		end
	end
end

slot0_0.SetShareData = function(slot0, slot1)
	slot0.shareData = slot1
end

slot0_0.GetShipVO = function(slot0)
	if slot0.shareData and slot0.shareData.shipVO then
		return slot0.shareData.shipVO
	end

	return nil
end

slot0_0.OnSelected = function(slot0, slot1)
	if slot1 then
		slot0:OverlayPanel(slot0._parentTf, {
			pbList = {
				slot0.detailPanel:Find("attrs"),
				slot0.detailPanel:Find("equipments"),
				slot0.detailPanel:Find("quick_panel")
			},
			overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
		})
	else
		slot0:UnOverlayPanel(slot0._parentTf, slot0.mainPanel)
	end

	slot0.onSelected = slot1

	if slot0.onSelected and slot0.selectedEquip then
		slot0:selectedEquipItem(nil)
		slot0:selectedEquipItem(slot0.selectedEquip.index)
	end
end

slot0_0.UpdateUI = function(slot0)
	slot0.searchBar:ClearInputText()

	slot1 = slot0:GetShipVO()

	slot0:UpdateIntimacy(slot1)
	slot0:UpdateDetail(slot1)
	slot0:UpdateEquipments(slot1)
	slot0:UpdateLock()
	slot0:UpdatePreferenceTag()

	slot0.activeRandomFlag = not slot1:isActivityNpc()

	setActive(slot0.randomFlagToggle, slot0.activeRandomFlag)
	triggerToggle(slot0.randomFlagToggle, slot1:getRandomFlag())
end

slot0_0.UpdateIntimacy = function(slot0, slot1)
	setActive(slot0.intimacyTF, not LOCK_PROPOSE)
	setIntimacyIcon(slot0.intimacyTF, slot1:getIntimacyIcon())
end

slot0_0.UpdateDetail = function(slot0_1, slot1)
	local slot2
	slot0_1.shipDetailLogicPanel:flush(slot1)

	slot2 = slot0_1.shipDetailLogicPanel.attrs:Find("icons/hunting_range/bg")

	removeOnButton(slot2)

	if table.contains(ShipType.SubShipType, slot1:getShipType()) then
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(ShipViewConst.DISPLAY_HUNTING_RANGE, true)
		end, SFX_PANEL)
	end

	if not HXSet.isHxSkin() then
		setActive(slot0_1.fashionToggle, slot0_1.shareData:HasFashion())
	else
		setActive(slot0_1.fashionToggle, false)
	end

	slot0_1:UpdateFashionTag()
	setActive(slot0_1.profileBtn, not slot1:isActivityNpc())
end

slot0_0.UpdateFashionTag = function(slot0)
	setActive(slot0.fashionTag, #PaintingGroupConst.GetPaintingNameListByShipVO(slot0:GetShipVO()) > 0)
end

slot0_0.UpdateEquipments = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot8, slot12, slot5_1, slot6_1_1, slot7_1
	slot0_1:clearListener()
	removeAllChildren(slot0_1.equipmentsGrid)

	slot2 = slot1:getActiveEquipments()
	slot0_1.equipItems = {}

	for slot6_1, slot7 in ipairs(slot1.equipments) do
		local slot9_1, slot10_1, slot11_1
		slot8 = slot2[slot6_1]
		slot9_1 = nil
		slot10_1 = slot6_1
		slot11_1 = nil

		if slot7 then
			slot9_1 = cloneTplTo(slot0_1.detailEquipmentTpl, slot0_1.equipmentsGrid)
			slot11_1 = {
				empty = false,
				tf = slot9_1,
				index = slot10_1
			}

			table.insert(slot0_1.equipItems, slot11_1)
			updateEquipment(slot9_1:Find("IconTpl"), slot7)
			onButton(slot0_1, slot9_1, function ()
				if slot0_1.isShowQuick then
					slot0_1:selectedEquipItem(slot10_1)
				else
					slot0_1:emit(BaseUI.ON_EQUIPMENT, {
						type = EquipmentInfoMediator.TYPE_SHIP,
						shipId = slot0_1:GetShipVO().id,
						pos = slot6_1
					})
				end
			end, SFX_UI_DOCKYARD_EQUIPADD)
		else
			slot9_1 = cloneTplTo(slot0_1.emptyGridTpl, slot0_1.equipmentsGrid)
			slot11_1 = {
				empty = true,
				tf = slot9_1,
				index = slot10_1
			}

			table.insert(slot0_1.equipItems, slot11_1)
			onButton(slot0_1, slot9_1, function ()
				if slot0_1.isShowQuick then
					slot0_1:selectedEquipItem(slot10_1)
				else
					slot0_1:emit(ShipViewConst.SWITCH_TO_PAGE, ShipViewConst.PAGE.EQUIPMENT)
				end
			end, SFX_UI_DOCKYARD_EQUIPADD)
		end

		slot12 = GetOrAddComponent(slot9_1, typeof(EventTriggerListener))

		slot12:AddPointDownFunc(function ()
			if slot9_1 and not slot0_1.isShowQuick then
				LeanTween.delayedCall(go(slot9_1), 1, System.Action(function ()
					slot0_1.selectedEquip = slot11_1

					triggerToggle(slot0_1.showQuickBtn, true)
				end))
			end
		end)
		slot12:AddPointUpFunc(function ()
			if slot9_1 and LeanTween.isTweening(go(slot9_1)) then
				LeanTween.cancel(go(slot9_1))
			end
		end)
	end

	slot3, slot4 = ShipStatus.ShipStatusCheck("onModify", slot0_1:GetShipVO())

	if not slot3 then
		triggerToggle(slot0_1.showQuickBtn, false)
	elseif slot1.id ~= slot0_1.lastShipVo and slot0_1.isShowQuick then
		onNextTick(function ()
			triggerToggle(slot0_1.showQuickBtn, false)
			triggerToggle(slot0_1.showQuickBtn, true)
		end)
	elseif slot0_1.selectedEquip and slot0_1.isShowQuick then
		slot0_1:selectedEquipItem(nil)
		slot0_1:selectedEquipItem(slot0_1.selectedEquip.index)
	end

	slot0_1.lastShipVo = slot1.id
	slot5_1, slot6_1_1 = slot1:IsSpweaponUnlock()

	setActive(slot0_1.spWeaponSlot:Find("Lock"), not slot5_1)

	slot7_1 = slot1:GetSpWeapon()

	setActive(slot0_1.spWeaponSlot:Find("Icon"), slot7_1)
	setActive(slot0_1.spWeaponSlot:Find("IconShadow"), slot7_1)

	if slot7_1 then
		UpdateSpWeaponSlot(slot0_1.spWeaponSlot, slot7_1)
	end

	onButton(slot0_1, slot0_1.spWeaponSlot, function ()
		if not slot5_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n(slot6_1_1))

			return
		elseif slot7_1 then
			slot0_1:emit(BaseUI.ON_SPWEAPON, {
				type = EquipmentInfoMediator.TYPE_SHIP,
				shipId = slot0_1:GetShipVO().id
			})
		else
			slot0_1:emit(ShipViewConst.SWITCH_TO_PAGE, ShipViewConst.PAGE.EQUIPMENT)
		end
	end, SFX_PANEL)
end

slot0_0.selectedEquipItem = function(slot0, slot1)
	if not slot1 then
		if slot0.selectedEquip then
			slot0.selectedEquip = nil
			slot0.showEquipItem = nil
		end
	else
		slot0.selectedEquip = slot0.equipItems[slot1]
	end

	if slot0.isShowQuick then
		slot0:updateQuickPanel()
	end
end

slot0_0.updateQuickPanel = function(slot0, slot1)
	setActive(slot0.selectTitle, not slot0.selectedEquip)

	if slot0.isShowQuick and slot0.selectedEquip then
		if slot0.selectedEquip ~= slot0.showEquipItem or slot1 then
			slot0.showEquipItem = slot0.selectedEquip

			slot0:updateQuickEquipments()
		end
	else
		slot0:setListCount(0, 0)
		setActive(slot0.emptyTitle, false)
	end

	if slot0.equipItems then
		for slot5 = 1, #slot0.equipItems do
			if slot0.selectedEquip and slot0.selectedEquip.index == slot5 then
				setActive(findTF(slot0.equipItems[slot5].tf, "selected"), true)
			else
				setActive(findTF(slot0.equipItems[slot5].tf, "selected"), false)
			end
		end
	end
end

slot0_0.updateQuickEquipments = function(slot0)
	slot0:setListCount(0, 0)

	slot0.fillterEquipments = slot0:getEquipments()

	setActive(slot0.emptyTitle, false)

	if slot0.selectedEquip and slot0.selectedEquip.empty then
		setActive(slot0.emptyTitle, #slot0.fillterEquipments == 0)
	end

	slot0:setListCount(#slot0.fillterEquipments + (slot0.selectedEquip.empty and 0 or 1), 0)
end

slot0_0.setListCount = function(slot0, slot1, slot2)
	if slot0.onSelected and isActive(slot0._tf) and slot0.list then
		slot0.list:SetTotalCount(slot1, slot2)
	end
end

slot0_0.getEquipments = function(slot0_1)
	local slot1, slot6, slot7, slot8, slot9, slot11, slot2_1
	slot1 = getProxy(BayProxy)
	slot2_1 = slot0_1:GetShipVO()
	slot6 = getProxy(EquipmentProxy):getEquipmentsByFillter(slot2_1:getShipType(), pg.ship_data_template[slot2_1.configId]["equip_" .. slot0_1.selectedEquip.index])
	slot7 = slot0_1.searchBar:GetInputText()

	if slot0_1.equipingFlag then
		slot11 = function(slot0, slot1)
			return slot2_1.id ~= slot1 and not slot2_1:isForbiddenAtPos(slot0, slot0_1.selectedEquip.index)
		end

		for slot11, slot12 in ipairs(slot1:getEquipsInShips(slot11)) do
			if slot7 == "" or slot12:IsMatchKey(slot7) then
				table.insert(slot6, slot12)
			end
		end
	end

	slot8 = {}
	slot9 = {
		slot0_1.indexData.equipPropertyIndex,
		slot0_1.indexData.equipPropertyIndex2
	}

	for slot13, slot14 in pairs(slot6) do
		if slot0_1:checkFillter(slot14, slot9) and (slot7 == "" or slot14:IsMatchKey(slot7)) then
			table.insert(slot8, slot14)
		end
	end

	_.each(slot8, function (slot0)
		if not slot2_1:canEquipAtPos(slot0, slot0_1.selectedEquip.index) then
			slot0.mask = true
		end
	end)
	table.sort(slot8, CompareFuncs(slot1_0.sortFunc(slot1_0.sort[1], false)))

	return slot8
end

slot0_0.checkFillter = function(slot0, slot1, slot2)
	return (slot1.count > 0 or slot1.shipId and slot0.equipingFlag) and IndexConst.filterEquipByType(slot1, slot0.indexData.typeIndex) and IndexConst.filterEquipByProperty(slot1, slot2) and IndexConst.filterEquipAmmo1(slot1, slot0.indexData.equipAmmoIndex1) and IndexConst.filterEquipAmmo2(slot1, slot0.indexData.equipAmmoIndex2) and IndexConst.filterEquipByCamp(slot1, slot0.indexData.equipCampIndex) and IndexConst.filterEquipByRarity(slot1, slot0.indexData.rarityIndex) and IndexConst.filterEquipByExtra(slot1, slot0.indexData.extraIndex)
end

slot0_0.UpdateLock = function(slot0)
	local slot1
	slot1 = slot0:GetShipVO():GetLockState()

	if slot1 == slot0:GetShipVO().LOCK_STATE_UNLOCK then
		setActive(slot0.lockBtn, true)
		setActive(slot0.unlockBtn, false)
	elseif slot1 == slot0:GetShipVO().LOCK_STATE_LOCK then
		setActive(slot0.lockBtn, false)
		setActive(slot0.unlockBtn, true)
	end
end

slot0_0.displayQuickPanel = function(slot0)
	if not slot0:GetShipVO() then
		return
	end

	slot0.isShowQuick = true

	setActive(slot0.attrs, false)
	setActive(slot0.quickPanel, true)
	slot0:updateQuickPanel()
end

slot0_0.quickSelectEmpty = function(slot0)
	if not slot0.selectedEquip and slot0.equipItems then
		for slot4 = 1, #slot0.equipItems do
			if slot0.equipItems[slot4].empty then
				slot0:selectedEquipItem(slot0.equipItems[slot4].index)

				return
			end
		end
	end
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	setActive(slot0.randomFlagToggle, slot0.activeRandomFlag)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	setActive(slot0.randomFlagToggle, false)
end

slot3 = 0.2

slot0_0.displayRecordPanel = function(slot0_1)
	if not slot0_1:GetShipVO() then
		return
	end

	slot0_1.isShowRecord = true

	setActive(slot0_1.recordPanel, true)
	setActive(slot0_1.attrs, false)

	for slot4_1, slot5 in ipairs(slot0_1.recordBtns) do
		onButton(slot0_1, slot5, function ()
			slot0_1:emit(ShipMainMediator.ON_RECORD_EQUIPMENT, slot0_1:GetShipVO().id, slot4_1, 1)
		end, SFX_PANEL)
	end

	for slot4_1_1, slot5 in ipairs(slot0_1.equipRecordBtns) do
		onButton(slot0_1, slot5, function ()
			slot0_1:emit(ShipMainMediator.ON_RECORD_EQUIPMENT, slot0_1:GetShipVO().id, slot4_1_1, 2)
		end, SFX_PANEL)
	end

	for slot4, slot5 in ipairs(slot0_1.recordEquipmentsTFs) do
		slot0_1:UpdateRecordEquipments(slot4)
	end

	slot0_1:UpdateRecordSpWeapons()
end

slot0_0.CloseRecordPanel = function(slot0, slot1)
	if slot1 then
		slot0.isShowRecord = nil

		setActive(slot0.recordPanel, false)

		if not slot0.isShowRecord and not slot0.isShowQuick then
			setActive(slot0.attrs, true)
		end
	else
		triggerToggle(slot0.showRecordBtn, false)
	end
end

slot0_0.CloseQuickPanel = function(slot0)
	slot0.isShowQuick = nil

	slot0:selectedEquipItem(nil)

	slot0.showEquipItem = nil

	if slot0.list then
		slot0:setListCount(0, 0)
	end

	setActive(slot0.quickPanel, false)

	if not slot0.isShowRecord and not slot0.isShowQuick then
		setActive(slot0.attrs, true)
	end

	slot0:updateQuickPanel()
end

slot0_0.UpdateRecordEquipments = function(slot0, slot1)
	local slot9, slot12, slot13, slot14, slot15, slot19
	slot2 = slot0.recordEquipmentsTFs[slot1]
	slot4 = slot0:GetShipVO():getEquipmentRecord(slot0.shareData.player.id)[slot1] or {}

	for slot8 = 1, 5 do
		slot9 = tonumber(slot4[slot8])
		slot10 = slot9 and slot9 ~= -1
		slot11 = slot2:Find("equipment_" .. slot8)
		slot12 = slot11:Find("empty")
		slot13 = slot11:Find("info")

		setActive(slot13, slot10)
		setActive(slot12, not slot10)

		if slot10 then
			slot14 = slot0.equipmentProxy:getEquipmentById(slot9)
			slot15 = slot0:GetShipVO().equipments[slot8]
			slot17 = not (slot15 and slot15.id == slot9 or false) and (not slot14 or slot14.count <= 0)

			setActive(slot13:Find("tip"), slot17)

			slot19 = slot13:Find("IconTpl")

			updateEquipment(slot19, Equipment.New({
				id = slot9
			}))

			if slot17 then
				onButton(slot0, slot13, function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_quick_change_nofreeequip"))
				end, SFX_PANEL)
			end
		else
			removeOnButton(slot13)
		end
	end
end

slot0_0.UpdateRecordSpWeapons = function(slot0_1, slot1_1)
	local slot2_1
	if LOCK_SP_WEAPON then
		return
	end

	slot2_1 = slot0_1:GetShipVO()
	slot2_1 = slot2_1:GetSpWeaponRecord(slot0_1.shareData.player.id)

	table.Foreach(slot0_1.recordBars, function (slot0, slot1)
		local slot2, slot3, slot5, slot7, slot8
		if slot1_1 and slot0 ~= slot1_1 then
			return
		end

		slot2 = slot2_1[slot0]
		slot3 = slot1:Find("SpSlot")

		setActive(slot3:Find("Lock"), not slot0_1:GetShipVO():IsSpweaponUnlock())
		setActive(slot3:Find("Icon"), slot2)
		setActive(slot3:Find("IconShadow"), slot2)

		if slot2 then
			UpdateSpWeaponSlot(slot3, slot2)

			slot5 = slot0_1:GetShipVO():GetSpWeapon()
			slot7 = slot2:GetConfigID() ~= (slot5 and slot5:GetConfigID() or 0)

			if slot7 then
				slot8 = getProxy(EquipmentProxy):GetSameTypeSpWeapon(slot2)

				if slot8 and slot8:GetConfigID() == slot2:GetConfigID() then
					slot7 = false
				end
			end

			setActive(slot3:Find("Icon/tip"), slot7)

			if slot7 then
				onButton(slot0_1, slot3, function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_quick_change_nofreeequip"))
				end, SFX_PANEL)
			else
				removeOnButton(slot3)
			end
		else
			removeOnButton(slot3)
		end
	end)
end

slot0_0.UpdatePreferenceTag = function(slot0)
	triggerToggle(slot0.commonTagToggle, slot0:GetShipVO().preferenceTag == Ship.PREFERENCE_TAG_COMMON)
end

slot0_0.DoLeveUpAnim = function(slot0, slot1, slot2, slot3)
	slot0.shipDetailLogicPanel:doLeveUpAnim(slot1, slot2, slot3)
end

slot0_0.clearListener = function(slot0)
	local slot5
	if slot0.equipItems then
		for slot4 = 1, #slot0.equipItems do
			slot5 = slot0.equipItems[slot4].tf

			if slot5 then
				ClearEventTrigger(GetOrAddComponent(go(slot5), typeof(EventTriggerListener)))
				removeOnButton(go(slot5))
			end
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	setParent(slot0.randomFlagToggle, slot0._tf)
	slot0:clearListener()
	removeAllChildren(slot0.equipmentsGrid)

	if slot0.list then
		slot1 = slot0.list

		slot1:SetTotalCount(0)

		slot0.list.onUpdateItem = function()
		end
	end

	slot0.destroy = true

	if slot0.recordPanel then
		if LeanTween.isTweening(go(slot0.recordPanel)) then
			LeanTween.cancel(go(slot0.recordPanel))
		end

		slot0.recordPanel = nil
	end

	slot0.shipDetailLogicPanel:clear()
	slot0.shipDetailLogicPanel:detach()

	slot0.shareData = nil

	if slot0.searchBar then
		slot0.searchBar:Dispose()

		slot0.searchBar = nil
	end
end

return slot0_0
