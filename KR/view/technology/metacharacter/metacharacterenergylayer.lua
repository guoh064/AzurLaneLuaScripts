local slot0_0, slot1_0
slot0_0 = class("MetaCharacterEnergyLayer", import("...base.BaseUI"))
slot1_0 = pg.ship_meta_breakout

slot0_0.getUIName = function(slot0)
	return "MetaCharacterEnergyUI"
end

slot0_0.init = function(slot0)
	slot0:initUITipText()
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:updateShipImg()
	slot0:updateNamePanel()
	slot0:updateChar()
	slot0:updateAttrPanel()
	slot0:updateMaterialPanel()
	slot0:initPreviewPanel()
	slot0:enablePartialBlur()

	if slot0.contextData.isMainOpen then
		slot0.contextData.isMainOpen = nil

		slot0:moveShipImg(true)
	end

	slot0:moveRightPanel()
	slot0:TryPlayGuide()
end

slot0_0.willExit = function(slot0)
	slot0:moveShipImg(false)
	slot0:recycleChar()

	if slot0.previewer then
		slot0.previewer:clear()

		slot0.previewer = nil
	end

	slot0:disablePartialBlur()
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.previewTF) then
		slot0:closePreviewPanel()

		return
	else
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	end
end

slot0_0.initUITipText = function(slot0)
	local slot2, slot3, slot4
	slot2 = slot0._tf:Find("Preview/FinalAttrPanel/TipText")
	slot3 = slot0._tf:Find("RightPanel/MaterialPanel/StarMax/Text")
	slot4 = slot0._tf:Find("RightPanel/MaterialPanel/TipText")

	setText(slot0._tf:Find("Preview/FinalAttrPanel/TitleText"), i18n("meta_energy_preview_title"))
	setText(slot2, i18n("meta_energy_preview_tip"))
	setText(slot3, i18n("word_level_upperLimit"))
	setText(slot4, i18n("meta_break"))
end

slot0_0.initData = function(slot0)
	slot0.shipPrefab = nil
	slot0.shipModel = nil
	slot0.metaCharacterProxy = getProxy(MetaCharacterProxy)
	slot0.bayProxy = getProxy(BayProxy)
	slot0.curMetaShipID = slot0.contextData.shipID
	slot0.curShipVO = nil
	slot0.curMetaCharacterVO = nil

	slot0:updateData()
end

slot0_0.initUI = function(slot0)
	slot0.shipImg = slot0._tf:Find("ShipImg")
	slot0.nameTF = slot0._tf:Find("NamePanel")
	slot0.nameScrollText = slot0.nameTF:Find("NameMask/NameText")
	slot0.shipTypeImg = slot0.nameTF:Find("TypeImg")
	slot0.enNameText = slot0.nameTF:Find("NameENText")
	slot0.nameTFStarUIList = UIItemList.New(slot0.nameTF:Find("StarContainer"), slot0.nameTF:Find("StarTpl"))
	slot0.previewBtn = slot0._tf:Find("PreviewBtn")
	slot0.rightPanel = slot0._tf:Find("RightPanel")
	slot0.qCharContain = slot0.rightPanel:Find("DetailPanel/QChar")
	slot0.starTpl = slot0.rightPanel:Find("DetailPanel/RarePanel/StarTpl")

	setActive(slot0.starTpl, false)

	slot0.starsFrom = slot0.rightPanel:Find("DetailPanel/RarePanel/StarsFrom")
	slot0.starsTo = slot0.rightPanel:Find("DetailPanel/RarePanel/StarsTo")
	slot0.starOpera = slot0.rightPanel:Find("DetailPanel/RarePanel/OpImg")
	slot0.starFromList = UIItemList.New(slot0.starsFrom, slot0.starTpl)
	slot0.starToList = UIItemList.New(slot0.starsTo, slot0.starTpl)
	slot0.attrTpl = slot0.rightPanel:Find("DetailPanel/AttrTpl")

	setActive(slot0.attrTpl, false)

	slot0.attrsContainer = slot0.rightPanel:Find("DetailPanel/AttrsContainer")
	slot0.attrsList = UIItemList.New(slot0.attrsContainer, slot0.attrTpl)
	slot0.materialPanel = slot0.rightPanel:Find("MaterialPanel")
	slot0.levelNumText = slot0.materialPanel:Find("Info/LevelTipText")
	slot0.infoTF = slot0.materialPanel:Find("Info")
	slot0.repairRateText = slot0.materialPanel:Find("Info/ProgressTipText")
	slot0.materialTF = slot0.materialPanel:Find("Info/Material")
	slot0.breakOutTipImg = slot0.materialPanel:Find("TipText")
	slot0.goldTF = slot0.materialPanel:Find("Gold")
	slot0.goldNumText = slot0.goldTF:Find("NumText")
	slot0.starMaxTF = slot0.materialPanel:Find("StarMax")
	slot0.activeBtn = slot0.materialPanel:Find("ActiveBtn")
	slot0.activeBtnDisable = slot0.materialPanel:Find("ActiveBtnDisable")
	slot0.previewTF = slot0._tf:Find("Preview")
	slot0.previewBG = slot0.previewTF:Find("BG")
	slot0.previewPanel = slot0.previewTF:Find("PreviewPanel")
	slot0.stages = slot0.previewPanel:Find("StageScrollRect/Stages")
	slot0.stagesSnap = slot0.previewPanel:Find("StageScrollRect"):GetComponent("HorizontalScrollSnap")
	slot0.breakView = slot0.previewPanel:Find("Content/Text")
	slot0.sea = slot0.previewPanel:Find("Sea")
	slot0.rawImage = slot0.sea:GetComponent("RawImage")

	setActive(slot0.rawImage, false)

	slot0.healTF = slot0._tf:Find("Resources/Heal")
	slot0.healTF.transform.localPosition = Vector3(-360, 50, 40)

	setActive(slot0.healTF, false)

	slot0.seaLoading = slot0.previewPanel:Find("BG/Loading")
	slot0.previewAttrTpl = slot0.previewTF:Find("FinalAttrPanel/AttrTpl")
	slot0.previewAttrContainer = slot0.previewTF:Find("FinalAttrPanel/AttrsContainer")
	slot0.previewAttrUIItemList = UIItemList.New(slot0.previewAttrContainer, slot0.previewAttrTpl)
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.previewBtn, function ()
		slot0_1:openPreviewPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.previewBG, function ()
		slot0_1:closePreviewPanel()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.activeBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("meta_energy_active_box_tip"),
			onYes = function ()
				pg.m02:sendNotification(GAME.ENERGY_META_ACTIVATION, {
					shipId = slot0_1.curMetaShipID
				})
			end
		})
	end, SFX_PANEL)
end

slot0_0.updateData = function(slot0)
	slot0.curShipVO = slot0.bayProxy:getShipById(slot0.curMetaShipID)
	slot0.curMetaCharacterVO = slot0.curShipVO:getMetaCharacter()
end

slot0_0.TryPlayGuide = function(slot0)
	pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0026")
end

slot0_0.updateShipImg = function(slot0)
	slot1, slot2 = MetaCharacterConst.GetMetaCharacterPaintPath(slot0.curMetaCharacterVO.id, true)

	setImageSprite(slot0.shipImg, LoadSprite(slot1, slot2), true)

	slot4 = MetaCharacterConst.UIConfig[slot0.curMetaCharacterVO.id]

	setLocalPosition(slot0.shipImg, {
		x = slot4[5],
		y = slot4[6]
	})
	setLocalScale(slot0.shipImg, {
		x = slot4[3],
		y = slot4[4]
	})
end

slot0_0.updateNamePanel = function(slot0)
	local slot1, slot2, slot6, slot7_1
	slot1 = slot0.curShipVO
	slot2 = slot0.curMetaCharacterVO

	setScrollText(slot0.nameScrollText, slot1:getName())
	setImageSprite(slot0.shipTypeImg, LoadSprite("shiptype", slot1:getShipType()))
	setText(slot0.enNameText, slot1:getConfig("english_name"))

	slot6 = slot1:getMaxStar()
	slot7_1 = slot1:getStar()

	slot0.nameTFStarUIList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("empty")

			setActive(slot2:Find("on"), slot1 + 1 <= slot7_1)
		end
	end)
	slot0.nameTFStarUIList:align(slot6)
end

slot0_0.updateChar = function(slot0)
end

slot0_0.recycleChar = function(slot0)
	if slot0.shipPrefab and slot0.shipModel then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.shipPrefab, slot0.shipModel)

		slot0.shipPrefab = nil
		slot0.shipModel = nil
	end
end

slot0_0.updateAttrPanel = function(slot0_1)
	local slot1_1, slot3_1, slot4_1, slot5_1
	slot1_1 = slot0_1.curShipVO
	slot3_1 = slot0_1.curMetaCharacterVO:getBreakOutInfo()

	slot4_1 = function(slot0, slot1)
		local slot3, slot4, slot5, slot6
		slot3 = Clone(slot1_1)
		slot3.configId = slot3_1:getNextInfo().id
		slot4 = MetaCharacterConst.ENERGY_ATTRS[slot0 + 1]
		slot5 = 0
		slot6 = 0

		if AttributeType.Expend ~= slot4 then
			slot5 = math.floor(slot1_1:getShipProperties()[slot4])
			slot6 = math.floor(slot3:getShipProperties()[slot4])
		else
			slot5 = math.floor(slot1_1:getBattleTotalExpend())
			slot6 = math.floor(slot3:getBattleTotalExpend())
		end

		setText(slot1:Find("NameText"), AttributeType.Type2Name(slot4))
		setText(slot1:Find("CurValueText"), slot5)
		setActive(slot1:Find("AddValueText"), true)
		setText(slot1:Find("AddValueText"), "+" .. slot6 - slot5)
		setText(slot1:Find("NextValueText"), slot6)
		slot0_1.starFromList:align(slot1_1:getStar())
		slot0_1.starToList:align(slot3:getStar())
	end

	slot5_1 = function(slot0, slot1)
		local slot2, slot3, slot4
		slot2 = slot1_1:getShipProperties()
		slot3 = MetaCharacterConst.ENERGY_ATTRS[slot0 + 1]
		slot4 = 0
		slot4 = (AttributeType.Expend == slot3 or math.floor(slot1_1:getShipProperties()[slot3])) and math.floor(slot1_1:getBattleTotalExpend())

		setText(slot1:Find("NameText"), AttributeType.Type2Name(slot3))
		setText(slot1:Find("CurValueText"), slot4)
		setText(slot1:Find("NextValueText"), setColorStr(slot4, COLOR_GREEN))
		setText(slot1:Find("AddValueText"), "+0")
		setActive(slot1:Find("AddValueText"), false)
		slot0_1.starFromList:align(slot1_1:getStar())
		slot0_1.starToList:align(0)
	end

	slot0_1.attrsList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			if slot3_1:hasNextInfo() then
				slot4_1(slot1, slot2)
				setActive(slot0_1.starOpera, true)
			else
				slot5_1(slot1, slot2)
				setActive(slot0_1.starOpera, false)
			end
		end
	end)
	slot0_1.attrsList:align(#MetaCharacterConst.ENERGY_ATTRS)
end

slot0_0.updateMaterialPanel = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot18, slot19, slot20, slot21, slot7_1, slot14_1, slot15_1
	slot2 = slot0_1.curShipVO
	slot3 = slot0_1.curMetaCharacterVO
	slot4 = slot3:getBreakOutInfo()
	slot5 = getProxy(BagProxy)

	if not slot4:hasNextInfo() then
		setActive(slot0_1.infoTF, false)
		setActive(slot0_1.breakOutTipImg, false)
		setActive(slot0_1.goldTF, false)
		setActive(slot0_1.starMaxTF, true)
		setActive(slot0_1.activeBtn, false)
		setActive(slot0_1.activeBtnDisable, true)

		return
	else
		setActive(slot0_1.infoTF, true)
		setActive(slot0_1.breakOutTipImg, true)
		setActive(slot0_1.goldTF, true)
		setActive(slot0_1.starMaxTF, false)
		setActive(slot0_1.activeBtn, true)
		setActive(slot0_1.activeBtnDisable, false)
	end

	slot6 = true
	slot7_1, slot8 = nil
	slot7_1, slot8 = slot4:getConsume()
	slot9, slot10, slot11 = nil
	slot9 = slot8[1].itemId
	slot11 = slot8[1].count
	slot10 = slot5:getItemCountById(slot9)
	slot12 = slot0_1.materialTF:Find("Item")
	slot13 = slot12:Find("icon_bg/count")
	slot14_1 = {
		type = DROP_TYPE_ITEM,
		id = slot9,
		count = slot10
	}

	updateDrop(slot12, slot14_1, {
		hideName = true
	})
	onButton(slot0_1, slot12, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot14_1)
	end, SFX_PANEL)
	setText(slot13, setColorStr(slot10, slot10 < slot11 and COLOR_RED or COLOR_GREEN) .. "/" .. slot11)

	if slot10 < slot11 then
		slot6 = false
	end

	slot15_1 = getProxy(PlayerProxy):getData().gold

	setText(slot0_1.goldNumText, slot15_1 < slot7_1 and setColorStr(slot7_1, COLOR_RED) or slot7_1)

	if slot15_1 < slot7_1 then
		slot6 = false

		onButton(slot0_1, slot0_1.activeBtnDisable, function ()
			local slot3
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = i18n("switch_to_shop_tip_2", i18n("word_gold")) .. "\n" .. i18n("text_noRes_tip", i18n("text_noRes_info_tip", Item.getConfigData(59001).name, slot7_1 - slot15_1)),
				onYes = function ()
					local slot2
					slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(MetaCharacterMediator)

					if slot2 then
						slot2.data.autoOpenShipConfigID = slot0_1.curShipVO.configId
						slot2.data.autoOpenEnergy = true
					end

					slot0_1:closeView()
					gotoChargeScene(ChargeScene.TYPE_ITEM)
				end
			})
		end, SFX_PANEL)
	end

	slot18, slot19 = nil
	slot18, slot19 = slot4:getLimited()
	slot20 = slot2.level

	setText(slot0_1.levelNumText, i18n("meta_energy_ship_level_need", slot2.level < slot18 and setColorStr(slot20, COLOR_RED) or setColorStr(slot20, COLOR_GREEN), slot18))

	slot21 = slot3:getRepairRate() * 100 .. "%%"

	setText(slot0_1.repairRateText, i18n("meta_energy_ship_repairrate_need", slot3:getRepairRate() < slot19 / 100 and setColorStr(slot21, COLOR_RED) or setColorStr(slot21, COLOR_GREEN), slot19 .. "%%"))

	if slot2.level < slot18 then
		slot6 = false
	end

	if slot3:getRepairRate() < slot19 / 100 then
		slot6 = false
	end

	setActive(slot0_1.activeBtn, slot6)
	setActive(slot0_1.activeBtnDisable, not slot6)
end

slot0_0.moveShipImg = function(slot0, slot1)
	local slot3
	slot3 = MetaCharacterConst.UIConfig[slot0.curMetaCharacterVO.id]

	slot0:managedTween(LeanTween.moveX, nil, rtf(slot0.shipImg), slot1 and slot3[5] or -2000, 0.2):setFrom(slot1 and -2000 or slot3[5])
end

slot0_0.moveRightPanel = function(slot0)
	slot0:managedTween(LeanTween.moveX, nil, rtf(slot0.rightPanel), 577.64, 0.2):setFrom(2000)
end

slot0_0.updatePreviewAttrListPanel = function(slot0)
	local slot2, slot3_1, slot4_1, slot6_1
	slot2 = slot0.curMetaCharacterVO
	slot3_1 = {
		AttributeType.Durability,
		AttributeType.Cannon,
		AttributeType.Torpedo,
		AttributeType.AntiAircraft,
		AttributeType.Air,
		AttributeType.Reload,
		AttributeType.ArmorType,
		AttributeType.Dodge
	}
	slot4_1 = Clone(slot0.curShipVO)
	slot4_1.level = 125
	slot6_1 = intProperties(slot4_1:getMetaCharacter():getFinalAddition(slot4_1))

	slot0.previewAttrUIItemList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			slot4 = slot2:Find("NameText")
			slot5 = slot2:Find("AddValueText")
			slot6 = slot3_1[slot1 + 1]

			setImageSprite(slot2:Find("AttrIcon"), LoadSprite("attricon", slot6))
			setText(slot4, AttributeType.Type2Name(slot6))

			if slot6 == AttributeType.ArmorType then
				setText(slot5, slot4_1:getShipArmorName())
			else
				setText(slot5, slot6_1[slot6] or 0)
			end
		end
	end)
	slot0.previewAttrUIItemList:align(#slot3_1)
end

slot0_0.initPreviewPanel = function(slot0_1, slot1)
	local slot2, slot10
	slot2 = slot0_1.curShipVO
	slot0_1.breakIds = slot0_1:getAllBreakIDs(slot0_1.curMetaCharacterVO.id)

	for slot7 = 1, 3 do
		local slot8_1, slot9_1
		slot8_1 = slot0_1.breakIds[slot7]
		slot9_1 = slot1_0[slot8_1]
		slot10 = slot0_1.stages
		slot10 = slot10:Find("Stage" .. slot7)

		onToggle(slot0_1, slot10, function (slot0)
			local slot1, slot2
			if slot0 then
				slot1 = slot9_1.breakout_view
				slot2 = checkExist(pg.ship_data_template[slot9_1.breakout_id], {
					"specific_type"
				}) or {}

				for slot6, slot7 in ipairs(slot2) do
					slot1 = slot1 .. "/" .. i18n(ShipType.SpecificTableTips[slot7])
				end

				changeToScrollText(slot0_1.breakView, slot1)
				slot0_1:switchStage(slot8_1)
			end
		end, SFX_PANEL)

		if slot7 == 1 then
			triggerToggle(slot10, true)
		end
	end

	onButton(slot0_1, slot0_1.seaLoading, function ()
		if not slot0_1.previewer then
			slot0_1:showBarrage()
		end
	end)
	slot0_1:updatePreviewAttrListPanel()
end

slot0_0.closePreviewPanel = function(slot0)
	if slot0.previewer then
		slot0.previewer:clear()

		slot0.previewer = nil
	end

	setActive(slot0.previewTF, false)
	setActive(slot0.rawImage, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.previewTF, slot0._tf)
end

slot0_0.openPreviewPanel = function(slot0)
	setActive(slot0.previewTF, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0.previewTF)
	slot0:playLoadingAni()
end

slot0_0.playLoadingAni = function(slot0)
	setActive(slot0.seaLoading, true)
end

slot0_0.stopLoadingAni = function(slot0)
	setActive(slot0.seaLoading, false)
end

slot0_0.getAllBreakIDs = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1_0.all) do
		if math.floor(slot7 / 10) == slot1 then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.getWaponIdsById = function(slot0, slot1)
	return slot1_0[slot1].weapon_ids
end

slot0_0.getAllWeaponIds = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.breakIds) do
		slot7 = Clone(slot1_0[slot6].weapon_ids)

		setmetatable(slot1, {
			__add = function (slot0, slot1)
				for slot5, slot6 in ipairs(slot0) do
					if not table.contains(slot1, slot6) then
						table.insert(slot1, slot6)
					end
				end

				return slot1
			end
		})

		slot1 = slot1 + slot7
	end

	return slot1
end

slot0_0.showBarrage = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.bayProxy
	slot1 = slot1:getShipById(slot0_1.curMetaShipID)
	slot2 = slot1:getMetaCharacter()
	slot0_1.previewer = WeaponPreviewer.New(slot0_1.rawImage)
	slot3 = slot0_1.previewer

	slot3:configUI(slot0_1.healTF)

	slot3 = slot0_1.previewer

	slot3:setDisplayWeapon(slot0_1:getWaponIdsById(slot0_1.breakOutId))

	slot3 = slot0_1.previewer

	slot3:load(40000, slot1, slot0_1:getAllWeaponIds(), function ()
		slot0_1:stopLoadingAni()
	end)
end

slot0_0.switchStage = function(slot0, slot1)
	if slot0.breakOutId == slot1 then
		return
	end

	slot0.breakOutId = slot1

	if slot0.previewer then
		slot0.previewer:setDisplayWeapon(slot0:getWaponIdsById(slot0.breakOutId))
	end
end

slot0_0.enablePartialBlur = function(slot0)
	if slot0._tf then
		slot1 = {}

		table.insert(slot1, slot0.previewBtn)
		table.insert(slot1, slot0.rightPanel)
		slot0:OverlayPanel(slot0._tf, {
			groupDelta = -1,
			pbList = slot1
		})
	end
end

slot0_0.disablePartialBlur = function(slot0)
	if slot0._tf then
		slot0:UnOverlayPanel(slot0._tf)
	end
end

return slot0_0
