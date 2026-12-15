local slot0_0
slot0_0 = class("TechnologyTreeScene", import("..base.BaseUI"))
slot0_0.NationTrige = {
	All = 0,
	Mot = 3,
	Meta = 2,
	Other = 1
}
slot0_0.TypeTrige = {
	All = 0,
	Other = 1
}

slot0_0.getUIName = function(slot0)
	return "TechnologyTreeUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot14
	slot1 = {
		"ui/Technologytreeui",
		"ui/technologytreeui_atlas",
		"tecclasslevelicon",
		"tecnation",
		"shipraritybaseicon",
		"tecnation"
	}
	slot2 = {}

	for slot6, slot7 in ipairs(pg.fleet_tech_ship_class.all) do
		for slot12, slot13 in ipairs(pg.fleet_tech_ship_class[slot7].ships) do
			slot14 = ShipGroup.getDefaultSkin(slot13)

			if slot14 then
				table.insertto(slot2, ResPathSupport.GetShipSkinSpineShipModelList(slot14.id))
			end
		end
	end

	return ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), slot1, slot2)
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:initNationToggleUIList()
	slot0:initTecClassUIList()
end

slot0_0.didEnter = function(slot0)
	slot0:initTypeToggleUIList()
	slot0:updateTecItemList()
	slot0:addBtnListener()
	setText(slot0.pointNumText, slot0.point)
	slot0:updateRedPoint(getProxy(TechnologyNationProxy):getShowRedPointTag())

	if not PlayerPrefs.HasKey("first_comein_technologytree") then
		triggerButton(slot0.helpBtn)
		PlayerPrefs.SetInt("first_comein_technologytree", 1)
		PlayerPrefs.Save()
	end
end

slot0_0.updateRedPoint = function(slot0, slot1)
	setActive(slot0.redPointImg, slot1)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)

	slot0.rightLSC.onReturnItem = nil

	if slot0.emptyPage then
		slot0.emptyPage:Destroy()

		slot0.emptyPage = nil
	end
end

slot0_0.initData = function(slot0)
	TechnologyConst.CreateMetaClassConfig()

	slot0.nationToggleList = {}
	slot0.typeToggleList = {}
	slot0.nationSelectedList = {}
	slot0.typeSelectedList = {}
	slot0.nationSelectedCount = 0
	slot0.typeSelectedCount = 0
	slot0.lastNationTrige = nil
	slot0.lastTypeTrige = nil
	slot0.countInEveryRow = 5
	slot0.collectionProxy = getProxy(CollectionProxy)
	slot0.nationProxy = getProxy(TechnologyNationProxy)
	slot0.curClassIDList = nil
	slot0.groupIDGotList = {}

	for slot5, slot6 in pairs(slot0.collectionProxy.shipGroups) do
		slot0.groupIDGotList[#slot0.groupIDGotList + 1] = slot6.id
	end

	slot0.point = slot0.nationProxy:getPoint()
	slot0.expanded = {}
end

slot0_0.findUI = function(slot0)
	slot0.nationAllToggle = nil
	slot0.nationAllToggleCom = nil
	slot0.nationMetaToggle = slot0._tf:Find("Adapt/Left/MetaToggle")
	slot0.nationMetaToggleCom = GetComponent(slot0.nationMetaToggle, "Toggle")
	slot0.nationMotToggle = slot0._tf:Find("Adapt/Left/MotToggle")
	slot0.nationMotToggleCom = GetComponent(slot0.nationMotToggle, "Toggle")
	slot0.typeAllToggle = nil
	slot0.typeAllToggleCom = nil
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.adapt = slot0.blurPanel:Find("adapt")
	slot0.backBtn = slot0.adapt:Find("top/back")
	slot0.homeBtn = slot0.adapt:Find("top/option")
	slot0.additionDetailBtn = slot0.adapt:Find("AdditionDetailBtn")
	slot0.switchBtn = slot0.adapt:Find("SwitchToggle")
	slot0.pointTF = slot0.adapt:Find("PointCount")
	slot0.pointNumText = slot0.adapt:Find("PointCount/PointNumText")
	slot0.redPointImg = slot0.switchBtn:Find("RedPoint")
	slot0.helpBtn = slot0.adapt:Find("help_btn")
	slot0.leftContainer = slot0._tf:Find("Adapt/Left/Scroll View/Content")
	slot0.selectNationItem = slot0._tf:Find("SelectCampItem")
	slot0.bottomContainer = slot0._tf:Find("Adapt/Bottom/Content")
	slot0.selectTypeItem = slot0._tf:Find("SelectTypeItem")
	slot0.rightContainer = slot0._tf:Find("Adapt/Right/Container")
	slot0.rightLSC = slot0.rightContainer:GetComponent("LScrollRect")
	slot0.rightLayoutGroup = slot0.rightContainer:GetComponent("VerticalLayoutGroup")
	slot0.headItem = slot0._tf:Find("HeadItem")
	slot0.rowHeight = slot0.headItem.rect.height
	slot0.maxRowHeight = 853.5
	slot0.emptyPage = BaseEmptyListPage.New(slot0._tf:Find("Adapt/Right/ViewPort"), slot0.event)
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.backBtn)
end

slot0_0.addBtnListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.additionDetailBtn, function ()
		slot0_1:emit(TechnologyConst.OPEN_ALL_BUFF_DETAIL)
	end)
	onToggle(slot0_1, slot0_1.switchBtn, function (slot0)
		if slot0 then
			setActive(slot0_1.pointTF, false)
			slot0_1:OverlayPanel(slot0_1.blurPanel)
			slot0_1:emit(TechnologyConst.OPEN_TECHNOLOGY_NATION_LAYER)
		else
			setActive(slot0_1.pointTF, true)
			slot0_1:UnOverlayPanel(slot0_1.blurPanel, slot0_1._tf)
			slot0_1:emit(TechnologyConst.CLOSE_TECHNOLOGY_NATION_LAYER)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		if pg.gametip.help_technologytree then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip.help_technologytree.tip
			})
		end
	end, SFX_PANEL)
end

slot0_0.initNationToggleUIList = function(slot0_1)
	local slot1, slot6, slot5_1
	slot0_1.nationAllToggle = nil
	slot0_1.nationAllToggleCom = nil
	slot0_1.nationMetaToggle = slot0_1._tf:Find("Adapt/Left/MetaToggle")
	slot0_1.nationMetaToggleCom = GetComponent(slot0_1.nationMetaToggle, "Toggle")
	slot0_1.nationMotToggle = slot0_1._tf:Find("Adapt/Left/MotToggle")
	slot0_1.nationMotToggleCom = GetComponent(slot0_1.nationMotToggle, "Toggle")

	setActive(slot0_1.nationMetaToggle, not LOCK_TEC_META)

	if LOCK_TEC_META then
		slot1 = slot0_1._tf:Find("Adapt/Left/Scroll View")
		slot1.offsetMin = Vector2.New(slot1.offsetMin.x, 0)
	end

	slot1 = UIItemList.New(slot0_1.leftContainer, slot0_1.selectNationItem)

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("UnSelectedImg"):GetComponent("Image")
			slot3.sprite, slot2:Find("SelectedImg"):GetComponent("Image").sprite = TechnologyConst.GetNationSpriteByIndex(slot1 + 1)

			if slot1 == 0 then
				slot0_1.nationAllToggle = slot2
				slot0_1.nationAllToggleCom = GetComponent(slot2, "Toggle")
				slot0_1.nationAllToggleCom.interactable = false

				triggerToggle(slot2, true)
			else
				slot0_1.nationToggleList[slot1] = slot2

				triggerToggle(slot2, false)
			end

			setActive(slot2, true)
		end
	end)
	slot1:align(#TechnologyConst.NationResName)
	setActive(slot0_1.nationMotToggle, not LOCK_TEC_MOT)

	if not LOCK_TEC_MOT then
		setParent(slot0_1.nationMotToggle, slot0_1.leftContainer)
	end

	onToggle(slot0_1, slot0_1.nationAllToggle, function (slot0)
		if slot0 == true then
			slot0_1.lastNationTrige = slot0_0.NationTrige.All
			slot0_1.nationAllToggleCom.interactable = false
			slot0_1.nationSelectedCount = 0
			slot0_1.nationSelectedList = {}

			slot0_1:updateTecItemList()
			slot0_1:updateNationToggleUIList()
		else
			slot0_1.nationAllToggleCom.interactable = true
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.nationMetaToggle, function (slot0)
		if slot0 == true then
			slot0_1.lastNationTrige = slot0_0.NationTrige.Meta
			slot0_1.nationMetaToggleCom.interactable = false
			slot0_1.nationSelectedCount = 0
			slot0_1.nationSelectedList = {}

			slot0_1:updateTecItemList()
			slot0_1:updateNationToggleUIList()
		else
			slot0_1.nationMetaToggleCom.interactable = true
		end
	end, SFX_PANEL)

	slot5_1 = function(slot0)
		if slot0 == true then
			slot0_1.lastNationTrige = slot0_0.NationTrige.Mot
			slot0_1.nationMotToggleCom.interactable = false
			slot0_1.nationSelectedCount = 0
			slot0_1.nationSelectedList = {}

			slot0_1:updateTecItemList()
			slot0_1:updateNationToggleUIList()
		else
			slot0_1.nationMotToggleCom.interactable = true
		end
	end

	slot6 = SFX_PANEL

	onToggle(slot0_1, slot0_1.nationMotToggle, slot5_1, slot6)

	for slot5_1, slot6 in ipairs(slot0_1.nationToggleList) do
		onToggle(slot0_1, slot6, function (slot0)
			local slot1
			if slot0 == true then
				slot0_1.lastNationTrige = slot0_0.NationTrige.Other
				slot0_1.nationSelectedCount = slot0_1.nationSelectedCount + 1

				table.insert(slot0_1.nationSelectedList, TechnologyConst.NationOrder[slot5_1])

				if slot0_1.nationSelectedCount < #slot0_1.nationToggleList then
					slot0_1:updateNationToggleUIList()
					slot0_1:updateTecItemList()
				elseif slot0_1.nationSelectedCount == #slot0_1.nationToggleList then
					slot0_1:updateNationToggleUIList()
				end
			elseif slot0_1.nationSelectedCount > 0 then
				slot0_1.nationSelectedCount = slot0_1.nationSelectedCount - 1
				slot1 = table.indexof(slot0_1.nationSelectedList, TechnologyConst.NationOrder[slot5_1], 1)

				if slot1 then
					table.remove(slot0_1.nationSelectedList, slot1)
				end

				if slot0_1.nationSelectedCount > 0 then
					slot0_1:updateNationToggleUIList()
					slot0_1:updateTecItemList()
				elseif slot0_1.nationSelectedCount == 0 then
					slot0_1:updateNationToggleUIList()
				end
			end
		end, SFX_PANEL)
	end
end

slot0_0.updateNationToggleUIList = function(slot0)
	if slot0.lastNationTrige == slot0_0.NationTrige.All then
		_.each(slot0.nationToggleList, function (slot0_2)
			triggerToggle(slot0_2, false)
			onNextTick(function ()
				setActive(slot0_2:Find("UnSelectedImg"), true)
			end)
		end)
		triggerToggle(slot0.nationMetaToggle, false)
		triggerToggle(slot0.nationMotToggle, false)
	elseif slot0.lastNationTrige == slot0_0.NationTrige.Meta then
		triggerToggle(slot0.nationAllToggle, false)
		_.each(slot0.nationToggleList, function (slot0)
			triggerToggle(slot0, false)
		end)
		triggerToggle(slot0.nationMotToggle, false)
	elseif slot0.lastNationTrige == slot0_0.NationTrige.Mot then
		triggerToggle(slot0.nationAllToggle, false)
		_.each(slot0.nationToggleList, function (slot0)
			triggerToggle(slot0, false)
		end)
		triggerToggle(slot0.nationMetaToggle, false)
	elseif slot0.lastNationTrige == slot0_0.NationTrige.Other then
		if slot0.nationSelectedCount <= 0 or slot0.nationSelectedCount >= #slot0.nationToggleList then
			triggerToggle(slot0.nationAllToggle, true)
		else
			triggerToggle(slot0.nationAllToggle, false)
			triggerToggle(slot0.nationMetaToggle, false)
			triggerToggle(slot0.nationMotToggle, false)
		end
	end
end

slot0_0.initTypeToggleUIList = function(slot0_1)
	local slot1, slot5_1
	slot0_1.typeAllToggle = nil
	slot0_1.typeAllToggleCom = nil
	slot1 = UIItemList.New(slot0_1.bottomContainer, slot0_1.selectTypeItem)

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("UnSelectedImg"):GetComponent("Image")
			slot3.sprite, slot2:Find("SelectedImg"):GetComponent("Image").sprite = TechnologyConst.GetTypeSpriteByIndex(slot1 + 1)
			slot1 = slot1 + 1

			if slot1 == #TechnologyConst.TypeResName then
				slot0_1.typeAllToggle = slot2
				slot0_1.typeAllToggleCom = GetComponent(slot2, "Toggle")
				slot0_1.typeAllToggleCom.interactable = false

				triggerToggle(slot2, true)
			else
				slot0_1.typeToggleList[slot1] = slot2

				triggerToggle(slot2, false)
			end

			setActive(slot2, true)
		end
	end)
	slot1:align(#TechnologyConst.TypeResName)

	slot5_1 = function(slot0)
		slot0_1.lastTypeTrige = slot0_0.TypeTrige.All

		if slot0 == true then
			slot0_1.typeAllToggleCom.interactable = false
			slot0_1.typeSelectedCount = 0
			slot0_1.typeSelectedList = {}

			slot0_1:updateTecItemList()
			slot0_1:updateTypeToggleUIList()
		else
			slot0_1.typeAllToggleCom.interactable = true
		end
	end

	onToggle(slot0_1, slot0_1.typeAllToggle, slot5_1)

	for slot5_1, slot6 in ipairs(slot0_1.typeToggleList) do
		onToggle(slot0_1, slot6, function (slot0)
			local slot6
			slot0_1.lastTypeTrige = slot0_0.TypeTrige.Other

			if slot0 == true then
				slot0_1.typeSelectedCount = slot0_1.typeSelectedCount + 1

				for slot4, slot5 in ipairs(TechnologyConst.TypeOrder[slot5_1]) do
					table.insert(slot0_1.typeSelectedList, slot5)
				end

				if slot0_1.typeSelectedCount < #slot0_1.typeToggleList then
					slot0_1:updateTypeToggleUIList()
					slot0_1:updateTecItemList()
				elseif slot0_1.typeSelectedCount == #slot0_1.typeToggleList then
					slot0_1:updateTypeToggleUIList()
				end
			elseif slot0_1.typeSelectedCount > 0 then
				slot0_1.typeSelectedCount = slot0_1.typeSelectedCount - 1

				for slot4, slot5 in ipairs(TechnologyConst.TypeOrder[slot5_1]) do
					slot6 = table.indexof(slot0_1.typeSelectedList, slot5, 1)

					if slot6 then
						table.remove(slot0_1.typeSelectedList, slot6)
					end
				end

				if slot0_1.typeSelectedCount > 0 then
					slot0_1:updateTypeToggleUIList()
					slot0_1:updateTecItemList()
				elseif slot0_1.typeSelectedCount == 0 then
					slot0_1:updateTypeToggleUIList()
				end
			end
		end, SFX_PANEL)
	end
end

slot0_0.updateTypeToggleUIList = function(slot0)
	if slot0.lastTypeTrige == slot0_0.TypeTrige.All then
		_.each(slot0.typeToggleList, function (slot0_2)
			triggerToggle(slot0_2, false)
			onNextTick(function ()
				setActive(slot0_2:Find("UnSelectedImg"), true)
			end)
		end)
	elseif slot0.lastTypeTrige == slot0_0.TypeTrige.Other then
		if slot0.typeSelectedCount <= 0 or slot0.typeSelectedCount >= #slot0.typeToggleList then
			triggerToggle(slot0.typeAllToggle, true)
		else
			triggerToggle(slot0.typeAllToggle, false)
		end
	end
end

slot0_0.updatePreferredHeight = function(slot0, slot1, slot2)
	local slot7
	slot3 = tf(slot1):Find("ShipScrollView/ShipContainer")
	slot4 = slot2 + slot0.rowHeight
	slot0.rightLayoutGroup.padding.bottom = slot0.rightLayoutGroup.padding.bottom + slot4 - GetComponent(slot1, "LayoutElement").preferredHeight
	GetComponent(slot1, "LayoutElement").preferredHeight = slot4
	slot7 = tf(slot1):Find("ClickBtn/ArrowBtn")

	setLocalRotation(slot7, {
		z = slot2 > 0 and 0 or 180
	})
end

slot0_0.onClassItemUpdate = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot19_1
	slot4 = tf(slot2_1):Find("CampBG")
	slot5 = tf(slot2_1):Find("Level/LevelImg")
	slot6 = tf(slot2_1):Find("Level/TypeTextImg")
	slot7 = tf(slot2_1):Find("ClickBtn")
	slot8 = slot7:Find("ArrowBtn")
	slot9 = slot0_1:getClassConfigForShow(slot1_1 + 1)
	slot11 = slot9.nation
	slot12 = slot9.shiptype
	slot13 = slot9.t_level
	slot14 = slot9.ships
	slot15 = slot0_1:isMetaOn()
	slot16 = slot0_1:isMotOn()

	setText(tf(slot2_1):Find("Name/NameText"), slot9.name)

	slot17 = nil

	if slot15 or slot16 then
		setActive(slot5, false)
		setActive(slot6, false)

		if slot15 then
			slot17 = GetSpriteFromAtlas("TecNation", "bg_nation_meta")
		elseif slot16 then
			slot17 = GetSpriteFromAtlas("TecNation", "bg_nation_mot")
		end
	else
		setImageSprite(slot5, GetSpriteFromAtlas("TecClassLevelIcon", "T" .. slot13), true)
		setImageSprite(slot6, GetSpriteFromAtlas("ShipType", "ch_title_" .. slot12), true)
		setActive(slot5, true)
		setActive(slot6, true)

		slot17 = GetSpriteFromAtlas("TecNation", "bg_nation_" .. slot11)
	end

	setImageSprite(slot4, slot17)
	setLocalRotation(tf(slot2_1):Find("ClickBtn/ArrowBtn"), {
		z = 180
	})

	slot19_1 = tf(slot2_1):Find("ShipScrollView/ShipContainer")

	slot0_1:updateShipItemList(slot14, slot19_1)

	slot0_1.expanded[slot1_1] = 0

	slot0_1:updatePreferredHeight(slot2_1, slot0_1.expanded[slot1_1])
	setActive(slot7, #slot14 > 5)
	onButton(slot0_1, slot7, function ()
		if defaultValue(slot0_1.expanded[slot1_1], 0) > 0 then
			slot0_1.expanded[slot1_1] = 0
		else
			slot0_1.expanded[slot1_1] = slot19_1.rect.height - slot0_1.rowHeight
		end

		slot0_1:updatePreferredHeight(slot2_1, slot0_1.expanded[slot1_1])
	end, SFX_PANEL)
end

slot0_0.onClassItemReturn = function(slot0, slot1, slot2)
	if defaultValue(slot0.expanded[slot1], 0) > 0 then
		slot0.expanded[slot1] = 0

		slot0:updatePreferredHeight(slot2, slot0.expanded[slot1])
	end
end

slot0_0.initTecClassUIList = function(slot0_1)
	slot0_1.rightLSC.onUpdateItem = function(slot0, slot1)
		slot0_1:onClassItemUpdate(slot0, slot1)
	end

	slot0_1.rightLSC.onReturnItem = function(slot0, slot1)
		slot0_1:onClassItemReturn(slot0, slot1)
	end
end

slot0_0.updateTecItemList = function(slot0)
	local slot2
	slot0.expanded = {}
	slot1 = slot0:getClassIDListForShow()

	if slot0.rightLSC.totalCount ~= 0 then
		slot0.rightLSC:SetTotalCount(0)
	end

	slot0.rightLSC:SetTotalCount(#slot1)
	slot0.rightLSC:BeginLayout()
	slot0.rightLSC:EndLayout()

	slot2 = #slot1

	if slot2 <= 0 then
		slot0.emptyPage:ExecuteAction("ShowOrHide", true)
		slot0.emptyPage:ExecuteAction("SetEmptyText", i18n("technology_filter_placeholder"))
	elseif slot2 > 0 and slot0.emptyPage:GetLoaded() then
		slot0.emptyPage:ExecuteAction("ShowOrHide", false)
	end
end

slot0_0.updateShipItemList = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = UIItemList.New(slot2, slot0_1.headItem)

	slot3:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot27
		if slot0 == UIItemList.EventUpdate then
			local slot4_2, slot26_2
			slot3 = slot2:Find("BaseImg")
			slot4_2 = slot2:Find("BaseImg/CharImg")
			slot5 = slot2:Find("NameBG")
			slot7 = slot2:Find("Frame")
			slot8 = slot2:Find("Star")
			slot9 = slot2:Find("Star/StarImg")
			slot10 = slot2:Find("Info")
			slot11 = slot10:Find("PointText")
			slot12 = slot10:Find("BuffGet")
			slot13 = slot12:Find("TypeIcon")
			slot14 = slot13:Find("AttrIcon")
			slot15 = slot13:Find("NumText")
			slot16 = slot10:Find("Lock")
			slot17 = slot10:Find("BuffComplete")
			slot18 = slot17:Find("TypeIcon")
			slot19 = slot18:Find("AttrIcon")
			slot20 = slot18:Find("NumText")
			slot21 = slot2:Find("BottomBG")
			slot22 = slot2:Find("BottomBG/StatusUnknow")
			slot23 = slot2:Find("BottomBG/StatusResearching")
			slot24 = slot2:Find("ViewIcon")
			slot25 = slot2:Find("keyansaohguang")
			slot26_2 = slot1_1[slot1 + 1]

			setText(slot5:Find("NameText"), shortenString(ShipGroup.getDefaultShipNameByGroupID(slot26_2), 6))

			slot27 = slot26_2 * 10 + 1

			setImageSprite(slot3, GetSpriteFromAtlas("shipraritybaseicon", "base_" .. pg.ship_data_statistics[slot27].rarity))
			LoadSpriteAsync("shipmodels/" .. Ship.getPaintingName(slot27), function (slot0)
				if slot0 and not slot0_1.exited then
					setImageSprite(slot4_2, slot0, true)

					rtf(slot4_2).pivot = getSpritePivot(slot0)
				end
			end)

			if table.indexof(slot0_1.groupIDGotList, slot26_2, 1) then
				local slot31_2
				setImageSprite(slot13, GetSpriteFromAtlas("ui/technologytreeui_atlas", "label_" .. pg.fleet_tech_ship_template[slot26_2].add_get_shiptype[1]))
				setImageSprite(slot14, GetSpriteFromAtlas("attricon", pg.attribute_info_by_type[pg.fleet_tech_ship_template[slot26_2].add_get_attr].name))
				setText(slot15, "+" .. pg.fleet_tech_ship_template[slot26_2].add_get_value)
				setActive(slot12, true)

				slot31_2 = slot0_1.collectionProxy:getShipGroup(slot26_2)

				if slot31_2.maxLV < TechnologyConst.SHIP_LEVEL_FOR_BUFF then
					setActive(slot23, true)
					setActive(slot22, false)
					setActive(slot17, false)
					setImageSprite(slot7, GetSpriteFromAtlas("ui/technologytreeui_atlas", "card_bg_normal"))
					setActive(slot21, true)
					setActive(slot24, true)
					setActive(slot16, true)
					setActive(slot25, false)

					if slot31_2.star == pg.fleet_tech_ship_template[slot26_2].max_star then
						setText(slot11, "+" .. pg.fleet_tech_ship_template[slot26_2].pt_get + pg.fleet_tech_ship_template[slot26_2].pt_upgrage)
					else
						setText(slot11, "+" .. pg.fleet_tech_ship_template[slot26_2].pt_get)
					end
				else
					setImageSprite(slot18, GetSpriteFromAtlas("ui/technologytreeui_atlas", "label_" .. pg.fleet_tech_ship_template[slot26_2].add_level_shiptype[1]))
					setImageSprite(slot19, GetSpriteFromAtlas("attricon", pg.attribute_info_by_type[pg.fleet_tech_ship_template[slot26_2].add_level_attr].name))
					setText(slot20, "+" .. pg.fleet_tech_ship_template[slot26_2].add_level_value)
					setActive(slot17, true)

					if slot31_2.star == pg.fleet_tech_ship_template[slot26_2].max_star then
						setText(slot11, "+" .. pg.fleet_tech_ship_template[slot26_2].pt_get + pg.fleet_tech_ship_template[slot26_2].pt_level + pg.fleet_tech_ship_template[slot26_2].pt_upgrage)
						setImageSprite(slot7, GetSpriteFromAtlas("ui/technologytreeui_atlas", "card_bg_finished"))
						setActive(slot21, false)
						setActive(slot24, false)
						setActive(slot23, false)
						setActive(slot22, false)
						setActive(slot25, true)
					else
						setText(slot11, "+" .. pg.fleet_tech_ship_template[slot26_2].pt_get + pg.fleet_tech_ship_template[slot26_2].pt_level)
						setImageSprite(slot7, GetSpriteFromAtlas("ui/technologytreeui_atlas", "card_bg_normal"))
						setActive(slot21, true)
						setActive(slot24, true)
						setActive(slot23, true)
						setActive(slot22, false)
						setActive(slot25, false)
					end

					setActive(slot16, false)
				end

				setImageColor(slot4_2, Color.New(1, 1, 1, 1))
				setActive(slot5, true)
				setActive(slot10, true)
				setActive(slot8, true)

				if slot31_2.star == pg.fleet_tech_ship_template[slot26_2].max_star then
					setActive(slot9, true)
				else
					setActive(slot9, false)
				end

				onButton(slot0_1, slot2, function ()
					slot0_1:emit(TechnologyConst.OPEN_SHIP_BUFF_DETAIL, slot26_2, slot31_2.maxLV, slot31_2.star)
				end)
			else
				setImageSprite(slot7, GetSpriteFromAtlas("ui/technologytreeui_atlas", "card_bg_normal"))
				setImageColor(slot4_2, Color.New(0, 0, 0, 0.4))
				setActive(slot24, false)
				setActive(slot5, false)
				setActive(slot10, false)
				setActive(slot23, false)
				setActive(slot22, true)
				setActive(slot8, false)
				setActive(slot16, false)
				setActive(slot25, false)
				removeOnButton(slot2)
			end

			setActive(slot2, true)
		end
	end)
	slot3:align(#slot1_1)
end

slot0_0.getClassIDListForShow = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot1 = slot1 or slot0_1.nationSelectedList
	slot2 = slot2 or slot0_1.typeSelectedList
	slot3 = slot0_1:isMetaOn()
	slot4 = slot0_1:isMotOn()

	if not slot3 and not slot4 then
		slot5 = TechnologyConst.GetOrderClassList()
		slot6 = nil

		if #slot1 == 0 and #slot2 == 0 then
			slot6 = slot5
		else
			local slot7_1
			slot7_1 = #slot1 == 0 and TechnologyConst.NationOrder or slot1
			slot6 = _.select(slot5, function (slot0)
				if table.contains(slot7_1, pg.fleet_tech_ship_class[slot0].nation) then
					if #slot0_1.typeSelectedList == 0 then
						return true
					else
						return table.contains(slot0_1.typeSelectedList, pg.fleet_tech_ship_class[slot0].shiptype)
					end
				else
					return false
				end
			end)
		end

		slot0_1.curClassIDList = slot6

		return slot6
	elseif slot3 then
		slot0_1.curMetaClassIDList = TechnologyConst.GetOrderMetaClassList(slot2)

		return slot0_1.curMetaClassIDList
	elseif slot4 then
		slot0_1.curMotClassIDList = TechnologyConst.GetOrderMotClassList(slot2)

		return slot0_1.curMotClassIDList
	end
end

slot0_0.getClassConfigForShow = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:isMetaOn()
	slot3 = slot0:isMotOn()

	if not slot2 and not slot3 then
		return pg.fleet_tech_ship_class[slot0.curClassIDList[slot1]]
	elseif slot2 then
		return TechnologyConst.GetMetaClassConfig(slot0.curMetaClassIDList[slot1], slot0.typeSelectedList)
	elseif slot3 then
		return TechnologyConst.GetMotClassConfig(slot0.curMotClassIDList[slot1], slot0.typeSelectedList)
	end
end

slot0_0.isMetaOn = function(slot0)
	if slot0.lastNationTrige == slot0_0.NationTrige.All then
		return false
	elseif slot0.lastNationTrige == slot0_0.NationTrige.Mot then
		return false
	end

	return slot0.nationMetaToggleCom.isOn
end

slot0_0.isMotOn = function(slot0)
	if slot0.lastNationTrige == slot0_0.NationTrige.All then
		return false
	elseif slot0.lastNationTrige == slot0_0.NationTrige.Meta then
		return false
	end

	return slot0.nationMotToggleCom.isOn
end

return slot0_0
