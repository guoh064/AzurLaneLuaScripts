local slot0_0
slot0_0 = class("EquipmentInfoLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "EquipmentInfoUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/equipmentinfoui_atlas",
		"equiptype"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.PANEL_DESTROY = "Destroy"
slot0_0.PANEL_REVERT = "Revert"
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

slot0_0.init = function(slot0)
	slot0.toggles = {}

	for slot5, slot6 in ipairs({
		"default",
		"replace",
		"display",
		"destroy",
		"revert"
	}) do
		slot0[slot6 .. "Panel"] = slot0._tf:Find(slot6)
		slot0.toggles[slot6 .. "Panel"] = slot0._tf:Find("toggle_controll/" .. slot6)
	end

	slot0.sample = slot0._tf:Find("sample")

	setActive(slot0.sample, false)
	setActive(slot0.defaultPanel:Find("transform_tip"), false)

	slot0.txtQuickEnable = findTF(slot0._tf, "txtQuickEnable")

	setText(slot0.txtQuickEnable, i18n("ship_equip_check"))

	slot0.equipDestroyConfirmWindow = EquipDestoryConfirmWindow.New(slot0._tf, slot0.event)
end

slot0_0.setEquipment = function(slot0, slot1)
	slot0.equipmentVO = slot1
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

slot0_0.setDestroyCount = function(slot0, slot1)
	slot1 = math.clamp(slot1, 1, slot0.equipmentVO.count)

	if slot0.destroyCount ~= slot1 then
		slot0.destroyCount = slot1

		slot0:updateDestroyCount()
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	setActive(slot0_1.txtQuickEnable, slot0_1.contextData.quickFlag or false)

	slot1 = defaultValue(slot0_1.contextData.type, EquipmentInfoMediator.TYPE_DEFAULT)
	slot0_1.isShowUnique = table.contains(EquipmentInfoMediator.SHOW_UNIQUE, slot1)

	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		if isActive(slot0_1.destroyPanel) then
			triggerToggle(slot0_1.toggles.defaultPanel, true)

			return
		end

		slot0_1:closeView()
	end, SOUND_BACK)
	slot0_1:initAndSetBtn(slot1)

	if slot1 == EquipmentInfoMediator.TYPE_DEFAULT then
		slot0_1:updateOperation1()
	elseif slot1 == EquipmentInfoMediator.TYPE_SHIP then
		slot0_1:updateOperation2()
	elseif slot1 == EquipmentInfoMediator.TYPE_REPLACE then
		slot0_1:updateOperation3()
	elseif slot1 == EquipmentInfoMediator.TYPE_DISPLAY then
		slot0_1:updateOperation4()
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf, {
		staticBlur = true
	})
end

slot0_0.initAndSetBtn = function(slot0_1, slot1)
	local slot2, slot3
	if slot1 == EquipmentInfoMediator.TYPE_DEFAULT or slot1 == EquipmentInfoMediator.TYPE_SHIP then
		slot0_1.defaultEquipTF = slot0_1.defaultPanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.defaultPanel, slot0_0.Middle, "equipment")
		slot0_1.defaultReplaceBtn = slot0_1.defaultPanel:Find("actions/action_button_3")
		slot0_1.defaultDestroyBtn = slot0_1.defaultPanel:Find("actions/action_button_1")
		slot0_1.defaultEnhanceBtn = slot0_1.defaultPanel:Find("actions/action_button_2")
		slot0_1.defaultUnloadBtn = slot0_1.defaultPanel:Find("actions/action_button_4")
		slot0_1.defaultRevertBtn = slot0_1.defaultEquipTF:Find("info/equip/revert_btn")
		slot0_1.defaultTransformTipBar = slot0_1.defaultEquipTF:Find("transform_tip")

		if slot1 == EquipmentInfoMediator.TYPE_DEFAULT and not slot0_1.defaultTransformTipBar then
			slot2 = slot0_1.defaultPanel:Find("transform_tip")

			setParent(slot2, slot0_1.defaultEquipTF)

			slot3 = slot2.sizeDelta
			slot3.y = 0
			slot2.sizeDelta = slot3

			setAnchoredPosition(slot2, Vector2.zero)

			slot0_1.defaultTransformTipBar = slot2
		end

		onButton(slot0_1, slot0_1.defaultReplaceBtn, function ()
			local slot0, slot1
			slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot0_1.shipVO)

			if not slot0 then
				pg.TipsMgr.GetInstance():ShowTips(slot1)

				return
			end

			slot0_1:emit(EquipmentInfoMediator.ON_CHANGE)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.defaultEnhanceBtn, function ()
			local slot0, slot1
			if slot0_1.shipVO then
				slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot0_1.shipVO)

				if not slot0 then
					pg.TipsMgr.GetInstance():ShowTips(slot1)

					return
				end
			end

			slot0_1:emit(EquipmentInfoMediator.ON_INTENSIFY)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.defaultUnloadBtn, function ()
			local slot0, slot1
			slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot0_1.shipVO)

			if not slot0 then
				pg.TipsMgr.GetInstance():ShowTips(slot1)

				return
			end

			slot0_1:emit(EquipmentInfoMediator.ON_UNEQUIP)
		end, SFX_UI_DOCKYARD_EQUIPOFF)
		onButton(slot0_1, slot0_1.defaultDestroyBtn, function ()
			triggerToggle(slot0_1.toggles.destroyPanel, true)

			if not slot0_1.initDestroyPanel then
				slot0_1:initAndSetBtn(slot0_0.PANEL_DESTROY)
			end

			slot0_1:updateEquipmentPanel(slot0_1.destroyEquipTF, slot0_1.equipmentVO)

			if slot0_1.equipmentVO.count > 0 then
				slot0_1:setDestroyCount(1)
			end
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.defaultRevertBtn, function ()
			triggerToggle(slot0_1.toggles.revertPanel, true)

			if not slot0_1.initRevertPanel then
				slot0_1:initAndSetBtn(slot0_0.PANEL_REVERT)
			end

			slot0_1:updateRevertPanel()
		end, SFX_PANEL)
	elseif slot1 == EquipmentInfoMediator.TYPE_REPLACE then
		slot0_1.replaceSrcEquipTF = slot0_1.replacePanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.replacePanel, slot0_0.Left, "equipment")
		slot0_1.replaceDstEquipTF = slot0_1.replacePanel:Find("equipment_on_ship") or slot0_1:cloneSampleTo(slot0_1.replacePanel, slot0_0.Right, "equipment_on_ship")
		slot0_1.replaceCancelBtn = slot0_1.replacePanel:Find("actions/cancel_button")
		slot0_1.replaceConfirmBtn = slot0_1.replacePanel:Find("actions/action_button_2")

		onButton(slot0_1, slot0_1.replaceCancelBtn, function ()
			if isActive(slot0_1.destroyPanel) then
				triggerToggle(slot0_1.toggles.defaultPanel, true)

				return
			end

			slot0_1:closeView()
		end, SFX_CANCEL)
		onButton(slot0_1, slot0_1.replaceConfirmBtn, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1.shipVO:canEquipAtPos(slot0_1.equipmentVO, slot0_1.contextData.pos)

			if not slot0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_equipmentInfoLayer_error_canNotEquip", slot1))

				return
			end

			if slot0_1.contextData.quickCallback then
				slot0_1.contextData.quickCallback()
				slot0_1:closeView()
			else
				slot0_1:emit(EquipmentInfoMediator.ON_EQUIP)
			end
		end, SFX_UI_DOCKYARD_EQUIPADD)
	elseif slot1 == EquipmentInfoMediator.TYPE_DISPLAY then
		slot0_1.displayEquipTF = slot0_1.displayPanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.displayPanel, slot0_0.Middle, "equipment")
		slot0_1.displayMoveBtn = slot0_1.displayPanel:Find("actions/move_button")
		slot0_1.defaultTransformTipBar = slot0_1.displayEquipTF:Find("transform_tip")

		if slot0_1.contextData.showTransformTip and not slot0_1.defaultTransformTipBar then
			slot2 = slot0_1.defaultPanel:Find("transform_tip")

			setParent(slot2, slot0_1.displayEquipTF)

			slot3 = slot2.sizeDelta
			slot3.y = 0
			slot2.sizeDelta = slot3

			setAnchoredPosition(slot2, Vector2.zero)

			slot0_1.defaultTransformTipBar = slot2
		end

		onButton(slot0_1, slot0_1.displayMoveBtn, function ()
			slot0_1:emit(EquipmentInfoMediator.ON_MOVE, slot0_1.shipVO.id)
		end)
	elseif slot1 == slot0_0.PANEL_DESTROY then
		slot0_1.initDestroyPanel = true
		slot0_1.destroyEquipTF = slot0_1.destroyPanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.destroyPanel, slot0_0.Left, "equipment")
		slot0_1.destroyCounter = slot0_1.destroyPanel:Find("destroy")
		slot0_1.destroyValue = slot0_1.destroyCounter:Find("count/number_panel/value")
		slot0_1.destroyLeftButton = slot0_1.destroyCounter:Find("count/number_panel/left")
		slot0_1.destroyRightButton = slot0_1.destroyCounter:Find("count/number_panel/right")
		slot0_1.destroyBonusList = slot0_1.destroyCounter:Find("got/list")
		slot0_1.destroyBonusItem = slot0_1.destroyCounter:Find("got/item")
		slot0_1.destroyCancelBtn = slot0_1.destroyPanel:Find("actions/cancel_button")
		slot0_1.destroyConfirmBtn = slot0_1.destroyPanel:Find("actions/destroy_button")

		onButton(slot0_1, slot0_1.destroyLeftButton, function ()
			slot0_1:setDestroyCount(slot0_1.destroyCount - 1)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.destroyRightButton, function ()
			slot0_1:setDestroyCount(slot0_1.destroyCount + 1)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.destroyCounter:Find("count/max"), function ()
			slot0_1:setDestroyCount(slot0_1.equipmentVO.count)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.destroyCancelBtn, function ()
			triggerToggle(slot0_1.toggles.defaultPanel, true)
		end, SFX_CANCEL)
		onButton(slot0_1, slot0_1.destroyConfirmBtn, function ()
			local slot0
			if not slot0_1:checkOverGold(slot0_1.awards) then
				return
			end

			slot0 = {}

			if slot0_1.equipmentVO:isImportance() then
				table.insert(slot0, function (slot0)
					slot0_1.equipDestroyConfirmWindow:Load()
					slot0_1.equipDestroyConfirmWindow:ActionInvoke("Show", {
						setmetatable({
							count = slot0_1.destroyCount
						}, {
							__index = slot0_1.equipmentVO
						})
					}, slot0)
				end)
			end

			seriesAsync(slot0, function ()
				slot0_1:emit(EquipmentInfoMediator.ON_DESTROY, slot0_1.destroyCount)
			end)
		end, SFX_UI_EQUIPMENT_RESOLVE)
	elseif slot1 == slot0_0.PANEL_REVERT then
		slot0_1.initRevertPanel = true
		slot0_1.revertEquipTF = slot0_1.revertPanel:Find("equipment") or slot0_1:cloneSampleTo(slot0_1.revertPanel, slot0_0.Left, "equipment")
		slot0_1.revertAwardContainer = slot0_1.revertPanel:Find("item_panel/got/list")
		slot0_1.revertCancelBtn = slot0_1.revertPanel:Find("actions/cancel_button")
		slot0_1.revertConfirmBtn = slot0_1.revertPanel:Find("actions/revert_button")
		slot0_1.itemTpl = slot0_1:getTpl("item_panel/got/item", slot0_1.revertPanel)

		onButton(slot0_1, slot0_1.revertCancelBtn, function ()
			triggerToggle(slot0_1.toggles.defaultPanel, true)
		end, SFX_CANCEL)
		onButton(slot0_1, slot0_1.revertConfirmBtn, function ()
			if not slot0_1:checkOverGold(slot0_1.awards) then
				return
			end

			slot0_1:emit(EquipmentInfoMediator.ON_REVERT, slot0_1.equipmentVO.id)
		end, SFX_UI_EQUIPMENT_RESOLVE)
	end
end

slot0_0.updateOperation1 = function(slot0)
	triggerToggle(slot0.toggles.defaultPanel, true)
	slot0:updateEquipmentPanel(slot0.defaultEquipTF, slot0.equipmentVO)
	setActive(slot0.defaultRevertBtn, not LOCK_EQUIP_REVERT and slot0.fromEquipmentView and slot0.equipmentVO:getConfig("level") > 1 and getProxy(BagProxy):getItemCountById(Item.REVERT_EQUIPMENT_ID) > 0)
	setActive(slot0.defaultReplaceBtn, false)
	setActive(slot0.defaultUnloadBtn, false)
	setActive(slot0.defaultDestroyBtn, slot0.contextData.destroy and slot0.equipmentVO.count > 0)
	slot0:UpdateTransformTipBar(slot0.equipmentVO)
end

slot0_0.updateOperation2 = function(slot0)
	local slot1
	triggerToggle(slot0.toggles.defaultPanel, true)
	slot0:updateEquipmentPanel(slot0.defaultEquipTF, slot0.shipVO:getEquip(slot0.contextData.pos))
	setActive(slot0.defaultDestroyBtn, false)
	setActive(slot0.defaultReplaceBtn, true)
	setActive(slot0.defaultUnloadBtn, true)
	setActive(slot0.defaultRevertBtn, false)

	slot1 = slot0.defaultEquipTF:Find("head")

	setActive(slot1, slot0.shipVO)

	if slot0.shipVO then
		setImageSprite(findTF(slot1, "Image"), LoadSprite("qicon/" .. slot0.shipVO:getPainting()))
	end

	if slot0.defaultTransformTipBar then
		setActive(slot0.defaultTransformTipBar, false)
	end
end

slot0_0.updateOperation3 = function(slot0)
	local slot1, slot2, slot3
	triggerToggle(slot0.toggles.replacePanel, true)

	slot1 = slot0.shipVO:getEquip(slot0.contextData.pos)

	if slot1 then
		slot2 = slot1:GetPropertiesInfo()
		slot3 = slot0.equipmentVO:GetPropertiesInfo()

		if EquipType.getCompareGroup(slot1.configId) == EquipType.getCompareGroup(slot0.equipmentVO.configId) then
			Equipment.InsertAttrsCompare(slot2.attrs, slot3.attrs, slot0.shipVO)
		end

		slot0:updateEquipmentPanel(slot0.replaceSrcEquipTF, slot1, slot2)
		slot0:updateEquipmentPanel(slot0.replaceDstEquipTF, slot0.equipmentVO, slot3)
	else
		slot0:updateEquipmentPanel(slot0.replaceSrcEquipTF, slot1)
		slot0:updateEquipmentPanel(slot0.replaceDstEquipTF, slot0.equipmentVO)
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
	slot0:updateEquipmentPanel(slot0.displayEquipTF, slot0.equipmentVO)
	setActive(slot0.displayMoveBtn, slot0.shipVO)

	slot1 = slot0.displayEquipTF:Find("head")

	setActive(slot1, slot0.shipVO)

	if slot0.shipVO then
		setImageSprite(findTF(slot1, "Image"), LoadSprite("qicon/" .. slot0.shipVO:getPainting()))
	end

	slot0:UpdateTransformTipBar(slot0.equipmentVO)
end

slot0_0.updateRevertPanel = function(slot0)
	slot1 = slot0.equipmentVO:GetRootEquipment()
	slot3 = slot1:GetPropertiesInfo()

	Equipment.InsertAttrsCompare(slot0.equipmentVO:GetPropertiesInfo().attrs, slot3.attrs, slot0.shipVO)
	slot0:updateEquipmentPanel(slot0.revertEquipTF, slot1, slot3, slot0.equipmentVO:getConfig("level"))
	slot0:updateOperationAward(slot0.revertAwardContainer, slot0.itemTpl, slot0.equipmentVO:getRevertAwards())
end

slot0_0.updateDestroyCount = function(slot0)
	local slot1, slot2
	slot1 = slot0.destroyCount

	setText(slot0.destroyValue, slot1)

	slot2 = {}
	slot4 = slot0.equipmentVO:getConfig("destory_item") or {}
	slot3 = 0 + (slot0.equipmentVO:getConfig("destory_gold") or 0) * slot1

	for slot9, slot10 in ipairs(slot4) do
		table.insert(slot2, {
			type = DROP_TYPE_ITEM,
			id = slot10[1],
			count = slot10[2] * slot1
		})
	end

	table.insert(slot2, {
		id = 1,
		type = DROP_TYPE_RESOURCE,
		count = slot3
	})
	slot0:updateOperationAward(slot0.destroyBonusList, slot0.destroyBonusItem, slot2)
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

slot0_0.updateEquipmentPanel = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot11, slot13
	slot5 = slot1:Find("info")
	slot6 = slot1:Find("empty")

	setActive(slot5, slot2)
	setActive(slot6, not slot2)

	if slot2 then
		local slot10_1
		slot7 = findTF(slot5, "name")

		setScrollText(findTF(slot7, "mask/Text"), slot2:getConfig("name"))
		setActive(findTF(slot7, "unique"), slot2:isUnique() and slot0.isShowUnique)

		slot8 = findTF(slot5, "equip")

		setImageSprite(findTF(slot8, "bg"), GetSpriteFromAtlas("ui/equipmentinfoui_atlas", "equip_bg_" .. EquipmentRarity.Rarity2Print(slot2:getConfig("rarity"))))
		updateEquipment(slot8, slot2, {
			noIconColorful = true
		})
		setActive(findTF(slot8, "revert_btn"), false)

		slot11 = slot8

		setActive(findTF(slot11, "slv"), slot4 or slot2:getConfig("level") > 1)
		setText(findTF(slot8, "slv/Text"), slot4 and slot4 - 1 or slot2:getConfig("level") - 1)
		setActive(findTF(slot8, "slv/next"), slot4)
		setText(findTF(slot8, "slv/next/Text"), slot2:getConfig("level") - 1)

		slot9 = slot8:Find("tier")

		setActive(slot9, slot2)

		slot10_1 = slot2:getConfig("tech")
		slot10_1 = slot10_1 or 1

		eachChild(slot9, function (slot0)
			setActive(slot0, tostring(slot10_1) == slot0.gameObject.name)
		end)
		setImageSprite(findTF(slot8, "title"), GetSpriteFromAtlas("equiptype", EquipType.type2Tag(slot2:getConfig("type"))))
		setText(slot8:Find("speciality/Text"), slot2:getConfig("speciality") ~= "无" and slot2:getConfig("speciality") or i18n1("—"))

		slot13 = slot5

		updateEquipInfo(slot5.Find(slot13, "attributes/view/content"), slot3 or slot2:GetPropertiesInfo(), slot2:GetSkill(), slot0.shipVO)
	end
end

slot0_0.UpdateTransformTipBar = function(slot0_1, slot1_1)
	local slot2, slot6, slot7, slot3_1
	if not slot0_1.defaultTransformTipBar then
		return
	end

	slot2 = pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getData().level, "EquipmentTransformTreeMediator")
	slot3_1 = EquipmentProxy.GetTransformTargets(Equipment.GetEquipRootStatic(slot1_1.id))

	setActive(slot0_1.defaultTransformTipBar, not LOCK_EQUIPMENT_TRANSFORM and slot2 and #slot3_1 > 0)

	if isActive(slot0_1.defaultTransformTipBar) then
		local slot4_1
		slot4_1 = pg.equip_upgrade_data
		slot6 = slot0_1.defaultTransformTipBar
		slot7 = slot0_1.defaultTransformTipBar

		UIItemList.StaticAlign(slot6:Find("list"), slot7:Find("list/transformTarget"), #slot3_1, function (slot0, slot1_2, slot2)
			local slot3, slot4, slot6
			if slot0 == UIItemList.EventUpdate then
				setActive(slot2:Find("link"), slot1_2 > 0)

				slot4 = slot3_1[slot1_2 + 1]
				slot3 = slot4_1[slot4]
				slot4 = slot3 and slot3.target_id

				if not slot4 then
					setActive(slot2, false)

					return
				end

				slot6 = slot2:Find("item")

				updateDrop(slot6, {
					type = DROP_TYPE_EQUIP,
					id = slot4
				})
				onButton(slot0_1, slot2:Find("item"), function ()
					local slot0
					slot0 = CreateShell(slot1_1)

					if slot0_1.shipVO then
						slot0.shipId = slot0_1.shipVO.id
						slot0.shipPos = slot0_1.contextData.pos
					end

					slot0_1:emit(EquipmentInfoMediator.OPEN_LAYER, Context.New({
						mediator = EquipmentTransformMediator,
						viewComponent = EquipmentTransformLayer,
						data = {
							fromStoreHouse = true,
							formulaId = slot3_1[slot1_2 + 1],
							sourceEquipmentInstance = {
								type = DROP_TYPE_EQUIP,
								id = slot1_1.id,
								template = slot0
							}
						}
					}))
				end, SFX_PANEL)
				slot2:Find("mask/name"):GetComponent("ScrollText"):SetText(Equipment.getConfigData(slot4).name)
			end
		end)
	end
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
	slot0.equipDestroyConfirmWindow:Destroy()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.equipDestroyConfirmWindow:isShowing() then
		slot0.equipDestroyConfirmWindow:Hide()

		return
	end

	if isActive(slot0.destroyPanel) then
		triggerToggle(slot0.toggles.defaultPanel, true)

		return
	end

	slot0:closeView()
end

return slot0_0
