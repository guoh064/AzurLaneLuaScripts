local slot0_0, slot1_0, slot2_0
slot0_0 = class("StoreHouseSceneTransformVer", import("view.base.BaseUI"))
slot1_0 = require("view.equipment.EquipmentSortCfg")
slot2_0 = 0

slot0_0.getUIName = function(slot0)
	return "StoreHouseUI"
end

slot0_0.init = function(slot0)
	local slot1, slot3
	slot1 = slot0.contextData
	slot0.topItems = slot0._tf:Find("topItems")
	slot0.equipmentView = slot0._tf:Find("adapt/equipment_scrollview")
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.topPanel = slot0.blurPanel:Find("adapt/top")

	setActive(slot0.topPanel:Find("buttons"), true)

	slot0.indexBtn = slot0.topPanel:Find("buttons/index_button")
	slot0.sortBtn = slot0.topPanel:Find("buttons/sort_button")
	slot0.sortPanel = slot0.topItems:Find("sort")
	slot0.sortContain = slot0.sortPanel:Find("adapt/mask/panel")
	slot0.sortTpl = slot0.sortContain:Find("tpl")

	setActive(slot0.sortTpl, false)

	slot0.equipSkinFilteBtn = slot0.topPanel:Find("buttons/EquipSkinFilteBtn")
	slot2 = nil
	slot3 = getProxy(SettingsProxy)
	slot0.equipmentView:Find("equipment_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = ((NotchAdapt.CheckNotchRatio == 2 or not slot3:CheckLargeScreen()) and slot0.equipmentView.rect.width > 2000 or NotchAdapt.CheckNotchRatio >= 2) and 8 or 7
	slot0.decBtn = findTF(slot0.topPanel, "buttons/dec_btn")
	slot0.sortImgAsc = findTF(slot0.decBtn, "asc")
	slot0.sortImgDec = findTF(slot0.decBtn, "desc")
	slot0.equipmentBtn = slot0._tf:Find("blur_panel/adapt/left_length/frame/toggle_root/equipment")
	slot0.equipmentSkinBtn = slot0._tf:Find("blur_panel/adapt/left_length/frame/toggle_root/skin")

	setActive(slot0.equipmentBtn.parent, false)

	slot0.filterBusyToggle = slot0._tf:Find("blur_panel/adapt/left_length/frame/toggle_equip")

	setActive(slot0.filterBusyToggle, false)

	slot0.bottomBack = slot0.topItems:Find("adapt/bottom_back")
	slot0.bottomPanel = slot0.bottomBack:Find("types")
	slot0.materialToggle = slot0.bottomPanel:Find("material")
	slot0.weaponToggle = slot0.bottomPanel:Find("weapon")
	slot0.designToggle = slot0.bottomPanel:Find("design")
	slot0.capacityTF = slot0.bottomBack:Find("bottom_left/tip/capcity/Text")

	setActive(slot0.capacityTF.parent, false)

	slot0.tipTF = slot0.bottomBack:Find("bottom_left/tip")
	slot0.tip = slot0.tipTF:Find("label")

	setActive(slot0.tip, false)

	slot0.helpBtn = slot0.topItems:Find("adapt/help_btn")

	setActive(slot0.helpBtn, true)

	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back_btn")
	slot0.selectedMin = defaultValue(slot1.selectedMin, 1)
	slot0.selectedMax = defaultValue(slot1.selectedMax, pg.gameset.equip_select_limit.key_value or 0)
	slot0.selectedIds = Clone(slot1.selectedIds or {})
	slot0.checkEquipment = slot1.onEquipment or function (slot0)
		return true
	end
	slot0.onSelected = slot1.onSelected or function ()
		warning("not implemented.")
	end

	setActive(slot0.bottomBack:Find("dispos"), false)
	setActive(slot0.topItems:Find("adapt/select_panel"), false)

	slot0.selectTransformPanel = slot0.topItems:Find("adapt/select_transform_panel")
	slot0.listEmptyTF = slot0._tf:Find("adapt/empty")

	setActive(slot0.listEmptyTF, false)

	slot0.listEmptyTxt = slot0.listEmptyTF:Find("Text")

	setActive(slot0.bottomBack, false)
	setActive(slot0.selectTransformPanel, true)
	setActive(slot0.indexBtn, false)
	setActive(slot0.sortBtn, false)
	setActive(slot0.equipSkinFilteBtn, false)
	setActive(slot0.equipmentSkinBtn, false)
	setText(slot0.selectTransformPanel:Find("cancel_button/Image"), i18n("msgbox_text_cancel"))
	setText(slot0.selectTransformPanel:Find("confirm_button/Image"), i18n("msgbox_text_confirm"))
end

slot0_0.setSources = function(slot0, slot1)
	slot0.sourceVOs = slot1
end

slot0_0.OnMediatorRegister = function(slot0)
	slot0.warp = slot0.contextData.warp or StoreHouseConst.WARP_TO_WEAPON
	slot0.mode = slot0.contextData.mode or StoreHouseConst.OVERVIEW
	slot0.page = slot2_0
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.backBtn, function ()
		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)

	slot0_1.equipmetItems = {}

	slot0_1:initEquipments()

	slot0_1.asc = slot0_1.contextData.asc or false

	if not slot0_1.contextData.sortData then
		slot0_1.contextData.sortData = slot1_0.sort[1]
	end

	slot0_1.contextData.indexDatas = slot0_1.contextData.indexDatas or {}

	slot0_1:initSort()
	setActive(slot0_1.equipmentView, true)
	slot0_1:filterEquipment()

	slot0_1.equipmentRect.isStart = true

	slot0_1.equipmentRect:EndLayout()
	slot0_1:OverlayPanel(slot0_1.blurPanel)
	slot0_1:OverlayPanel(slot0_1.topItems)
	setActive(slot0_1.sortImgAsc, slot0_1.asc)
	setActive(slot0_1.sortImgDec, not slot0_1.asc)

	if slot0_1.contextData.equipScrollPos then
		slot0_1:ScrollEquipPos(slot0_1.contextData.equipScrollPos.y)
	end

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_equipment.tip
		})
	end, SFX_PANEL)

	slot3 = slot0_1.selectTransformPanel

	onButton(slot0_1, slot3:Find("cancel_button"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)

	slot3 = slot0_1.selectTransformPanel

	onButton(slot0_1, slot3:Find("confirm_button"), function ()
		if slot0_1.contextData.onConfirm(_.map(slot0_1.selectedIds, function (slot0)
			return slot0[1]
		end)) then
			slot0_1:closeView()
		end
	end, SFX_PANEL)
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if isActive(slot0.sortPanel) then
		triggerButton(slot0.sortPanel)

		return
	end

	triggerButton(slot0.backBtn)
end

slot0_0.initSort = function(slot0_1)
	onButton(slot0_1, slot0_1.decBtn, function ()
		slot0_1.asc = not slot0_1.asc
		slot0_1.contextData.asc = slot0_1.asc

		slot0_1:filterEquipment()
	end)
end

slot0_0.initEquipments = function(slot0_1)
	slot0_1.isInitWeapons = true
	slot0_1.equipmentRect = slot0_1.equipmentView:GetComponent("LScrollRect")

	slot0_1.equipmentRect.onInitItem = function(slot0)
		slot0_1:initEquipment(slot0)
	end

	slot0_1.equipmentRect.decelerationRate = 0.07

	slot0_1.equipmentRect.onUpdateItem = function(slot0, slot1)
		slot0_1:updateEquipment(slot0, slot1)
	end

	slot0_1.equipmentRect.onStart = function()
		slot0_1:updateSelected()
	end

	slot0_1.equipmentRect:ScrollTo(0)
end

slot0_0.updateEquipmentCount = function(slot0, slot1)
	local slot4
	slot4 = slot1 or #slot0.loadEquipmentVOs

	slot0.equipmentRect:SetTotalCount(slot4, -1)
	setActive(slot0.listEmptyTF, (slot1 or #slot0.loadEquipmentVOs) <= 0)
	setText(slot0.listEmptyTxt, i18n("list_empty_tip_storehouseui_equip"))
	Canvas.ForceUpdateCanvases()
end

slot0_0.ScrollEquipPos = function(slot0, slot1)
	local slot4, slot5
	slot2 = slot0.equipmentView:Find("equipment_grid"):GetComponent(typeof(GridLayoutGroup))
	slot4 = (slot2.cellSize.y + slot2.spacing.y) * math.ceil(#slot0.loadEquipmentVOs / slot2.constraintCount) - slot2.spacing.y + slot0.equipmentRect.paddingFront + slot0.equipmentRect.paddingEnd
	slot5 = slot4 - slot0.equipmentView.rect.height

	slot0.equipmentRect:ScrollTo((slot1 - slot0.equipmentView.rect.height * 0.5) / (slot5 > 0 and slot5 or slot4))
end

slot0_0.onUIAnimEnd = function(slot0, slot1)
	slot0.onAnimDoneCallback = slot1
end

slot0_0.ExecuteAnimDoneCallback = function(slot0)
	if slot0.onAnimDoneCallback then
		slot0.onAnimDoneCallback()

		slot0.onAnimDoneCallback = nil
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

slot0_0.SelectTransformEquip = function(slot0, slot1, slot2)
	slot3 = false

	if slot0.selectedIds[1] and EquipmentTransformUtil.SameDrop(slot0.selectedIds[1][1], slot1) then
		slot3 = true
	end

	if not slot3 then
		if slot0.contextData.onSelect and not slot0.contextData.onSelect(slot1) then
			return
		end

		table.clean(slot0.selectedIds)
		table.insert(slot0.selectedIds, {
			slot1,
			1
		})
	else
		table.clean(slot0.selectedIds)
	end

	slot0:updateSelected()
end

slot0_0.initEquipment = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = EquipmentItemTransformVer.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if slot2_1.sourceVO == nil then
			return
		end

		slot0_1:SelectTransformEquip(slot2_1.sourceVO, slot2_1.sourceVO.count)
	end, SFX_PANEL)

	slot0_1.equipmetItems[slot1] = slot2_1
end

slot0_0.updateEquipment = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.equipmetItems[slot2]

	if not slot3 then
		slot0:initEquipment(slot2)

		slot3 = slot0.equipmetItems[slot2]
	end

	slot4 = slot0.loadEquipmentVOs[slot1 + 1]

	slot3:update(slot4)

	slot5 = false
	slot6 = 0

	if slot4 then
		for slot10, slot11 in ipairs(slot0.selectedIds) do
			if EquipmentTransformUtil.SameDrop(slot4, slot11[1]) then
				slot5 = true
				slot6 = slot11[2]

				break
			end
		end
	end

	slot3:updateSelected(slot5, slot6)
end

slot0_0.updateSelected = function(slot0)
	for slot4, slot5 in pairs(slot0.equipmetItems) do
		if slot5.sourceVO then
			slot6 = false
			slot7 = 0

			for slot11, slot12 in pairs(slot0.selectedIds) do
				if EquipmentTransformUtil.SameDrop(slot5.sourceVO, slot12[1]) then
					slot6 = true
					slot7 = slot12[2]

					break
				end
			end

			slot5:updateSelected(slot6, slot7)
		end
	end
end

slot0_0.filterEquipment = function(slot0)
	local slot1
	slot1 = slot0.contextData.sortData
	slot0.loadEquipmentVOs = {}

	for slot6, slot7 in pairs(slot0.sourceVOs) do
		if slot7.type ~= DROP_TYPE_EQUIP or slot7.template.count > 0 then
			table.insert(slot0.loadEquipmentVOs, slot7)
		end
	end

	if slot1 then
		table.sort(slot0.loadEquipmentVOs, CompareFuncs(table.mergeArray({
			function (slot0)
				return slot0.type
			end,
			function (slot0)
				return slot0.template.shipId or -1
			end
		}, underscore.map(slot1_0.sortFunc(slot1, slot0.asc), function (slot0_2)
			return function (slot0)
				return slot0_2(slot0.template)
			end
		end))))
	end

	slot0:updateSelected()
	slot0:updateEquipmentCount()
	setActive(slot0.sortImgAsc, slot0.asc)
	setActive(slot0.sortImgDec, not slot0.asc)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
	slot0:UnOverlayPanel(slot0.topItems, slot0._tf)
end

return slot0_0
