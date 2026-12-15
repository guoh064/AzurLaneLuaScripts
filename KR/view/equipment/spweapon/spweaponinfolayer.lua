local slot0_0, slot1_0
slot0_0 = class("SpWeaponInfoLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "SpWeaponInfoUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/equipmentinfoui_atlas",
		"equiptype",
		"weaponframes",
		"shiptype"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.Left = 1
slot0_0.Middle = 2
slot0_0.Right = 3
slot0_0.pos = {
	{
		-353,
		30,
		0
	},
	{
		0,
		30,
		0
	},
	{
		353,
		30,
		0
	}
}
slot0_0.TYPE_DEFAULT = 1
slot0_0.TYPE_SHIP = 2
slot0_0.TYPE_REPLACE = 3
slot0_0.TYPE_DISPLAY = 4
slot0_0.SHOW_UNIQUE = {
	1,
	2,
	3,
	4
}

slot0_0.init = function(slot0)
	slot0.toggles = {}

	for slot5, slot6 in ipairs({
		"default",
		"replace",
		"display"
	}) do
		slot0[slot6 .. "Panel"] = slot0._tf:Find(slot6)
		slot0.toggles[slot6 .. "Panel"] = slot0._tf:Find("toggle_controll/" .. slot6)
	end

	Canvas.ForceUpdateCanvases()

	slot0.sample = slot0._tf:Find("sample")

	setActive(slot0.sample, false)

	slot0.txtQuickEnable = findTF(slot0._tf, "txtQuickEnable")

	setText(slot0.txtQuickEnable, i18n("ship_equip_check"))
	setText(slot0._tf:Find("sample/empty/Text"), i18n("spweapon_ui_empty"))
end

slot0_0.setEquipment = function(slot0, slot1, slot2)
	slot0.equipmentVO = slot1
	slot0.oldEquipmentVO = slot2
end

slot0_0.setShip = function(slot0, slot1, slot2)
	slot0.shipVO = slot1
	slot0.oldShipVO = slot2
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.checkOverGold = function(slot0, slot1)
	if slot0.player:GoldMax(_.detect(slot1, function (slot0)
		return slot0.type == DROP_TYPE_RESOURCE and slot0.id == 1
	end).count or 0) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_destroy"))

		return false
	end

	return true
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	setActive(slot0_1.txtQuickEnable, slot0_1.contextData.quickFlag or false)

	slot1 = defaultValue(slot0_1.contextData.type, slot0_0.TYPE_DEFAULT)
	slot0_1.isShowUnique = table.contains(slot0_0.SHOW_UNIQUE, slot1)

	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	slot0_1:initAndSetBtn(slot1)

	if slot1 == slot0_0.TYPE_DEFAULT then
		slot0_1:updateOperation1()
	elseif slot1 == slot0_0.TYPE_SHIP then
		slot0_1:updateOperation2()
	elseif slot1 == slot0_0.TYPE_REPLACE then
		slot0_1:updateOperation3()
	elseif slot1 == slot0_0.TYPE_DISPLAY then
		slot0_1:updateOperation4()
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf, {
		staticBlur = true
	})
end

slot1_0 = {
	{
		"Enhance",
		"msgbox_text_noPos_intensify"
	},
	{
		"Replace",
		"msgbox_text_replace"
	},
	{
		"Unload",
		"msgbox_text_unload"
	},
	{
		"Modify",
		"msgbox_text_modify"
	}
}

slot0_0.initAndSetBtn = function(slot0_1, slot1)
	if slot1 == slot0_0.TYPE_DEFAULT or slot1 == slot0_0.TYPE_SHIP then
		slot0_1.defaultEquipTF = slot0_1.defaultPanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.defaultPanel, slot0_0.Middle, "equipment")

		table.Foreach(slot1_0, function (slot0, slot1)
			local slot2
			slot2 = slot0_1.defaultPanel:Find("actions/action_button_" .. slot0)
			slot0_1["default" .. slot1[1] .. "Btn"] = slot2

			setText(slot2:GetChild(0), i18n(slot1[2]))
		end)
		onButton(slot0_1, slot0_1.defaultReplaceBtn, function ()
			slot0_1:emit(SpWeaponInfoMediator.ON_CHANGE)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.defaultEnhanceBtn, function ()
			slot0_1:emit(SpWeaponInfoMediator.ON_INTENSIFY)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.defaultUnloadBtn, function ()
			slot0_1:emit(SpWeaponInfoMediator.ON_UNEQUIP)
		end, SFX_UI_DOCKYARD_EQUIPOFF)
		onButton(slot0_1, slot0_1.defaultModifyBtn, function ()
			slot0_1:emit(SpWeaponInfoMediator.ON_MODIFY)
		end, SFX_PANEL)
	elseif slot1 == slot0_0.TYPE_REPLACE then
		slot0_1.replaceSrcEquipTF = slot0_1.replacePanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.replacePanel, slot0_0.Left, "equipment")
		slot0_1.replaceDstEquipTF = slot0_1.replacePanel:Find("equipment_on_ship") or slot0_1:cloneSampleTo(slot0_1.replacePanel, slot0_0.Right, "equipment_on_ship")
		slot0_1.replaceCancelBtn = slot0_1.replacePanel:Find("actions/cancel_button")
		slot0_1.replaceConfirmBtn = slot0_1.replacePanel:Find("actions/action_button_2")

		setText(slot0_1.replaceConfirmBtn:Find("label"), i18n("msgbox_text_confirm"))
		setText(slot0_1.replaceCancelBtn:Find("label"), i18n("msgbox_text_cancel"))
		onButton(slot0_1, slot0_1.replaceCancelBtn, function ()
			slot0_1:closeView()
		end, SFX_CANCEL)
		onButton(slot0_1, slot0_1.replaceConfirmBtn, function ()
			if slot0_1.contextData.quickCallback then
				slot0_1.contextData.quickCallback()
				slot0_1:closeView()
			else
				slot0_1:emit(SpWeaponInfoMediator.ON_EQUIP)
			end
		end, SFX_UI_DOCKYARD_EQUIPADD)
	elseif slot1 == slot0_0.TYPE_DISPLAY then
		slot0_1.displayEquipTF = slot0_1.displayPanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.displayPanel, slot0_0.Middle, "equipment")
		slot0_1.displayMoveBtn = slot0_1.displayPanel:Find("actions/move_button")

		setText(slot0_1.displayMoveBtn:Find("label"), i18n("msgbox_text_equipdetail"))
		onButton(slot0_1, slot0_1.displayMoveBtn, function ()
			slot0_1:emit(SpWeaponInfoMediator.ON_MOVE, slot0_1.shipVO.id)
		end)
	end
end

slot0_0.updateOperation1 = function(slot0)
	local slot1, slot2, slot8
	triggerToggle(slot0.toggles.defaultPanel, true)

	if not slot0.equipmentVO then
		slot1 = slot0.contextData.spWeaponUid

		if slot1 then
			slot0.equipmentVO = getProxy(EquipmentProxy):GetSpWeaponByUid(slot1)

			if not slot0.equipmentVO then
				slot2 = getProxy(BayProxy)

				for slot6, slot7 in pairs(slot2:getRawData()) do
					slot8 = slot7:GetSpWeapon()

					if slot8 and slot8:GetUID() == slot1 then
						slot0.shipVO = slot2:getShipById(slot6)
						slot0.equipmentVO = slot0.shipVO:GetSpWeapon()
						slot0.contextData.shipId = slot6
						slot0.contextData.type = slot0_0.TYPE_SHIP
					end
				end
			end
		end
	end

	slot0:updateEquipmentPanel(slot0.defaultEquipTF, slot0.equipmentVO, SpWeaponHelper.TransformNormalInfo(slot0.equipmentVO))
	setActive(slot0.defaultEnhanceBtn, true)
	setActive(slot0.defaultReplaceBtn, false)
	setActive(slot0.defaultUnloadBtn, false)
	setActive(slot0.defaultModifyBtn, true)
end

slot0_0.updateOperation2 = function(slot0)
	local slot2
	triggerToggle(slot0.toggles.defaultPanel, true)

	slot1 = slot0.shipVO:GetSpWeapon()

	slot0:updateEquipmentPanel(slot0.defaultEquipTF, slot1, SpWeaponHelper.TransformNormalInfo(slot1))
	setActive(slot0.defaultEnhanceBtn, true)
	setActive(slot0.defaultReplaceBtn, true)
	setActive(slot0.defaultUnloadBtn, true)
	setActive(slot0.defaultModifyBtn, true)

	slot2 = slot0.defaultEquipTF:Find("head")

	setActive(slot2, slot0.shipVO)

	if slot0.shipVO then
		setImageSprite(findTF(slot2, "Image"), LoadSprite("qicon/" .. slot0.shipVO:getPainting()))
	end
end

slot0_0.updateOperation3 = function(slot0)
	local slot1, slot2
	triggerToggle(slot0.toggles.replacePanel, true)

	slot1 = slot0.equipmentVO

	if slot1 then
		slot2, slot3 = SpWeaponHelper.CompareNormalInfo(slot1, slot0.oldEquipmentVO)

		slot0:updateEquipmentPanel(slot0.replaceSrcEquipTF, slot1, slot2)
		slot0:updateEquipmentPanel(slot0.replaceDstEquipTF, slot0.oldEquipmentVO, slot3)
	else
		slot0:updateEquipmentPanel(slot0.replaceSrcEquipTF, nil)
		slot0:updateEquipmentPanel(slot0.replaceDstEquipTF, slot0.oldEquipmentVO, SpWeaponHelper.TransformNormalInfo(slot0.oldEquipmentVO))
	end

	slot2 = slot0.replaceDstEquipTF:Find("head")

	setActive(slot2, slot0.oldShipVO)

	if slot0.oldShipVO then
		setImageSprite(findTF(slot2, "Image"), LoadSprite("qicon/" .. slot0.oldShipVO:getPainting()))
	end
end

slot0_0.updateOperation4 = function(slot0)
	local slot1
	triggerToggle(slot0.toggles.displayPanel, true)
	slot0:updateEquipmentPanel(slot0.displayEquipTF, slot0.equipmentVO, SpWeaponHelper.TransformNormalInfo(slot0.equipmentVO))
	setActive(slot0.displayMoveBtn, slot0.shipVO)

	slot1 = slot0.displayEquipTF:Find("head")

	setActive(slot1, slot0.shipVO)

	if slot0.shipVO then
		setImageSprite(findTF(slot1, "Image"), LoadSprite("qicon/" .. slot0.shipVO:getPainting()))
	end
end

slot0_0.updateOperationAward = function(slot0_1, slot1, slot2, slot3)
	local slot8
	slot0_1.awards = slot3

	if slot1.childCount == 0 then
		for slot7 = 1, #slot3 do
			cloneTplTo(slot2, slot1)
		end
	end

	for slot7 = 1, #slot3 do
		local slot9_1
		slot8 = slot1:GetChild(slot7 - 1)
		slot9_1 = slot3[slot7]

		updateDrop(slot8, slot9_1)
		onButton(slot0_1, slot8, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot9_1)
		end, SFX_PANEL)
		setText(findTF(slot8, "name_panel/name"), getText(findTF(slot8, "name")))
		setText(findTF(slot8, "name_panel/number"), " x " .. getText(findTF(slot8, "icon_bg/count")))
		setActive(findTF(slot8, "icon_bg/count"), false)
	end
end

slot0_0.updateEquipmentPanel = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot7, slot8, slot10, slot9_1
	slot4 = slot1:Find("info")
	slot5 = slot1:Find("empty")

	setActive(slot4, slot2)
	setActive(slot5, not slot2)

	if not slot2 then
		return
	end

	setScrollText(findTF(findTF(slot4, "name"), "mask/Text"), slot2:GetName())

	slot7 = findTF(slot4, "equip")

	setImageSprite(findTF(slot7, "bg"), GetSpriteFromAtlas("ui/equipmentinfoui_atlas", "equip_bg_" .. ItemRarity.Rarity2Print(slot2:GetRarity())))
	updateSpWeapon(slot7, slot2, {
		noIconColorful = true
	})
	setActive(findTF(slot7, "slv"), slot2:GetLevel() > 1)
	setText(findTF(slot7, "slv/Text"), slot2:GetLevel() - 1)
	setActive(findTF(slot7, "slv/next"), false)
	setText(findTF(slot7, "slv/next/Text"), slot2:GetLevel() - 1)

	slot8 = slot7:Find("tier")

	setActive(slot8, slot2)

	slot9_1 = slot2:GetTechTier()

	eachChild(slot8, function (slot0)
		setActive(slot0, tostring(slot9_1) == slot0.gameObject.name)
	end)
	updateSpWeaponInfo(slot4:Find("attributes/view/content"), slot3, slot2:GetSkillGroup())

	slot10 = slot1:Find("info/unique")

	setActive(slot10, slot2:IsUnique())

	if slot2:IsUnique() then
		slot0:updateUnique(slot10, slot2)
	end
end

slot0_0.updateUnique = function(slot0_1, slot1, slot2)
	local slot3, slot4_1, slot6_1
	slot3 = slot1:Find("btn_skip")
	slot4_1 = slot2:GetUniqueShips()
	slot6_1 = Ship.New({
		configId = ShipGroup.getDefaultShipConfig(slot2:GetUniqueGroup()).id
	})

	setImageSprite(slot1:Find("head/icon"), LoadSprite("SquareIcon/" .. slot6_1:getPainting()))
	setText(slot1:Find("title"), i18n("spweapon_unique_title"))
	setText(slot1:Find("btn_skip/text"), i18n("spweapon_tip_jump"))
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(SpWeaponInfoMediator.ON_SKIP_UNIQUE_SHIPS, {
			shipId = slot6_1.id,
			shipVOs = slot4_1
		})
	end)
end

slot0_0.cloneSampleTo = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = cloneTplTo(slot0.sample, slot1, slot3)
	slot5.localPosition = Vector3.New(slot0_0.pos[slot2][1], slot0_0.pos[slot2][2], slot0_0.pos[slot2][3])

	if slot4 then
		slot5:SetSiblingIndex(slot4)
	end

	return slot5
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

return slot0_0
