slot0 = class("SpWeaponModifyLayer", BaseUI)

slot0.getUIName = function(slot0)
	return "SpWeaponModifyUI"
end

slot0.init = function(slot0)
	slot0.equipmentPanel = slot0._tf:Find("Main/panel/equipment_panel")
	slot0.materialPanel = slot0._tf:Find("Main/panel/material_panel")
	slot0.equipmentIcon = slot0.equipmentPanel:Find("Icon")
	slot0.equipmentName = slot0.equipmentPanel:Find("Name")
	slot0.attributeList = slot0.equipmentPanel:Find("Attribute/Rect/Attrs")
	slot0.attributeButtons = slot0.equipmentPanel:Find("Attribute/Rect/Buttons")
	slot0.attributeExchangeButton = slot0.attributeButtons:Find("Exchange")
	slot0.attributeDiscardButton = slot0.attributeButtons:Find("Discard")

	setText(slot0.equipmentPanel:Find("Attribute/Text"), i18n("spweapon_ui_transform_attr_text"))
	setText(slot0.attributeExchangeButton:Find("Text"), i18n("spweapon_ui_change_attr"))
	setText(slot0.attributeDiscardButton:Find("Text"), i18n("spweapon_ui_keep_attr"))

	slot0.materialItems = CustomIndexLayer.Clone2Full(slot0.materialPanel:Find("materials/materials"), 3)
	slot0.materialLimit = slot0.materialPanel:Find("materials/limit")
	slot0.materialCostText = slot0.materialPanel:Find("cost/consume")
	slot0.materialStartButton = slot0.materialPanel:Find("start_btn")

	setText(slot0.materialPanel:Find("materials/panel_title"), i18n("spweapon_ui_need_resource"))
	setText(slot0.materialStartButton:Find("Image"), i18n("spweapon_ui_transform"))
end

slot0.SetSpweaponVO = function(slot0, slot1)
	slot0.spWeaponVO = slot1
end

slot0.SetItems = function(slot0, slot1)
	slot0.itemVOs = slot1
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:closeView()
	end)
	slot0_1:UpdateView()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.ResetMaterialMask = function(slot0)
	slot0.confirmUpgrade = nil
end

slot0.UpdateView = function(slot0_1)
	local slot7, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	setText(slot0_1.equipmentName, slot0_1.spWeaponVO:GetName())

	slot1_1 = slot0_1.spWeaponVO:GetUpgradeConfig()

	table.Foreach(slot0_1.materialItems, function (slot0, slot1)
		local slot2, slot4, slot5
		slot2 = slot1_1.reset_use_item[slot0]

		setActive(slot1:Find("Off"), not slot2)
		setActive(slot1:Find("Icon"), slot2)

		if slot2 then
			local slot3_2, slot7_2
			slot3_2 = {
				id = slot2[1],
				count = slot2[2],
				type = DROP_TYPE_ITEM
			}

			updateDrop(slot1:Find("Icon"), slot3_2)

			slot4 = defaultValue(slot0_1.itemVOs[slot2[1]], {
				count = 0
			})
			slot5 = slot4.count .. "/" .. slot2[2]

			if slot4.count < slot2[2] then
				slot5 = setColorStr(slot4.count, COLOR_RED) .. "/" .. slot2[2]
			end

			setText(slot1:Find("Icon/icon_bg/count"), slot5)
			onButton(slot0_1, slot1:Find("Icon"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end)

			slot7_2 = slot1:Find("Icon/Click")

			setActive(slot7_2, not slot0_1.confirmUpgrade)
			onButton(slot0_1, slot7_2, function ()
				slot0_1.confirmUpgrade = true

				setActive(slot7_2, not slot0_1.confirmUpgrade)
			end)
		end
	end)
	updateSpWeapon(slot0_1.equipmentIcon, slot0_1.spWeaponVO)

	slot2_1 = slot0_1.spWeaponVO:GetAttributeOptions()
	slot3_1 = slot0_1.spWeaponVO:GetBaseAttributes()
	slot4_1 = slot0_1.spWeaponVO:GetAttributesRange()
	slot5_1 = {
		slot0_1.spWeaponVO:getConfig("attribute_1"),
		slot0_1.spWeaponVO:getConfig("attribute_2")
	}
	slot6_1 = _.any(slot2_1, function (slot0)
		return slot0 > 0
	end)
	slot7 = table.equal(slot3_1, slot4_1)

	setActive(slot0_1.attributeButtons, slot6_1)
	UIItemList.StaticAlign(slot0_1.attributeList, slot0_1.attributeList:GetChild(0), #slot3_1, function (slot0, slot1, slot2)
		local slot4
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1 = slot1 + 1
		slot4 = slot4_1[slot1]

		setText(slot2:Find("Name"), AttributeType.Type2Name(slot5_1[slot1]))
		setText(slot2:Find("Values/Min/Value"), math.min(1, slot4))
		setText(slot2:Find("Values/Max/Value"), slot4)
		setText(slot2:Find("Values/Current/Value1"), slot3_1[slot1])
		setText(slot2:Find("Values/Current/Value2"), slot2_1[slot1])
		setActive(slot2:Find("Values/Current/Symbol"), slot6_1)
		setActive(slot2:Find("Values/Current/Value2"), slot6_1)
	end)
	onButton(slot0_1, slot0_1.materialStartButton, function ()
		if not slot0_1.confirmUpgrade then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_transform_materal_check"))

			return
		end

		slot0_1:emit(SpWeaponModifyMediator.ON_REFORGE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.attributeExchangeButton, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_CONFIRM_REFORGE_SPWEAPON,
			op = SpWeapon.CONFIRM_OP_EXCHANGE,
			attrs = _.map({
				1,
				2
			}, function (slot0)
				return {
					AttributeType.Type2Name(slot5_1[slot0]),
					slot3_1[slot0],
					slot2_1[slot0]
				}
			end),
			onYes = function ()
				slot0_1:emit(SpWeaponModifyMediator.ON_CONFIRM_REFORGE, SpWeapon.CONFIRM_OP_EXCHANGE)
			end
		})
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.attributeDiscardButton, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_CONFIRM_REFORGE_SPWEAPON,
			op = SpWeapon.CONFIRM_OP_DISCARD,
			attrs = _.map({
				1,
				2
			}, function (slot0)
				return {
					AttributeType.Type2Name(slot5_1[slot0]),
					slot3_1[slot0],
					slot2_1[slot0]
				}
			end),
			onYes = function ()
				slot0_1:emit(SpWeaponModifyMediator.ON_CONFIRM_REFORGE, SpWeapon.CONFIRM_OP_DISCARD)
			end
		})
	end, SFX_CANCEL)
	setGray(slot0_1.materialStartButton, slot6_1 or slot7)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
