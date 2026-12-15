local slot0_0
slot0_0 = class("MetaCharacterRepairLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "MetaCharacterRepairUI"
end

slot0_0.init = function(slot0)
	slot0:initTipText()
	slot0:initData()
	slot0:findUI()
	slot0:addListener()

	for slot4, slot5 in ipairs(MetaCharacterConst.REPAIR_ATTRS) do
		if not slot0.curMetaCharacterVO:getAttrVO(slot5):isLock() then
			triggerToggle(slot0.attrTFList[slot5], true)

			break
		end
	end
end

slot0_0.didEnter = function(slot0)
	slot0:doRepairProgressPanelAni()
	slot0:updateAttrListPanel()
	slot0:updateRepairBtn()
	slot0:updateDetailPanel()
	slot0:TryPlayGuide()
end

slot0_0.willExit = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.repairEffectBoxPanel) then
		slot0:closeRepairEffectBoxPanel()

		return
	elseif isActive(slot0.detailPanel) then
		slot0:closeDetailPanel()

		return
	else
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	end
end

slot0_0.initTipText = function(slot0)
	local slot2, slot3, slot4
	slot2 = slot0._tf:Find("Repair/AttrListPanel/AttrItemContainer/AttrItemTorpedo/SelectedPanel/AttrRepairTipText")
	slot3 = slot0._tf:Find("Repair/AttrListPanel/AttrItemContainer/AttrItemAir/SelectedPanel/AttrRepairTipText")
	slot4 = slot0._tf:Find("Repair/AttrListPanel/AttrItemContainer/AttrItemReload/SelectedPanel/AttrRepairTipText")

	setText(slot0._tf:Find("Repair/AttrListPanel/AttrItemContainer/AttrItemCannon/SelectedPanel/AttrRepairTipText"), i18n("meta_repair"))
	setText(slot2, i18n("meta_repair"))
	setText(slot3, i18n("meta_repair"))
	setText(slot4, i18n("meta_repair"))
end

slot0_0.initData = function(slot0)
	slot0.metaCharacterProxy = getProxy(MetaCharacterProxy)
	slot0.bayProxy = getProxy(BayProxy)
	slot0.attrTFList = {}
	slot0.curAttrName = nil
	slot0.curMetaShipID = slot0.contextData.shipID
	slot0.curShipVO = nil
	slot0.curMetaCharacterVO = nil

	slot0:updateData()
end

slot0_0.findUI = function(slot0)
	slot0.repairPanel = slot0._tf:Find("Repair")
	slot0.attrListPanel = slot0.repairPanel:Find("AttrListPanel")
	slot0.attrItemContainer = slot0.attrListPanel:Find("AttrItemContainer")
	slot0.attrCannonTF = slot0.attrItemContainer:Find("AttrItemCannon")
	slot0.attrTorpedoTF = slot0.attrItemContainer:Find("AttrItemTorpedo")
	slot0.attrAirTF = slot0.attrItemContainer:Find("AttrItemAir")
	slot0.attrReloadTF = slot0.attrItemContainer:Find("AttrItemReload")
	slot0.attrTFList.cannon = slot0.attrCannonTF
	slot0.attrTFList.torpedo = slot0.attrTorpedoTF
	slot0.attrTFList.air = slot0.attrAirTF
	slot0.attrTFList.reload = slot0.attrReloadTF
	slot0.repairPercentText = slot0.repairPanel:Find("SynProgressPanel/adapt/SynRate/NumTextText")
	slot0.repairSliderTF = slot0.repairPanel:Find("SynProgressPanel/Slider")
	slot0.repairBtn = slot0.repairPanel:Find("adapt/RepairBtn")
	slot0.repairBtnDisable = slot0.repairPanel:Find("adapt/RepairBtnDisable")
	slot0.showDetailLine = slot0._tf:Find("adapt/ShowDetailLine")
	slot0.showDetailBtn = slot0.showDetailLine:Find("ShowDetailBtn")
	slot0.detailPanel = slot0._tf:Find("Detail")
	slot0.detailBG = slot0.detailPanel:Find("BG")
	slot0.detailTF = slot0.detailPanel:Find("Panel")
	slot0.detailCloseBtn = slot0.detailTF:Find("CloseBtn")
	slot0.detailLineTpl = slot0.detailTF:Find("DetailLineTpl")
	slot0.detailItemTpl = slot0.detailTF:Find("DetailItemTpl")
	slot0.detailItemContainer = slot0.detailTF:Find("ScrollView/Viewport/Content")
	slot0.repairEffectBoxPanel = slot0._tf:Find("RepairEffectBox")
end

slot0_0.addListener = function(slot0_1)
	for slot4_1, slot5 in pairs(slot0_1.attrTFList) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 == true then
				slot0_1.curAttrName = slot4_1

				slot0_1:updateRepairBtn()
			else
				slot0_1.curAttrName = nil

				slot0_1:updateRepairBtn(true)
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.repairBtn, function ()
		pg.m02:sendNotification(GAME.REPAIR_META_CHARACTER, {
			shipID = slot0_1.curMetaShipID,
			attr = slot0_1.curAttrName
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.showDetailBtn, function ()
		if not isActive(slot0_1.detailPanel) then
			slot0_1:openDetailPanel()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.showDetailLine, function ()
		if not isActive(slot0_1.detailPanel) then
			slot0_1:openDetailPanel()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.detailCloseBtn, function ()
		slot0_1:closeDetailPanel()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.detailBG, function ()
		slot0_1:closeDetailPanel()
	end, SFX_CANCEL)
end

slot0_0.TryPlayGuide = function(slot0)
	pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0027")
end

slot0_0.doRepairProgressPanelAni = function(slot0_1)
	local slot2, slot3, slot5, slot1_1
	slot1_1 = slot0_1.curMetaCharacterVO:getRepairRate()
	slot2 = GetComponent(slot0_1.repairSliderTF, typeof(Slider))
	slot2.minValue = 0
	slot2.maxValue = 1
	slot3 = slot2.value

	if slot1_1 > 0 then
		slot5 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.repairSliderTF), slot3, slot1_1, 0.5)
		slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
			slot0_1:updateRepairProgressPanel(slot0)
		end))

		slot5:setOnComplete(System.Action(function ()
			slot0_1:updateRepairProgressPanel(slot1_1)
		end))
	else
		slot0_1:updateRepairProgressPanel(slot1_1)
	end
end

slot0_0.updateRepairProgressPanel = function(slot0, slot1)
	slot2 = slot1 or slot0.curMetaCharacterVO:getRepairRate()

	setSlider(slot0.repairSliderTF, 0, 1, slot2)
	setText(slot0.repairPercentText, string.format("%d", slot2 * 100))
end

slot0_0.updateAttrListPanel = function(slot0)
	for slot4, slot5 in ipairs(MetaCharacterConst.REPAIR_ATTRS) do
		slot0:updateAttrItem(slot0.attrTFList[slot5], slot5)
	end
end

slot0_0.updateAttrItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot7, slot9, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24
	slot3 = slot1:Find("LockPanel")
	slot4 = slot1:Find("UnSelectPanel")
	slot5 = slot1:Find("SelectedPanel")

	GetComponent(slot5:Find("TitleImg"), "Image"):SetNativeSize()

	slot7 = slot0_1.curMetaCharacterVO:getAttrVO(slot2)

	if slot7:isLock() then
		setActive(slot4, false)
		setActive(slot5, false)
		setActive(slot3, true)

		slot1:GetComponent("Toggle").interactable = false
	else
		local slot25_1
		slot9 = slot1:GetComponent("Toggle")

		setActive(slot4, not slot9.isOn)
		setActive(slot5, slot9.isOn)
		setActive(slot3, false)

		slot9.interactable = true
		slot11 = slot5:Find("ValueText")
		slot12 = slot5:Find("AttrRepairValue/CurValueText")
		slot13 = slot5:Find("AttrRepairValue/Image")
		slot14 = slot5:Find("AttrRepairValue/NextValueText")
		slot15 = slot5:Find("IconTpl")
		slot16 = slot5:Find("ItemCount")
		slot17 = slot16:Find("NumText")
		slot18 = slot7:getAddition()

		setText(slot4:Find("ValueText"), "+" .. slot18)
		setText(slot11, "+" .. slot18)
		setText(slot12, "+" .. slot18)

		slot19 = slot7:getLevel()
		slot20 = slot7:isMaxLevel()
		slot21 = nil
		slot21 = (slot20 or slot7:getItem()) and slot7:getItemByLevel(slot19 - 1)
		slot22 = slot21:getItemId()
		slot23 = slot21:getTotalCnt()
		slot24 = getProxy(BagProxy):getItemCountById(slot22)

		if slot24 < slot23 then
			slot24 = setColorStr(slot24, COLOR_RED)
		end

		setText(slot17, slot24 .. "/" .. slot23)

		slot25_1 = {
			type = DROP_TYPE_ITEM,
			id = slot22,
			count = slot23
		}

		updateDrop(slot15, slot25_1, {
			hideName = true
		})
		onButton(slot0_1, slot15, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot25_1)
		end, SFX_PANEL)
		setActive(slot13, not slot20)
		setActive(slot14, not slot20)

		if slot20 then
			setText(slot14, slot18)
		else
			setText(slot14, "+" .. slot18 + slot21:getAdditionValue())
		end

		if slot20 then
			setActive(slot15, false)
			setActive(slot16, false)
		else
			setActive(slot15, true)
			setActive(slot16, true)
		end
	end
end

slot0_0.updateRepairBtn = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	if slot1 == true then
		setActive(slot0.repairBtn, false)
		setActive(slot0.repairBtnDisable, false)

		return
	end

	slot2 = slot0.curMetaCharacterVO:getAttrVO(slot0.curAttrName)
	slot3 = slot2:getLevel()
	slot4 = slot2:isMaxLevel()
	slot5 = nil
	slot5 = (slot4 or slot2:getItem()) and slot2:getItemByLevel(slot3 - 1)
	slot9 = slot5:getTotalCnt() <= getProxy(BagProxy):getItemCountById(slot5:getItemId())

	if slot4 then
		setActive(slot0.repairBtn, false)
		setActive(slot0.repairBtnDisable, false)
	elseif not slot9 then
		setActive(slot0.repairBtn, false)
		setActive(slot0.repairBtnDisable, true)
	else
		setActive(slot0.repairBtn, true)
		setActive(slot0.repairBtnDisable, false)
	end
end

slot0_0.updateDetailItem = function(slot0, slot1, slot2)
	local slot3, slot4, slot13, slot6_1, slot8_1, slot9_1, slot10_1
	slot3 = slot1:Find("LineContainer")
	slot4 = slot1:Find("LockPanel")
	slot6_1 = slot2.progress

	setText(slot4:Find("TipText"), i18n("meta_repair_effect_unlock", slot6_1))
	setActive(slot4, slot6_1 > slot0.curMetaCharacterVO:getRepairRate() * 100)

	slot8_1 = slot2:getAttrAdditionList()
	slot9_1 = #slot8_1
	slot10_1 = slot2:getDescs()
	slot13 = UIItemList.New(slot3, slot0.detailLineTpl)

	slot13:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot7, slot8, slot9, slot10
		slot3 = slot2:Find("AttrLine")
		slot4 = slot2:Find("UnlockTipLine")
		slot5 = slot2:Find("Text")

		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1

			if slot1 == 1 then
				setActive(slot3, false)
				setActive(slot4, false)
				setActive(slot5, true)
				setText(slot5, i18n("meta_repair_effect_unlock", slot6_1))

				return
			end

			if slot1 <= slot9_1 + 1 then
				setActive(slot3, true)
				setActive(slot4, false)

				slot7 = slot3:Find("AttrNameText")
				slot8 = slot3:Find("NumText")
				slot9 = slot8_1[slot1 - 1]
				slot10 = slot9[1]

				setImageSprite(slot3:Find("AttrIcon"), LoadSprite("attricon", slot10))
				setText(slot7, AttributeType.Type2Name(slot10))
				setText(slot8, "+" .. slot9[2])
			else
				setActive(slot3, false)
				setActive(slot4, true)
				setScrollText(slot4:Find("Text"), slot10_1[slot1 - 1 - slot9_1])
			end
		end
	end)
	slot13:align(slot9_1 + #slot10_1 + 1)
end

slot0_0.updateDetailPanel = function(slot0_1)
	local slot1_1
	setActive(slot0_1.detailPanel, false)

	slot1_1 = slot0_1.curMetaCharacterVO:getEffects()
	slot0_1.detailList = UIItemList.New(slot0_1.detailItemContainer, slot0_1.detailItemTpl)

	slot0_1.detailList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateDetailItem(slot2, slot1_1[slot1 + 1])
		end
	end)
	slot0_1.detailList:align(#slot1_1)
end

slot0_0.updateData = function(slot0)
	slot0.curShipVO = slot0.bayProxy:getShipById(slot0.curMetaShipID)
	slot0.curMetaCharacterVO = slot0.curShipVO:getMetaCharacter()
end

slot0_0.checkSpecialEffect = function(slot0)
	local slot11
	slot2 = slot0.bayProxy:getShipById(slot0.curMetaShipID):getMetaCharacter()
	slot3 = slot2:getRepairRate() * 100
	slot4 = slot0.curMetaCharacterVO:getRepairRate() * 100

	for slot9, slot10 in ipairs(slot2:getEffects()) do
		slot11 = slot10.progress

		if slot4 < slot11 and slot11 <= slot3 then
			slot0:openRepairEffectBoxPanel(slot10)

			break
		end
	end
end

slot0_0.openRepairEffectBoxPanel = function(slot0_1, slot1)
	local slot8, slot10, slot12, slot2_1, slot3_1, slot4_1, slot6_1, slot7_1
	slot2_1 = slot1:getAttrAdditionList()
	slot3_1 = #slot2_1
	slot4_1 = slot1:getDescs()
	slot6_1 = 1 + slot3_1 + #slot4_1
	slot7_1 = slot1.progress
	slot8 = slot0_1.repairEffectBoxPanel:Find("BG")

	onButton(slot0_1, slot0_1.repairEffectBoxPanel:Find("Box/BtnContainer/ConfirmBtn"), function ()
		slot0_1:closeRepairEffectBoxPanel()
	end, SFX_CANCEL)

	slot10 = slot0_1.repairEffectBoxPanel:Find("Box/Panel/TypeRepairEffect")
	slot12 = UIItemList.New(slot10, slot10:Find("DetailLineTpl"))

	slot12:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot6, slot7, slot8, slot9
		slot3 = slot2:Find("AttrLine")
		slot4 = slot2:Find("UnlockTipLine")

		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1

			if slot1 == 1 then
				setActive(slot3, false)
				setActive(slot4, true)
				setScrollText(slot4:Find("Text"), i18n("meta_repair_effect_special", slot7_1))
			elseif slot1 > 1 and slot1 <= 1 + slot3_1 then
				setActive(slot3, true)
				setActive(slot4, false)

				slot6 = slot3:Find("AttrNameText")
				slot7 = slot3:Find("NumText")
				slot8 = slot2_1[slot1 - 1]
				slot9 = slot8[1]

				setImageSprite(slot3:Find("AttrIcon"), LoadSprite("attricon", slot9))
				setText(slot6, AttributeType.Type2Name(slot9))
				setText(slot7, "+" .. slot8[2])
			elseif slot1 > 1 + slot3_1 and slot1 <= slot6_1 then
				setActive(slot3, false)
				setActive(slot4, true)
				setScrollText(slot4:Find("Text"), slot4_1[slot1 - (1 + slot3_1)])
			end
		end
	end)
	slot12:align(slot6_1)
	setActive(slot0_1.repairEffectBoxPanel, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.repairEffectBoxPanel)
end

slot0_0.closeRepairEffectBoxPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.repairEffectBoxPanel)
	setActive(slot0.repairEffectBoxPanel, false)
end

slot0_0.openDetailPanel = function(slot0_1)
	local slot1
	setActive(slot0_1.detailPanel, true)

	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1.detailPanel)

	slot0_1.isOpening = true
	slot1 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.detailTF), slot0_1.detailTF.rect.width, 0, 0.3)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.detailTF, {
			x = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		slot0_1.isOpening = nil
	end))
end

slot0_0.closeDetailPanel = function(slot0_1)
	local slot1
	if slot0_1.isClosing or slot0_1.isOpening then
		return
	end

	slot0_1.isClosing = true
	slot1 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.detailTF), 0, slot0_1.detailTF.rect.width, 0.3)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.detailTF, {
			x = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		slot0_1.isClosing = nil

		setActive(slot0_1.detailPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.detailPanel)
	end))
end

return slot0_0
