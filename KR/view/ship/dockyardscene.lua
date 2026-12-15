local slot1, slot2, slot3, slot0_0
slot0_0 = class("DockyardScene", import("..base.BaseUI"))
slot1 = 2
slot2 = 0.2
slot3 = 1
slot0_0.MODE_OVERVIEW = "overview"
slot0_0.MODE_DESTROY = "destroy"
slot0_0.MODE_SELECT = "select"
slot0_0.MODE_MOD = "modify"
slot0_0.MODE_WORLD = "world"
slot0_0.MODE_REMOULD = "remould"
slot0_0.MODE_UPGRADE = "upgrade"
slot0_0.MODE_GUILD_BOSS = "guildboss"
slot0_0.MODE_SHIP_PHANTOM = "phantom"
slot0_0.TITLE_CN_OVERVIEW = i18n("word_dockyard")
slot0_0.TITLE_CN_UPGRADE = i18n("word_dockyardUpgrade")
slot0_0.TITLE_CN_DESTROY = i18n("word_dockyardDestroy")
slot0_0.TITLE_EN_OVERVIEW = "dockyard"
slot0_0.TITLE_EN_UPGRADE = "modernization"
slot0_0.TITLE_EN_DESTROY = "retirement"
slot0_0.PRIOR_MODE_EQUIP_UP = 1
slot0_0.PRIOR_MODE_SHIP_UP = 2

slot0_0.getUIName = function(slot0)
	return "DockyardUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/dockyardui_atlas",
		"energy",
		"shipstatus",
		"shipframe",
		"shiptype",
		"ui/proposeshipcard",
		"ui/heartshipcard",
		"shipYardIcon/unknown",
		"ui/iconcolorful",
		"ui/recordablesearchbarui"
	}

	table.insertto(slot1, slot0:getDockyardShipResList())

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.getDockyardShipResList = function(slot0)
	local slot1, slot3, slot5, slot11, slot2_1
	slot1 = slot0.contextData
	slot2_1 = {}
	slot3 = {}

	if slot1 and slot1.shipVOs then
		for slot7, slot8 in ipairs(slot1.shipVOs) do
			slot3[slot8.id] = slot8
		end
	elseif slot1 and slot1.mode == slot0_0.MODE_WORLD then
		for slot7, slot8 in ipairs(nowWorld():GetShipVOs()) do
			slot3[slot8.id] = slot8
		end
	else
		for slot8, slot9 in pairs(getProxy(BayProxy).data) do
			slot3[slot8] = slot9
		end
	end

	if slot1 and slot1.ignoredIds then
		for slot7, slot8 in ipairs(slot1.ignoredIds) do
			slot3[slot8] = nil
		end
	end

	for slot7, slot8 in pairs(slot3) do
		slot0:insertDockyardShipItemRes(slot2_1, slot8)
	end

	if slot1 and slot1.mode == slot0_0.MODE_SHIP_PHANTOM then
		slot5 = getProxy(BayProxy)

		for slot9, slot10 in ipairs(getProxy(TechnologyProxy):getAllBluePrintShipIds()) do
			slot11 = slot5:getShipById(slot10)

			if slot11 and #slot11:getAllShipPhantomMarks() > 1 then
				_.each(slot11:getAllShipPhantom(), function (slot0)
					table.insertto(slot2_1, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot0:getPainting()))
				end)
			end
		end
	end

	return slot2_1
end

slot0_0.insertDockyardShipItemRes = function(slot0, slot1, slot2)
	local slot8
	table.insert(slot1, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot2:rarity2bgPrint()))
	table.insertto(slot1, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot2:getPainting()))

	slot5, slot6 = slot2:GetFrameAndEffect()

	table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Effect, slot6))

	slot8 = slot2.user

	if slot8 then
		table.insertto(slot1, ResPathSupport.GetSpineQIconListByPrefabName(Ship.New({
			configId = slot8.icon
		}):getPrefab()))
		table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.IconFrame, AttireFrame.attireFrameRes(slot8, false, AttireConst.TYPE_ICON_FRAME, slot8.propose)))
	end
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot4_1
	slot1 = slot0_1.contextData
	slot1.mode = defaultValue(slot1.mode, slot0_0.MODE_SELECT)
	slot1.otherSelectedIds = defaultValue(slot1.otherSelectedIds, {})
	slot0_1.teamTypeFilter = slot1.teamFilter
	slot0_1.selectedMin = slot1.selectedMin or 1
	slot0_1.leastLimitMsg = slot1.leastLimitMsg
	slot0_1.selectedMax = slot1.selectedMax or 0
	slot1.selectedIds = slot1.selectedIds or {}

	if slot1.infoShipId then
		table.insert(slot1.selectedIds, slot1.infoShipId)

		slot1.infoShipId = nil
	end

	slot0_1.selectedIds = underscore(slot1.selectedIds):chain():select(function (slot0)
		return getProxy(BayProxy):RawGetShipById(slot0) ~= nil
	end):first(slot0_1.selectedMax):value()
	slot1.selectedIds = nil
	slot0_1.checkShip = slot1.onShip or function (slot0, slot1, slot2)
		return true
	end
	slot0_1.onCancelShip = slot1.onCancelShip or function (slot0, slot1, slot2)
		return true
	end
	slot0_1.onClick = slot1.onClick or function (slot0, slot1, slot2)
		slot0_1:emit(DockyardMediator.ON_SHIP_DETAIL, slot0, slot1, slot2)
	end
	slot0_1.confirmSelect = slot1.confirmSelect
	slot0_1.callbackQuit = slot1.callbackQuit
	slot0_1.onSelected = slot1.onSelected or function (slot0, slot1)
		warning("not implemented.")
	end
	slot0_1.blurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1.settingBtn = slot0_1.blurPanel:Find("adapt/left_length/frame/setting")
	slot0_1.settingPanel = DockyardQuickSelectSettingPage.New(slot0_1._tf, slot0_1.event)

	slot0_1.settingPanel:OnSettingChanged(function ()
		slot0_1:unselecteAllShips()
	end)

	slot0_1.topPanel = slot0_1.blurPanel:Find("adapt/top")
	slot0_1.sortBtn = slot0_1.topPanel:Find("sort_button")
	slot0_1.sortImgAsc = slot0_1.sortBtn:Find("asc")
	slot0_1.sortImgDesc = slot0_1.sortBtn:Find("desc")
	slot0_1.leftTipsText = slot0_1.topPanel:Find("capacity")

	onButton(slot0_1, slot0_1.leftTipsText:Find("switch"), function ()
		slot0_1.isCapacityMeta = not slot0_1.isCapacityMeta

		slot0_1:updateCapacityDisplay()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftTipsText:Find("plus"), function ()
		gotoChargeScene()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftTipsText:Find("tip"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideNo = true,
			content = i18n("specialshipyard_tip")
		})
	end, SFX_PANEL)
	setActive(slot0_1.leftTipsText, false)

	slot0_1.indexBtn = slot0_1.topPanel:Find("index_button")
	slot0_1.switchPanel = slot0_1.topPanel:Find("switch")
	slot0_1.preferenceAndAttrContainer = slot0_1.switchPanel:Find("toggles")
	slot0_1.preferenceBtn = slot0_1.switchPanel:Find("toggles/preference_toggle")
	slot0_1.attrBtn = slot0_1.switchPanel:Find("toggles/attr_toggle")
	slot0_1.modLockFilter = slot0_1.topPanel:Find("mod_flter_lock")
	slot0_1.modLeveFilter = slot0_1.topPanel:Find("mod_flter_level")
	slot0_1.energyDescTF = slot0_1._tf:Find("energy_desc")
	slot0_1.energyDescTextTF = slot0_1.energyDescTF:Find("Text")
	slot0_1.selectPanel = slot0_1.blurPanel:Find("select_panel_adapt/select_panel")
	slot0_1.selectPanelBg = slot0_1.blurPanel:Find("select_panel_bg")
	slot0_1.bottomTipsText = slot0_1.selectPanel:Find("tip")
	slot0_1.bottomTipsWithFrame = slot0_1.selectPanel:Find("tipwithframe")

	setText(slot0_1.selectPanel:Find("bottom_info/bg_input/selected"), i18n("disassemble_selected") .. ":")

	slot0_1.awardTF = slot0_1.selectPanel:Find("bottom_info/bg_award")

	setText(slot0_1.awardTF:Find("label"), i18n("disassemble_available") .. ":")

	slot0_1.modAttrsTF = slot0_1.selectPanel:Find("bottom_info/bg_mod")
	slot0_1.viewEquipmentBtn = slot0_1.selectPanel:Find("view_equipments")
	slot0_1.tipPanel = slot0_1.blurPanel:Find("TipPanel")

	setActive(slot0_1.tipPanel, false)

	slot0_1.worldPanel = slot0_1.blurPanel:Find("world_port_panel")

	setActive(slot0_1.worldPanel, slot0_1.contextData.mode == slot0_0.MODE_WORLD)

	slot0_1.assultBtn = slot0_1.blurPanel:Find("adapt/top/assult_btn")
	slot0_1.stampBtn = slot0_1.topPanel:Find("stamp")
	slot0_1.isRemouldOrUpgradeMode = slot0_1.contextData.mode == slot0_0.MODE_REMOULD or slot0_1.contextData.mode == slot0_0.MODE_UPGRADE

	setActive(slot0_1.modLeveFilter, slot0_1.isRemouldOrUpgradeMode)
	setActive(slot0_1.modLockFilter, slot0_1.isRemouldOrUpgradeMode)
	setActive(slot0_1.assultBtn, slot0_1.contextData.mode == slot0_0.MODE_GUILD_BOSS)
	switch(slot0_1.contextData.mode, {
		[slot0_0.MODE_OVERVIEW] = function ()
			slot0_1.selecteEnabled = false
		end,
		[slot0_0.MODE_DESTROY] = function ()
			slot0_1.selecteEnabled = true
			slot0_1.blacklist = {}
			slot0_1.destroyResList = UIItemList.New(slot0_1.awardTF:Find("res_list"), slot0_1.awardTF:Find("res_list/res"))
		end,
		[slot0_0.MODE_MOD] = function ()
			slot0_1.selecteEnabled = true

			setText(slot0_1.modAttrsTF:Find("title/Text"), i18n("word_mod_value"))

			slot0_1.modAttrContainer = slot0_1.modAttrsTF:Find("attrs")
		end,
		[slot0_0.MODE_SHIP_PHANTOM] = function ()
			slot0_1.selecteEnabled = false
		end
	}, function ()
		slot0_1.selecteEnabled = true
	end)

	slot2 = slot0_1.selecteEnabled
	slot2 = slot2 and slot0_1.contextData.mode ~= slot0_0.MODE_WORLD

	setActive(slot0_1.selectPanel, slot2)
	setActive(slot0_1.selectPanelBg, slot2)
	setActive(slot0_1.worldPanel, slot0_1.contextData.mode == slot0_0.MODE_WORLD)

	slot3 = slot0_1.contextData.mode == slot0_0.MODE_DESTROY

	setActive(slot0_1.settingBtn, slot3)
	setActive(slot0_1.selectPanel:Find("quick_select"), slot3)

	if slot0_1.contextData.priorEquipUpShipIDList and slot0_1.contextData.priorMode then
		setActive(slot0_1.tipPanel, true)

		slot4_1 = slot0_1.tipPanel:Find("EquipUP")
		slot5 = slot0_1.tipPanel:Find("ShipUP")

		setText(slot4_1, i18n("fightfail_choiceequip"))
		setText(slot5, i18n("fightfail_choicestrengthen"))
		setActive(slot4_1, slot0_1.contextData.priorMode == slot0_0.PRIOR_MODE_EQUIP_UP)
		setActive(slot5, slot0_1.contextData.priorMode == slot0_0.PRIOR_MODE_SHIP_UP)
	end

	slot0_1.togglePhantom = slot0_1._tf:Find("blur_panel/adapt/left_length/frame/toggle_phantom")

	onToggle(slot0_1, slot0_1.togglePhantom, function (slot0)
		if slot0_1.inPhantom ~= slot0 then
			slot0_1.inPhantom = slot0

			slot0_1:SwitchContainerDisplay()
		end
	end, SFX_PANEL)
	setActive(slot0_1.togglePhantom, false)

	slot0_1.helpPhantom = slot0_1._tf:Find("blur_panel/adapt/left_length/frame/help_phantom")

	onButton(slot0_1, slot0_1.helpPhantom, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("projection_help")
		})
	end, SFX_PANEL)

	slot4_1 = slot0_1.contextData.mode == slot0_0.MODE_SHIP_PHANTOM and "phantom" or "dockyard"

	eachChild(slot0_1.topPanel:Find("titles"), function (slot0, slot1)
		setActive(slot0, slot0.name == slot4_1)
	end)

	slot0_1.listEmptyTF = slot0_1._tf:Find("empty")

	setActive(slot0_1.listEmptyTF, false)

	slot0_1.listEmptyTxt = slot0_1.listEmptyTF:Find("Text")

	setText(slot0_1.listEmptyTxt, i18n("list_empty_tip_dockyardui"))

	slot0_1.destroyPage = ShipDestroyPage.New(slot0_1._tf, slot0_1.event)

	slot0_1.destroyPage:SetCardClickCallBack(function (slot0)
		local slot1
		slot0_1.blacklist[slot0.shipVO:getGroupId()] = true
		slot1 = table.indexof(slot0_1.selectedIds, slot0.shipVO.id)

		if slot1 and slot1 > 0 then
			table.remove(slot0_1.selectedIds, slot1)
		end

		slot0_1:updateDestroyRes()
		slot0_1:updateSelected()
	end)
	slot0_1.destroyPage:SetConfirmCallBack(function ()
		local slot0, slot1, slot2, slot3_2
		slot0 = {}
		slot1, slot2 = slot0_1:checkDestroyGold()

		if not slot2 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("oil_max_tip_title") .. i18n("resource_max_tip_retire_1"),
					onYes = slot0
				})
			end)
		end

		slot3_2 = underscore.map(slot0_1.selectedIds, function (slot0)
			return slot0_1.shipVOsById[slot0]
		end)

		table.insert(slot0, function (slot0)
			slot0_1:checkDestroyShips(slot3_2, slot0)
		end)
		seriesAsync(slot0, function ()
			slot0_1:emit(DockyardMediator.ON_DESTROY_SHIPS, slot0_1.selectedIds)
		end)
	end)

	slot0_1.destroyConfirmWindow = ShipDestoryConfirmWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.searchBar = RecordableSearchBar.New(RecordableSearchBar.CreateData({
		refresh_pos_when_expand = true,
		holder = i18n("dockyard_search_holder"),
		onActive = function (slot0)
			setActive(slot0_1.preferenceAndAttrContainer, not slot0)
		end,
		onInputChanged = function ()
			slot0_1:filter()
		end,
		key = slot0_1.__cname,
		parent = slot0_1.switchPanel,
		expand_parent = slot0_1.blurPanel:Find("adapt"),
		anchoredPosition = Vector3(-33, -33, 0)
	}))
end

slot0_0.SwitchContainerDisplay = function(slot0_1)
	local slot2
	slot0_1.isPhantomMode = slot0_1.contextData.mode == slot0_0.MODE_SHIP_PHANTOM or slot0_1.inPhantom

	setActive(slot0_1.switchPanel, not slot0_1.isRemouldOrUpgradeMode and not slot0_1.isPhantomMode)
	setActive(slot0_1.indexBtn, not slot0_1.isRemouldOrUpgradeMode and not slot0_1.isPhantomMode)
	setActive(slot0_1.sortBtn, not slot0_1.isRemouldOrUpgradeMode and not slot0_1.isPhantomMode)
	setActive(slot0_1._tf:Find("main/ship_container"), not slot0_1.isPhantomMode)
	setActive(slot0_1._tf:Find("main/phantom_container"), slot0_1.isPhantomMode)
	setActive(slot0_1.preferenceBtn, not slot0_1.isPhantomMode)
	slot0_1:updateBarInfo()
	setActive(slot0_1.helpPhantom, slot0_1.contextData.mode == slot0_0.MODE_SHIP_PHANTOM)

	if pg.SeriesGuideMgr.GetInstance():isEnd() and PlayerPrefs.GetInt("PHANTOM_HELP_FIRST", 0) == 0 then
		PlayerPrefs.SetInt("PHANTOM_HELP_FIRST", 1)
		triggerButton(slot0_1.helpPhantom)
	end

	slot2 = tobool(slot0_1.isPhantomMode)

	switch(slot2, {
		[true] = function ()
			local slot0, slot1, slot3, slot4
			slot0_1.initDic = slot0_1.initDic or {}

			if slot0_1.initDic.phantom then
				return
			end

			slot0_1.initDic.phantom = true
			slot0 = getProxy(TechnologyProxy)
			slot1 = slot0_1._tf
			slot1 = slot1:Find("main/phantom_container/title/content")

			UIItemList.StaticAlign(slot1, slot1:GetChild(0), slot0:getConfigMaxVersion() + 1, function (slot0, slot1_3, slot2)
				if slot0 == UIItemList.EventUpdate then
					slot2.name = "phase_" .. slot1_3

					GetImageSpriteFromAtlasAsync("ui/dockyardui_atlas", slot1_3, slot2:Find("on"))
					GetImageSpriteFromAtlasAsync("ui/dockyardui_atlas", slot1_3, slot2:Find("off"))
					onToggle(slot0_1, slot2, function (slot0)
						if slot0 then
							slot0_1.selectVersion = slot1_3
							slot0_1.filterBluePrint = underscore.filter(slot0_1.shipBluePrints, function (slot0)
								return slot1_3 == 0 or slot0:getConfig("blueprint_version") == slot1_3
							end)

							slot0_1.phantomContainer:SetTotalCount(#slot0_1.filterBluePrint, 0)
						end
					end, SFX_PANEL)
				end
			end)

			slot4 = slot0_1._tf

			setActive(slot4:Find("main/phantom_container/view/tpl"), false)

			slot4 = slot0_1._tf
			slot4 = slot4:Find("main/phantom_container/view/groups")
			slot0_1.phantomContainer = slot4:GetComponent("LScrollRect")
			slot0_1.phantomContainer.enabled = true
			slot0_1.phantomContainer.decelerationRate = 0.07

			slot0_1.phantomContainer.onInitItem = function(slot0)
				slot0_1:getOrInitPhantom(slot0)
				ClearTweenItemAlphaAndWhite(slot0)
			end

			slot0_1.phantomContainer.onUpdateItem = function(slot0, slot1)
				slot0_1:updatePhantomGroup(slot0_1.filterBluePrint[slot0 + 1], slot1)
				TweenItemAlphaAndWhite(slot1)
			end

			slot0_1.phantomContainer.onReturnItem = function(slot0, slot1)
				if slot0_1.exited then
					return
				end

				slot0_1:getOrInitPhantom(slot1):clear()
				ClearTweenItemAlphaAndWhite(slot1)
			end

			slot0_1.scrollPhantoms = {}
			slot0_1.phantomGroupDic = {}
			slot3 = 0

			if slot0_1.contextData.techVersion and #underscore.filter(slot0_1.shipBluePrints, function (slot0)
				return slot0_1.contextData.techVersion == 0 or slot0:getConfig("blueprint_version") == slot0_1.contextData.techVersion
			end) > 0 then
				slot3 = slot0_1.contextData.techVersion
			end

			slot0_1.contextData.techVersion = nil

			triggerToggle(slot0_1._tf:Find("main/phantom_container/title/content"):GetChild(slot3), true)
		end,
		[false] = function ()
			local slot0, slot1, slot2, slot3, slot4, slot7, slot8, slot9
			slot0_1.initDic = slot0_1.initDic or {}

			if slot0_1.initDic.ship then
				return
			end

			slot0_1.initDic.ship = true
			slot0_1.shipContainer = slot0_1._tf:Find("main/ship_container/ships"):GetComponent("LScrollRect")
			slot0_1.shipContainer.enabled = true
			slot0_1.shipContainer.decelerationRate = 0.07

			slot0_1.shipContainer.onInitItem = function(slot0)
				slot0_1:onInitItem(slot0)
			end

			slot0_1.shipContainer.onUpdateItem = function(slot0, slot1)
				slot0_1:onUpdateItem(slot0, slot1)
			end

			slot0_1.shipContainer.onReturnItem = function(slot0, slot1)
				slot0_1:onReturnItem(slot0, slot1)
			end

			slot0_1.shipContainer.onStart = function()
				slot0_1:updateSelected()
			end

			slot0_1.shipLayout = slot0_1._tf:Find("main/ship_container/ships")
			slot0_1.scrollItems = {}
			slot0_1.cardItemDic = {}
			slot0 = _G[slot0_1.contextData.preView]

			if slot0 then
				slot0_1.sortIndex = slot0.sortIndex or ShipIndexConst.SortLevel
				slot0_1.selectAsc = slot0.selectAsc or false
				slot0_1.typeIndex = slot0.typeIndex or ShipIndexConst.TypeAll
				slot0_1.campIndex = slot0.campIndex or ShipIndexConst.CampAll
				slot0_1.rarityIndex = slot0.rarityIndex or ShipIndexConst.RarityAll
				slot0_1.extraIndex = slot0.extraIndex or ShipIndexConst.ExtraAll
				slot0_1.commonTag = slot0.commonTag or Ship.PREFERENCE_TAG_NONE
			elseif slot0_1.contextData.sortData then
				slot1 = slot0_1.contextData.sortData
				slot0_1.sortIndex = slot1.sort or ShipIndexConst.SortLevel
				slot0_1.selectAsc = slot1.Asc or false
				slot0_1.typeIndex = slot1.typeIndex or ShipIndexConst.TypeAll
				slot0_1.campIndex = slot1.campIndex or ShipIndexConst.CampAll
				slot0_1.rarityIndex = slot1.rarityIndex or ShipIndexConst.RarityAll
				slot0_1.extraIndex = slot1.extraIndex or ShipIndexConst.ExtraAll
				slot0_1.commonTag = slot1.commonTag or Ship.PREFERENCE_TAG_NONE
			else
				slot0_1.selectAsc = DockyardScene.selectAsc or false
				slot0_1.sortIndex = DockyardScene.sortIndex or ShipIndexConst.SortLevel
				slot0_1.typeIndex = DockyardScene.typeIndex or ShipIndexConst.TypeAll
				slot0_1.campIndex = DockyardScene.campIndex or ShipIndexConst.CampAll
				slot0_1.rarityIndex = DockyardScene.rarityIndex or ShipIndexConst.RarityAll
				slot0_1.extraIndex = DockyardScene.extraIndex or ShipIndexConst.ExtraAll
				slot0_1.commonTag = DockyardScene.commonTag or Ship.PREFERENCE_TAG_NONE
			end

			slot0_1:updateIndexDatas()
			triggerToggle(slot0_1.preferenceBtn, slot0_1.commonTag == Ship.PREFERENCE_TAG_COMMON)
			slot0_1:initIndexPanel()

			slot0_1.itemDetailType = -1

			if slot0_1.contextData.mode == slot0_0.MODE_DESTROY then
				slot0_1.blacklist = {}
				slot0_1.selectPanel:GetComponent("HorizontalLayoutGroup").padding.right = 50

				setActive(slot0_1.selectPanel:Find("quick_select"), true)
				setActive(slot0_1.settingBtn, true)
			else
				slot0_1.selectPanel:GetComponent("HorizontalLayoutGroup").padding.right = 250

				setActive(slot0_1.selectPanel:Find("quick_select"), false)
				setActive(slot0_1.settingBtn, false)
			end

			if slot0_1.contextData.mode == slot0_0.MODE_GUILD_BOSS then
				slot0_1.isShowAssultShips = false

				triggerToggle(slot0_1.assultBtn, true)

				slot0_1.guildShipEquipmentsPage = GuildShipEquipmentsPage.New(slot0_1._tf, slot0_1.event)
				slot1 = slot0_1.guildShipEquipmentsPage

				slot1:SetCallBack(function ()
					slot0_1:TriggerCard(-1)
				end, function ()
					slot0_1:TriggerCard(1)
				end)
			end

			eachChild(slot0_1.attrBtn, function (slot0)
				setActive(slot0, false)
			end)

			slot0_1.isFormTactics = slot0_1.contextData.prevPage == "NewNavalTacticsMediator"
			slot1 = slot0_1.attrBtn:Find("off"):GetComponent("Image")
			slot2 = slot0_1.attrBtn:Find("on"):GetComponent("Image")

			if slot0_1.isFormTactics then
				GetImageSpriteFromAtlasAsync("ui/dockyardui_atlas", "skill_off", slot1)
				GetImageSpriteFromAtlasAsync("ui/dockyardui_atlas", "skill_on", slot2)
			else
				GetImageSpriteFromAtlasAsync("ui/dockyardui_atlas", "attr_off", slot1)
				GetImageSpriteFromAtlasAsync("ui/dockyardui_atlas", "attr_on", slot2)
			end

			triggerButton(slot0_1.attrBtn)

			if slot0_1.isRemouldOrUpgradeMode then
				slot3 = getProxy(SettingsProxy)
				slot0_1.isFilterLevelForMod = slot3:GetDockYardLevelBtnFlag()
				slot4 = slot0_1

				slot4:OnSwitch(slot0_1.modLeveFilter, slot0_1.isFilterLevelForMod, function (slot0)
					slot0_1.isFilterLevelForMod = slot0

					slot0_1:filter()
				end)

				slot0_1.isFilterLockForMod = slot3:GetDockYardLockBtnFlag()
				slot4 = slot0_1

				slot4:OnSwitch(slot0_1.modLockFilter, slot0_1.isFilterLockForMod, function (slot0)
					slot0_1.isFilterLockForMod = slot0

					slot0_1:filter()
				end)
			end

			slot3 = slot0_1.shipContainer:GetComponentInChildren(typeof(GridLayoutGroup))
			slot7 = slot3.spacing.x
			slot8 = slot0_1._tf:Find("main/ship_container").rect.width - slot3.padding.left - slot3.padding.right
			slot9 = slot3.cellSize.x + slot7

			if slot9 > 0 then
				slot3.constraintCount = math.max(7, math.floor((slot8 + slot7) / slot9) - 1)
			end

			slot0_1.maxRecnetShipCnt = slot3.constraintCount

			slot0_1:filter()
		end
	})

	if slot0_1.isPhantomMode then
		setActive(slot0_1.listEmptyTF, #slot0_1.filterBluePrint == 0)
	else
		setActive(slot0_1.listEmptyTF, #slot0_1.shipVOs <= 0)
	end
end

slot0_0.isDefaultStatus = function(slot0)
	return slot0.sortIndex == ShipIndexConst.SortLevel and (not slot0.typeIndex or slot0.typeIndex == ShipIndexConst.TypeAll) and (not slot0.campIndex or slot0.campIndex == ShipIndexConst.CampAll) and (not slot0.rarityIndex or slot0.rarityIndex == ShipIndexConst.RarityAll) and (not slot0.extraIndex or slot0.extraIndex == ShipIndexConst.ExtraAll)
end

slot0_0.setShipsCount = function(slot0, slot1, slot2)
	slot0.shipsCount = slot1
	slot0.specialShipCount = slot2
end

slot0_0.GetCard = function(slot0, slot1)
	return DockyardShipItem.New(slot1, slot0.contextData.hideTagFlags, slot0.contextData.blockTagFlags)
end

slot0_0.OnClickCard = function(slot0_1, slot1)
	if slot1.shipVO then
		if not slot0_1.selecteEnabled then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_CLICK)

			DockyardScene.value = slot0_1.shipContainer.value

			slot0_1.onClick(slot1.shipVO, slot0_1.shipVOs)
		else
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(table.contains(slot0_1.selectedIds, slot1.shipVO.id) and SFX_UI_CANCEL or SFX_UI_FORMATION_SELECT)
			slot0_1:selectShip(slot1.shipVO)
		end
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_CLICK)

		if slot0_1.callbackQuit then
			slot0_1.onSelected({}, function ()
				slot0_1:back()
			end)
		elseif not slot1.isLoading then
			slot0_1.onSelected({})
			slot0_1:back()
		end
	end
end

slot0_0.OnClickPhantom = function(slot0, slot1)
	if slot1.phantomId == 0 then
		return
	else
		slot0:emit(DockyardMediator.CHANGE_SKIN, slot1)
	end
end

slot0_0.onInitItem = function(slot0_1, slot1)
	local slot3, slot2_1
	if slot0_1.scrollItems[slot1] then
		return slot0_1.scrollItems[slot1]
	end

	slot2_1 = slot0_1:GetCard(slot1)

	slot2_1:updateDetail(slot0_1.itemDetailType)

	slot2_1.isLoading = true

	onButton(slot0_1, slot2_1.go, function ()
		slot0_1:OnClickCard(slot2_1)
	end)

	slot3 = GetOrAddComponent(slot2_1.go, "UILongPressTrigger").onLongPressed

	if slot0_1.contextData.preView == NewBackYardShipInfoLayer.__cname then
		slot3:RemoveAllListeners()
		slot3:AddListener(function ()
			if slot2_1.shipVO then
				slot0_1.contextData.selectedIds = slot0_1.selectedIds

				slot0_1.onClick(slot2_1.shipVO, underscore.select(slot0_1.shipVOs, function (slot0)
					return slot0
				end), slot0_1.contextData)
			end
		end)
	else
		slot3:RemoveAllListeners()
	end

	slot0_1.scrollItems[slot1] = slot2_1

	return slot2_1
end

slot0_0.getOrInitPhantom = function(slot0, slot1)
	slot0.scrollPhantoms[slot1] = slot0.scrollPhantoms[slot1] or {
		isClear = true,
		go = slot1,
		tf = tf(slot1),
		updateSelected = function (slot0_2, slot1_2)
			slot0_2.shipCard:updateSelected(slot1_2[0])
			eachChild(slot0_2.tf:Find("phantoms"), function (slot0, slot1)
				local slot2, slot5
				slot2 = slot0_2.phantoms[slot1 + 1 + 1]
				slot5 = slot0

				setActive(slot0.Find(slot5, "selected"), slot2 and slot1_2[slot2.phantomId])
			end)
		end,
		clear = function (slot0)
			if slot0.isClear then
				return
			end

			slot0.shipCard:clear()

			slot0.isClear = true
		end
	}

	return slot0.scrollPhantoms[slot1]
end

slot0_0.updatePhantomGroup = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot4_1
	slot3 = slot0_1:getOrInitPhantom(slot2)
	slot3.isClear = false
	slot0_1.phantomGroupDic[slot1.shipId] = slot2
	slot3.shipCard = slot3.shipCard or slot0_1:GetCard(slot3.tf:Find("card"):GetChild(0).gameObject)
	slot4_1 = slot0_1.shipVOsById[slot1.shipId]:getAllShipPhantom()

	assert(slot4_1[1].phantomId == 0)

	slot3.phantoms = slot4_1

	slot3.shipCard:update(slot4_1[1])
	slot3.shipCard:updateSelected(underscore.any(slot0_1.selectedIds, function (slot0)
		return slot0 == slot4_1[1].id
	end))
	slot0_1:updateItemBlackBlock(slot3.shipCard)

	slot3.shipCard.isLoading = false

	slot3.shipCard:updateIntimacyEnergy(false)
	slot3.shipCard:updateIntimacy(false)
	onButton(slot0_1, slot3.shipCard.tr, function ()
		slot0_1:OnClickPhantom(slot4_1[1])
	end, SFX_UI_CLICK)

	slot6 = slot3.tf:Find("phantoms")

	UIItemList.StaticAlign(slot6, slot6:GetChild(0), getGameset("technology_shadow_num")[1], function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot4_1[slot1 + 1]

			setActive(slot2:Find("skin"), tobool(slot3_2))
			setActive(slot2:Find("lock"), not slot3_2)

			if slot3_2 then
				local slot5_2, slot6_2
				GetImageSpriteFromAtlasAsync("shipYardIcon/" .. slot3_2:getPainting(), "", slot2:Find("skin/Image"))
				changeToScrollText(slot2:Find("skin/name/Text"), pg.ship_skin_template[slot3_2:getSkinId()].name)
				setActive(slot2:Find("skin/status"), false)

				slot5_2 = slot3_2:GetShipPhantomMark()

				setActive(slot2:Find("selected"), underscore.any(slot0_1.selectedMarks or {}, function (slot0)
					return slot5_2 == slot0
				end))
				setActive(slot2:Find("skin/mark/base"), slot0_1.contextData.mode ~= slot0_0.MODE_SHIP_PHANTOM)
				setActive(slot2:Find("skin/mark/toggle"), slot0_1.contextData.mode == slot0_0.MODE_SHIP_PHANTOM)

				slot6_2 = slot3_2:getRandomFlag()

				onToggle(slot0_1, slot2:Find("skin/mark/toggle"), function (slot0)
					if slot0 ~= slot6_2 then
						slot6_2 = slot0

						slot0_1:emit(DockyardMediator.CHANGE_RANDOM_FLAG, slot3_2:GetShipPhantomMark(), slot6_2)
					end
				end, SFX_UI_CLICK)
				triggerToggle(slot2:Find("skin/mark/toggle"), slot6_2)
			else
				setActive(slot2:Find("selected"), false)
			end

			onButton(slot0_1, slot2, function ()
				if slot3_2 then
					slot0_1:OnClickPhantom(slot3_2)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("shadow_unlock_tip"))
				end
			end, SFX_UI_CLICK)
		end
	end)
end

slot0_0.showEnergyDesc = function(slot0_1, slot1, slot2)
	local slot3
	if LeanTween.isTweening(go(slot0_1.energyDescTF)) then
		LeanTween.cancel(go(slot0_1.energyDescTF))

		slot0_1.energyDescTF.localScale = Vector3.one
	end

	setText(slot0_1.energyDescTextTF, i18n(slot2))

	slot0_1.energyDescTF.position = slot1

	setActive(slot0_1.energyDescTF, true)

	slot3 = LeanTween.scale(slot0_1.energyDescTF, Vector3.zero, 0.2)
	slot3 = slot3:setDelay(1)
	slot3 = slot3:setFrom(Vector3.one)

	slot3:setOnComplete(System.Action(function ()
		slot0_1.energyDescTF.localScale = Vector3.one

		setActive(slot0_1.energyDescTF, false)
	end))
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot5_1
	slot3 = slot0.shipVOs[slot1 + 1]
	slot0.cardItemDic[slot3 and slot3.id or 0] = slot2
	slot5_1 = slot0:onInitItem(slot2)

	slot5_1:update(slot3)

	if slot0.contextData.mode == DockyardScene.MODE_WORLD then
		slot5_1:updateWorld()
	end

	slot5_1:updateSelected(slot5_1.shipVO and underscore.any(slot0.selectedIds, function (slot0)
		return slot5_1.shipVO.id == slot0
	end))
	slot0:updateItemBlackBlock(slot5_1)

	slot5_1.isLoading = false

	slot5_1:updateIntimacyEnergy(slot0.contextData.energyDisplay or slot0.sortIndex == ShipIndexConst.SortEnergy)
	slot5_1:updateIntimacy((slot0.sortIndex == ShipIndexConst.SortIntimacy or slot0.extraIndex == ShipIndexConst.ExtraMarry) and slot0.contextData.mode ~= DockyardScene.MODE_UPGRADE)
end

slot0_0.onReturnItem = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.scrollItems[slot2]

	if slot3 then
		slot3:clear()
	end
end

slot0_0.updateIndexDatas = function(slot0)
	slot0.contextData.indexDatas = slot0.contextData.indexDatas or {}
	slot0.contextData.indexDatas.sortIndex = slot0.sortIndex
	slot0.contextData.indexDatas.typeIndex = slot0.typeIndex
	slot0.contextData.indexDatas.campIndex = slot0.campIndex
	slot0.contextData.indexDatas.rarityIndex = slot0.rarityIndex
	slot0.contextData.indexDatas.extraIndex = slot0.extraIndex
end

slot0_0.initIndexPanel = function(slot0_1)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(DockyardMediator.OPEN_DOCKYARD_INDEX, {
			indexDatas = Clone(slot0_1.contextData.indexDatas),
			customPanels = {
				minHeight = 650,
				sortIndex = {
					isSort = true,
					mode = CustomIndexLayer.Mode.OR,
					options = ShipIndexConst.SortIndexs,
					names = ShipIndexConst.SortNames
				},
				sortPropertyIndex = {
					blueSeleted = true,
					mode = CustomIndexLayer.Mode.OR,
					options = ShipIndexConst.SortPropertyIndexs,
					names = ShipIndexConst.SortPropertyNames
				},
				typeIndex = {
					blueSeleted = true,
					mode = CustomIndexLayer.Mode.AND,
					options = ShipIndexConst.TypeIndexs,
					names = ShipIndexConst.TypeNames
				},
				campIndex = {
					blueSeleted = true,
					mode = CustomIndexLayer.Mode.AND,
					options = ShipIndexConst.CampIndexs,
					names = ShipIndexConst.CampNames
				},
				rarityIndex = {
					blueSeleted = true,
					mode = CustomIndexLayer.Mode.AND,
					options = ShipIndexConst.RarityIndexs,
					names = ShipIndexConst.RarityNames
				},
				extraIndex = {
					blueSeleted = true,
					mode = CustomIndexLayer.Mode.OR,
					options = ShipIndexConst.ExtraIndexs,
					names = ShipIndexConst.ExtraNames
				},
				layoutPos = Vector2(0, -25)
			},
			groupList = {
				{
					titleTxt = "indexsort_sort",
					dropdown = false,
					titleENTxt = "indexsort_sorteng",
					tags = {
						"sortIndex"
					},
					simpleDropdown = {
						"sortPropertyIndex"
					}
				},
				{
					dropdown = false,
					titleENTxt = "indexsort_indexeng",
					titleTxt = "indexsort_index",
					tags = {
						"typeIndex"
					}
				},
				{
					dropdown = false,
					titleENTxt = "indexsort_campeng",
					titleTxt = "indexsort_camp",
					tags = {
						"campIndex"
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
			callback = function (slot0)
				slot0_1.sortIndex = slot0.sortIndex
				slot0_1.typeIndex = slot0.typeIndex
				slot0_1.campIndex = slot0.campIndex
				slot0_1.rarityIndex = slot0.rarityIndex
				slot0_1.extraIndex = slot0.extraIndex

				slot0_1:updateIndexDatas()
				slot0_1:filter()
			end
		})
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.preferenceBtn, function (slot0)
		if slot0 then
			slot0_1.commonTag = Ship.PREFERENCE_TAG_COMMON
		else
			slot0_1.commonTag = Ship.PREFERENCE_TAG_NONE
		end

		slot0_1:filter()
	end)
end

slot0_0.setShips = function(slot0, slot1)
	local slot2, slot8
	slot0.shipVOsById = slot1
	slot2 = getProxy(TechnologyProxy)
	slot0.shipBluePrints = {}

	for slot6, slot7 in ipairs(slot2:getAllBluePrintShipIds()) do
		slot8 = getProxy(BayProxy):getShipById(slot7)

		if #slot8:getAllShipPhantomMarks() > 1 then
			table.insert(slot0.shipBluePrints, slot2:getBluePrintById(slot8.groupId))
		end
	end

	table.sort(slot0.shipBluePrints, CompareFuncs({
		function (slot0)
			return slot0:getConfig("blueprint_version")
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	slot0:updateBarInfo()
end

slot0_0.updateBarInfo = function(slot0)
	setActive(slot0.bottomTipsText, slot0.contextData.leftTopInfo)
	setText(slot0.bottomTipsText, slot0.contextData.leftTopInfo and i18n("dock_yard_left_tips", slot0.contextData.leftTopInfo) or "")
	setActive(slot0.bottomTipsWithFrame, slot0.contextData.leftTopWithFrameInfo)
	setText(slot0.bottomTipsWithFrame:Find("Text"), slot0.contextData.leftTopWithFrameInfo or "")

	if slot0.contextData.mode == slot0_0.MODE_WORLD or slot0.contextData.mode == slot0_0.MODE_GUILD_BOSS or slot0.contextData.mode == slot0_0.MODE_REMOULD or slot0.isPhantomMode then
		setActive(slot0.leftTipsText, false)
	else
		setActive(slot0.leftTipsText, true)
		slot0:updateCapacityDisplay()
	end
end

slot0_0.updateCapacityDisplay = function(slot0)
	setActive(slot0.leftTipsText:Find("plus"), not slot0.isCapacityMeta)
	setActive(slot0.leftTipsText:Find("tip"), slot0.isCapacityMeta)
	setActive(slot0.leftTipsText:Find("switch/off"), not slot0.isCapacityMeta)
	setActive(slot0.leftTipsText:Find("switch/on"), slot0.isCapacityMeta)

	if slot0.isCapacityMeta then
		setText(slot0.leftTipsText:Find("label"), i18n("specialshipyard_name"))
		setText(slot0.leftTipsText:Find("Text"), slot0.specialShipCount)
	else
		setText(slot0.leftTipsText:Find("label"), i18n("ship_dockyardScene_capacity"))
		setText(slot0.leftTipsText:Find("Text"), slot0.shipsCount .. "/" .. slot0.player:getMaxShipBag())
	end
end

slot0_0.initWorldPanel = function(slot0_1)
	local slot3
	slot3 = slot0_1.worldPanel

	onButton(slot0_1, slot3:Find("btn_repair"), function ()
		if #slot0_1.selectedIds > 0 then
			slot0_1:repairWorldShip(slot0_1.shipVOsById[slot0_1.selectedIds[1]])
		end
	end, SFX_PANEL)

	slot3 = slot0_1.worldPanel

	onButton(slot0_1, slot3:Find("btn_repair_all"), function ()
		local slot2, slot7, slot0_2, slot1_2
		slot0_2 = {}
		slot1_2 = 0

		for slot5, slot6 in pairs(slot0_1.shipVOsById) do
			slot7 = WorldConst.FetchWorldShip(slot6.id)

			if slot7:IsBroken() or not slot7:IsHpFull() then
				table.insert(slot0_2, slot7.id)

				slot1_2 = slot1_2 + nowWorld():CalcRepairCost(slot7)
			end
		end

		if #slot0_2 == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_ship_repair_no_need"))
		else
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("world_ship_repair_all", slot1_2),
				onYes = function ()
					slot0_1:emit(DockyardMediator.ON_SHIP_REPAIR, slot0_2, slot1_2)
				end
			})
		end
	end, SFX_PANEL)
end

slot0_0.repairWorldShip = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = WorldConst.FetchWorldShip(slot1.id)
	slot3_1 = nowWorld():CalcRepairCost(slot2_1)

	if slot2_1:IsBroken() then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = i18n("world_ship_repair_2", slot1:getName(), slot3_1),
			onYes = function ()
				slot0_1:emit(DockyardMediator.ON_SHIP_REPAIR, {
					slot2_1.id
				}, slot3_1)
			end
		})
	elseif not slot2_1:IsHpFull() then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = i18n("world_ship_repair_1", slot1:getName(), slot3_1),
			onYes = function ()
				slot0_1:emit(DockyardMediator.ON_SHIP_REPAIR, {
					slot2_1.id
				}, slot3_1)
			end
		})
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_ship_repair_no_need"))
	end
end

slot0_0.filter = function(slot0)
	local slot2, slot3, slot8, slot9
	LoadImageSpriteAtlasAsync("ui/dockyardui_atlas", slot0:isDefaultStatus() and "shaixuan_off" or "shaixuan_on", slot0.indexBtn, true)

	if slot0.isRemouldOrUpgradeMode then
		slot0:filterForRemouldAndUpgrade()
	else
		slot0:filterCommon()
	end

	slot2 = 0

	if slot0.contextData.quitTeam then
		slot2 = slot2 + 1

		table.insert(slot0.shipVOs, slot2, false)
	end

	if slot0.contextData.priorEquipUpShipIDList then
		slot3 = {}

		for slot7, slot8 in ipairs(slot0.contextData.priorEquipUpShipIDList) do
			slot3[slot8] = true
		end

		for slot7 = #slot0.shipVOs, 1, -1 do
			slot8 = type(slot0.shipVOs[slot7]) == "table" and slot0.shipVOs[slot7].id

			if slot3[slot8] then
				slot3[slot8] = table.remove(slot0.shipVOs, slot7)
			end
		end

		for slot7, slot8 in ipairs(slot0.contextData.priorEquipUpShipIDList) do
			slot9 = slot3[slot8]

			if type(slot9) == "table" then
				table.insert(slot0.shipVOs, slot2 + 1, slot9)
			end
		end
	end

	if slot0_0.MODE_OVERVIEW == slot0.contextData.mode and DockyardScene.value then
		slot0:updateShipCount(DockyardScene.value or 0)

		DockyardScene.value = nil
	else
		slot0:updateShipCount(0)
	end
end

slot0_0.filterForRemouldAndUpgrade = function(slot0)
	local slot3, slot1_1, slot2_1
	slot0.shipVOs = {}
	slot1_1 = slot0.isFilterLockForMod
	slot2_1 = slot0.isFilterLevelForMod

	slot3 = function(slot0)
		local slot1
		slot1 = true

		if not slot1_1 and slot0.lockState == Ship.LOCK_STATE_LOCK then
			slot1 = false
		end

		if not slot2_1 and slot0.level > 1 then
			slot1 = false
		end

		return slot1
	end

	for slot7, slot8 in pairs(slot0.shipVOsById) do
		if slot3(slot8) then
			table.insert(slot0.shipVOs, slot8)
		end
	end

	table.sort(slot0.shipVOs, CompareFuncs({
		function (slot0)
			return slot0.level
		end,
		function (slot0)
			return slot0:isTestShip() and 1 or 0
		end
	}))
end

slot0_0.filterCommon = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot3_1
	slot0_1.shipVOs = {}
	slot1 = slot0_1.sortIndex

	slot2 = function(slot0)
		if slot0_1.contextData.mode ~= slot0_0.MODE_GUILD_BOSS then
			return true
		end

		if slot0_1.isShowAssultShips then
			return true
		end

		if not slot0.user then
			return true
		end

		if slot0.user.id == slot0_1.player.id then
			return true
		end

		return false
	end

	for slot6, slot7 in pairs(slot0_1.shipVOsById) do
		if slot0_1.contextData.blockLock and slot7:GetLockState() == Ship.LOCK_STATE_LOCK then
			-- Nothing
		elseif slot0_1.teamTypeFilter and slot7:getTeamType() ~= slot0_1.teamTypeFilter then
			-- Nothing
		elseif ShipIndexConst.filterByType(slot7, slot0_1.typeIndex) and ShipIndexConst.filterByCamp(slot7, slot0_1.campIndex) and ShipIndexConst.filterByRarity(slot7, slot0_1.rarityIndex) and ShipIndexConst.filterByExtra(slot7, slot0_1.extraIndex) and (slot0_1.commonTag == Ship.PREFERENCE_TAG_NONE or slot0_1.commonTag == slot7:GetPreferenceTag()) and slot2(slot7) then
			table.insert(slot0_1.shipVOs, slot7)
		end
	end

	slot3_1 = slot0_1.searchBar:GetInputText()

	if slot3_1 and slot3_1 ~= "" then
		slot0_1.shipVOs = underscore.filter(slot0_1.shipVOs, function (slot0)
			return slot0:IsMatchKey(slot3_1)
		end)
	end

	slot4, slot5 = ShipIndexConst.getSortFuncAndName(slot1, slot0_1.selectAsc)

	if (slot1 ~= ShipIndexConst.SortIntimacy and true or false) and not defaultValue((slot0_1.contextData.hideTagFlags or {}).inFleet, ShipStatus.TAG_HIDE_BASE.inFleet) then
		table.insert(slot4, 1, function (slot0)
			return slot0:getFlag("inFleet") and 0 or 1
		end)
	end

	if slot4 then
		slot0_1:SortShips(slot4)
	end

	slot0_1:updateSelected()
	setActive(slot0_1.sortImgAsc, slot0_1.selectAsc)
	setActive(slot0_1.sortImgDesc, not slot0_1.selectAsc)
	setText(slot0_1.sortBtn:Find("Image"), i18n(slot5))
end

slot0_0.SortShips = function(slot0, slot1)
	if pg.NewGuideMgr.GetInstance():IsBusy() then
		local slot2_1
		slot2_1 = {
			101171,
			201211,
			401231,
			301051
		}
		slot1 = {
			function (slot0)
				return table.contains(slot2_1, slot0.configId) and 0 or 1
			end
		}
	elseif slot0.isFormTactics then
		table.insert(slot1, 1, function (slot0)
			return slot0:getNation() == Nation.META and 1 or 0
		end)
		table.insert(slot1, 1, function (slot0)
			return slot0:isFullSkillLevel() and 1 or 0
		end)
	elseif slot0.contextData.mode == slot0_0.MODE_OVERVIEW or slot0.contextData.mode == slot0_0.MODE_SELECT then
		table.insert(slot1, 1, function (slot0)
			return -slot0.activityNpc
		end)
	elseif slot0.contextData.mode == slot0_0.MODE_GUILD_BOSS then
		table.insert(slot1, 1, function (slot0)
			return slot0.guildRecommand and 0 or 1
		end)
	end

	table.sort(slot0.shipVOs, CompareFuncs(slot1))
end

slot0_0.UpdateGuildViewEquipmentsBtn = function(slot0)
	setActive(slot0.viewEquipmentBtn, slot0.contextData.mode == slot0_0.MODE_GUILD_BOSS and #slot0.selectedIds > 0)
end

slot0_0.GetSelectCount = function(slot0)
	return #slot0.selectedIds
end

slot0_0.GetConfirmSelect = function(slot0)
	return slot0.selectedIds
end

slot0_0.didEnter = function(slot0_1)
	if slot0_1:isLayer() then
		slot0_1:OverlayPanel(slot0_1._tf, {
			groupDelta = -1
		})
	end

	slot0_1:OverlayPanel(slot0_1.blurPanel)
	slot0_1:PlayUIAnimation(slot0_1.blurPanel, "enter")
	setActive(slot0_1.stampBtn, getProxy(TaskProxy):mingshiTouchFlagEnabled() and slot0_1.contextData.mode ~= slot0_0.MODE_GUILD_BOSS)
	slot0_1:UpdateGuildViewEquipmentsBtn()
	onButton(slot0_1, slot0_1.stampBtn, function ()
		getProxy(TaskProxy):dealMingshiTouchFlag(1)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.topPanel:Find("back"), function ()
		slot0_1:back()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.sortBtn, function ()
		slot0_1.selectAsc = not slot0_1.selectAsc

		slot0_1:filter()
	end, SFX_UI_CLICK)
	onToggle(slot0_1, slot0_1.assultBtn, function (slot0)
		slot0_1.isShowAssultShips = slot0

		slot0_1:filter()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.viewEquipmentBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.selectedIds[#slot0_1.selectedIds]

		if not slot0 then
			return
		end

		slot1 = slot0_1.shipVOsById[slot0]

		slot0_1.guildShipEquipmentsPage:ExecuteAction("Show", slot1, slot1.user)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.attrBtn, function ()
		if not slot0_1.isFormTactics then
			slot0_1.itemDetailType = (slot0_1.itemDetailType + 1) % 4
		else
			slot0_1.itemDetailType = slot0_1.itemDetailType == DockyardShipItem.DetailType0 and DockyardShipItem.DetailType3 or DockyardShipItem.DetailType0
		end

		setActive(slot0_1.attrBtn:Find("off"), slot0_1.itemDetailType == DockyardShipItem.DetailType0)
		setActive(slot0_1.attrBtn:Find("on"), slot0_1.itemDetailType ~= DockyardShipItem.DetailType0)

		slot0_1.attrBtn:GetComponent("Button").targetGraphic = slot0_1.itemDetailType == DockyardShipItem.DetailType0 and imageOff or imageOn

		slot0_1:updateItemDetailType()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.selectPanel:Find("cancel_button"), function ()
		if slot0_1.animating then
			return
		end

		if slot0_1.contextData.mode == slot0_0.MODE_DESTROY then
			if #slot0_1.selectedIds > 0 then
				slot0_1:unselecteAllShips()
				slot0_1:back()
			else
				slot0_1:back()
			end
		else
			slot0_1:back()

			return
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.selectPanel:Find("confirm_button"), function ()
		local slot0, slot1_2
		if slot0_1.animating then
			return
		end

		if slot0_1.contextData.mode == slot0_0.MODE_DESTROY then
			slot0, slot1_2 = slot0_1:checkDestroyGold()

			if not slot0 or not slot1_2 then
				if not slot0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_retire"))
				elseif not slot0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_retire"))
				end

				return
			end
		end

		if slot0_1:GetSelectCount() < slot0_1.selectedMin then
			if slot0_1.leastLimitMsg then
				pg.TipsMgr.GetInstance():ShowTips(slot0_1.leastLimitMsg)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_dockyardScene_error_choiseRoleMore", slot0_1.selectedMin))
			end

			return
		end

		if slot0_1.contextData.mode == slot0_0.MODE_DESTROY then
			slot0_1:displayDestroyPanel()
		else
			local slot1_2_1
			slot0 = {}

			if slot0_1.contextData.destroyCheck then
				slot1_2 = underscore.map(slot0_1.selectedIds, function (slot0)
					return slot0_1.shipVOsById[slot0]
				end)

				table.insert(slot0, function (slot0)
					slot0_1:checkDestroyShips(slot1_2, slot0)
				end)
			end

			slot1_2_1 = slot0_1:GetConfirmSelect()

			if slot0_1.confirmSelect then
				table.insert(slot0, function (slot0_3)
					slot0_1.confirmSelect(slot1_2_1, function ()
						slot0_3(true)
					end, slot0_3)
				end)
				seriesAsync(slot0, function (slot0)
					if slot0 then
						slot0_1.onSelected(slot1_2_1)
					end

					slot0_1:back()
				end)
			else
				table.insert(slot0, function (slot0)
					if slot0_1.callbackQuit then
						slot0_1.onSelected(slot1_2_1, slot0)
					else
						slot0_1.onSelected(slot1_2_1)
						slot0()
					end
				end)
				seriesAsync(slot0, function ()
					slot0_1:back()
				end)
			end
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.selectPanel:Find("quick_select"), function ()
		local slot1, slot6, slot10, slot11, slot12, slot13, slot14, slot15, slot20, slot21, slot22, slot0_2, slot2_2, slot4_2, slot5_2, slot7_2, slot8_2, slot9_2
		if slot0_1.animating then
			return
		end

		slot0_2 = {
			PlayerPrefs.GetInt("QuickSelectRarity1", 3),
			PlayerPrefs.GetInt("QuickSelectRarity2", 4),
			PlayerPrefs.GetInt("QuickSelectRarity3", 2)
		}
		slot1 = 3
		slot2_2 = {}

		for slot6, slot7_2 in pairs(slot0_2) do
			if slot7_2 ~= 0 then
				slot2_2[slot7_2] = slot2_2[slot7_2] or slot1
				slot1 = slot1 - 1
			end
		end

		slot4_2 = {}
		slot5_2 = {}

		for slot9_2, slot10 in pairs(getProxy(BayProxy):getShips()) do
			if slot10:isMaxStar() then
				slot4_2[slot10:getGroupId()] = true
			else
				slot11 = slot10:getMaxStar() - slot10:getStar() + 1

				if slot10:GetLockState() == Ship.LOCK_STATE_UNLOCK then
					slot11 = slot11 + 1
				end

				slot12 = slot5_2[slot10:getGroupId()]
				slot14 = slot10
				slot5_2[slot10.getGroupId(slot14)] = slot12 and slot12 < slot11 and slot12 or slot11
			end
		end

		slot6 = _.select(slot0_1.shipVOs, function (slot0)
			return slot0.configId ~= 100001 and slot0.configId ~= 100011 and slot0:GetLockState() == Ship.LOCK_STATE_UNLOCK and table.contains(slot0_2, slot0:getRarity()) and slot0.level == 1 and not slot0_1.blacklist[slot0:getGroupId()] and not table.contains(slot0_1.selectedIds, slot0.id) and not slot0:hasAnyFlag({
				"inFleet",
				"inChapter",
				"inWorld",
				"inEvent",
				"inBackyard",
				"inClass",
				"inTactics",
				"inExercise",
				"inAdmiral",
				"inElite",
				"inActivity",
				"inGuildEvent",
				"inGuildBossEvent"
			})
		end)

		if not _.all(slot6, function (slot0)
			return slot0_1.blacklist[slot0:getGroupId()]
		end) then
			slot6 = _.select(slot6, function (slot0)
				return not slot0_1.blacklist[slot0:getGroupId()]
			end)
		elseif #slot0_1.selectedIds > 0 then
			slot6 = {}
		end

		table.sort(slot6, function (slot0, slot1)
			local slot2, slot3
			slot2 = slot2_2[slot0:getRarity()]
			slot2 = slot2 or 0
			slot3 = slot2_2[slot1:getRarity()]
			slot3 = slot3 or 0

			if slot2 == slot3 then
				if slot0:getGroupId() == slot1:getGroupId() then
					return slot1.createTime < slot0.createTime
				end

				return slot1.configId < slot0.configId
			else
				return slot3 < slot2
			end
		end)

		slot7_2 = PlayerPrefs.GetString("QuickSelectWhenHasAtLeastOneMaxstar", "KeepNone")
		slot8_2 = PlayerPrefs.GetString("QuickSelectWithoutMaxstar", "KeepAll")
		slot9_2 = {}
		slot6 = _.select(slot6, function (slot0)
			if slot4_2[slot0:getGroupId()] then
				if slot7_2 == "KeepNone" then
					return true
				elseif slot7_2 == "KeepOne" then
					if not slot9_2[slot0:getGroupId()] then
						slot9_2[slot0:getGroupId()] = true

						return false
					end

					return true
				elseif slot7_2 == "KeepAll" then
					return false
				end
			elseif slot8_2 == "KeepNone" then
				return true
			elseif slot8_2 == "KeepNeeded" then
				if slot5_2[slot0:getGroupId()] > 0 then
					slot5_2[slot0:getGroupId()] = slot5_2[slot0:getGroupId()] - 1

					return false
				end

				return true
			elseif slot8_2 == "KeepAll" then
				return false
			end
		end)
		slot10 = 0
		slot11 = false
		slot12 = false
		slot13 = 0
		slot14 = 0

		for slot18, slot19 in ipairs(slot0_1.selectedIds) do
			slot21, slot22 = slot0_1.shipVOsById[slot19]:calReturnRes()
			slot13 = slot13 + slot21
			slot14 = slot14 + slot22
		end

		for slot18, slot19 in ipairs(slot6) do
			if slot0_1.selectedMax > 0 and slot0_1.selectedMax <= slot0_1:GetSelectCount() then
				break
			end

			slot20, slot21 = slot19:calReturnRes()
			slot11 = slot0_1.player:OilMax(slot14 + slot21)

			if slot0_1.player:GoldMax(slot13 + slot20) then
				break
			end

			slot10 = slot10 + 1

			slot0_1:selectShip(slot19)
		end

		if slot10 == 0 then
			if slot12 then
				if #slot0_1.selectedIds == 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_retire"))
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title"))
				end
			elseif #slot0_1.selectedIds > 0 then
				slot0_1:displayDestroyPanel()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("retire_selectzero"))
			end
		elseif slot11 then
			slot15 = pg.MsgboxMgr.GetInstance()

			slot15:ShowMsgBox({
				content = i18n("oil_max_tip_title") .. i18n("resource_max_tip_retire_1"),
				onYes = function ()
					slot0_1:displayDestroyPanel()
				end
			})
		else
			slot0_1:displayDestroyPanel()
		end
	end, SFX_CONFIRM)

	if isActive(slot0_1.togglePhantom) then
		triggerToggle(slot0_1.togglePhantom, tobool(slot0_1.inPhantom))
	else
		slot0_1:SwitchContainerDisplay()
	end

	slot0_1:updateBarInfo()

	if slot0_1.contextData.mode == slot0_0.MODE_WORLD then
		slot0_1:initWorldPanel()
	elseif slot0_1.contextData.mode == slot0_0.MODE_DESTROY and not LOCK_DESTROY_GUIDE then
		pg.SystemGuideMgr.GetInstance():Play(slot0_1)
	end

	setAnchoredPosition(slot0_1.topPanel, {
		y = slot0_1.topPanel.rect.height
	})
	setAnchoredPosition(slot0_1.selectPanel, {
		y = -1 * slot0_1.selectPanel.rect.height
	})
	onNextTick(function ()
		if slot0_1.exited then
			return
		end

		slot0_1:uiStartAnimating()
	end)

	slot0_1.bulinTip = AprilFoolBulinSubView.ShowAprilFoolBulin(slot0_1)

	onButton(slot0_1, slot0_1.settingBtn, function ()
		slot0_1.settingPanel:Load()
		slot0_1.settingPanel:ActionInvoke("Show")
	end)
	pg.SystemGuideMgr.GetInstance():Play(slot0_1)
end

slot0_0.TriggerCard = function(slot0_1, slot1_1)
	local slot2, slot3, slot7, slot8, slot9, slot10, slot11, slot4_1, slot5_1, slot6_1
	slot2 = slot0_1.selectedIds[1]

	if not slot2 then
		return
	end

	slot3 = nil

	for slot7, slot8 in ipairs(slot0_1.shipVOs) do
		if slot8 then
			slot9 = slot8.id

			if slot9 == slot2 then
				slot3 = slot7

				break
			end
		end
	end

	if not slot3 then
		return
	end

	slot4_1 = slot3
	slot5_1 = nil

	slot5_1 = function()
		local slot0
		slot4_1 = slot4_1 + slot1_1
		slot0 = slot0_1.shipVOs[slot4_1]

		if not slot0 or slot0_1.checkShip(slot0) then
			return slot0
		else
			return slot5_1()
		end
	end

	slot6_1 = slot5_1()

	if not slot6_1 then
		return
	end

	slot7 = function()
		local slot0
		slot0 = nil

		for slot4, slot5 in pairs(slot0_1.scrollItems) do
			if slot5.shipVO and slot5.go.name ~= "-1" and slot5.shipVO.id == slot6_1.id then
				slot0 = slot5

				break
			end
		end

		return slot0
	end

	slot8 = slot0_1.cardItemDic[slot2]
	slot9 = slot8 and slot0_1.scrollItems[slot8]

	if slot9 then
		slot10 = slot9.shipVO.id

		if slot10 ~= slot6_1.id or not slot9 then
			slot10 = nil
		end
	end

	if slot10 and not getBounds(slot0_1._tf:Find("main/ship_container")):Intersects(getBounds(slot10.tr)) then
		slot0_1.shipContainer:SetNormalizedPosition(slot0_1.shipContainer.value + slot1_1 * (slot0_1.shipContainer:HeadIndexToValue(slot0_1.maxRecnetShipCnt) - slot0_1.shipContainer:HeadIndexToValue(1)), 1)
	end

	if not slot10 then
		slot0_1.shipContainer:SetNormalizedPosition(slot0_1.shipContainer.value + (math.ceil(slot4_1 / slot0_1.maxRecnetShipCnt) - math.ceil(slot3 / slot0_1.maxRecnetShipCnt)) * (slot0_1.shipContainer:HeadIndexToValue(slot0_1.maxRecnetShipCnt) - slot0_1.shipContainer:HeadIndexToValue(1)), 1)

		slot10 = slot7()
	end

	if slot10 then
		triggerButton(slot10.tr)

		slot11 = slot0_1.shipVOsById[slot10.shipVO.id]

		slot0_1.guildShipEquipmentsPage:Refresh(slot11, slot11.user)
	end
end

slot0_0.OnSwitch = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = function()
		setActive(slot1_1:Find("off"), not slot2_1)
		setActive(slot1_1:Find("on"), slot2_1)
	end

	onButton(slot0, slot1_1, function ()
		slot2_1 = not slot2_1

		if slot3_1 then
			slot3_1(slot2_1)
		end

		slot4_1()
	end, SFX_PANEL)
	slot4_1()
end

slot0_0.OnShipSkinChanged = function(slot0, slot1)
	local slot3, slot4, slot5, slot2_1
	slot2_1, slot3 = ShipPhantom.UnpackMark(slot1)
	slot4 = slot0.phantomGroupDic[slot2_1]
	slot5 = slot4 and slot0.scrollPhantoms[slot4]

	if slot5 and slot5.shipCard.shipVO.id == slot2_1 then
		slot0:updatePhantomGroup(underscore.detect(slot0.filterBluePrint, function (slot0)
			return slot0.shipId == slot2_1
		end), slot4)
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.destroyConfirmWindow:isShowing() then
		slot0.destroyConfirmWindow:Hide()

		return
	end

	if slot0.destroyPage:isShowing() then
		slot0.destroyPage:Hide()

		return
	end

	if slot0.settingPanel:isShowing() then
		slot0.settingPanel:Hide()

		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	slot0:back()
end

slot0_0.updateShipStatusById = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.cardItemDic[slot1]
	slot3 = slot2 and slot0.scrollItems[slot2]

	if slot3 and slot3.shipVO.id == slot1 then
		slot3:flush(slot0.selectedIds)

		if slot0.contextData.mode == DockyardScene.MODE_WORLD then
			slot3:updateWorld()
		end
	end
end

slot0_0.checkDestroyGold = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = 0
	slot3 = 0

	for slot7, slot8 in ipairs(slot0.selectedIds) do
		slot10, slot11 = slot0.shipVOsById[slot8]:calReturnRes()
		slot2 = slot2 + slot10
		slot3 = slot3 + slot11
	end

	if slot1 then
		slot4, slot5 = slot1:calReturnRes()
		slot2 = slot2 + slot4
		slot3 = slot3 + slot5
	end

	slot4 = slot0.player:OilMax(slot3)

	if slot0.player:GoldMax(slot2) then
		return false, not slot4
	end

	return true, not slot4
end

slot0_0.selectShip = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = false
	slot3 = nil

	for slot7, slot8 in ipairs(slot0_1.selectedIds) do
		if slot8 == slot1_1.id then
			slot2 = true
			slot3 = slot7

			break
		end
	end

	if slot2 or slot0_1.selectedMax == 1 and slot0_1:GetSelectCount() > 0 then
		slot3 = defaultValue(slot3, 1)
		slot4 = slot0_1.shipVOsById[slot0_1.selectedIds[slot3]]
		slot5, slot6 = slot0_1.onCancelShip(slot4, function ()
			if not slot0_1.exited then
				return
			end

			slot0_1:selectShip(slot1_1)
		end, slot0_1.selectedIds)

		if not slot5 then
			if slot6 then
				pg.TipsMgr.GetInstance():ShowTips(slot6)
			end

			return
		end

		table.remove(slot0_1.selectedIds, slot3)

		if slot0_1.selectedMax ~= 1 then
			slot0_1:updateBlackBlocks(slot4)
		end
	end

	if not slot2 then
		slot4, slot5 = slot0_1.checkShip(slot1_1, function ()
			if slot0_1.exited then
				return
			end

			slot0_1:selectShip(slot1_1)
		end, slot0_1.selectedIds)

		if not slot4 then
			if slot5 then
				pg.TipsMgr.GetInstance():ShowTips(slot5)
			end

			return
		end

		if slot0_1.selectedMax == 0 or slot0_1:GetSelectCount() < slot0_1.selectedMax then
			table.insert(slot0_1.selectedIds, slot1_1.id)

			if slot0_1.selectedMax ~= 1 then
				slot0_1:updateBlackBlocks(removeShip)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_dockyardScene_error_choiseRoleLess", slot0_1.selectedMax))

			return
		end
	end

	slot0_1:updateSelected()

	if slot0_1.contextData.mode == slot0_0.MODE_DESTROY then
		slot0_1:updateDestroyRes()
	elseif slot0_1.contextData.mode == slot0_0.MODE_MOD then
		slot0_1:updateModAttr()
	end

	slot0_1:UpdateGuildViewEquipmentsBtn()
end

slot0_0.updateBlackBlocks = function(slot0, slot1)
	if not slot0.contextData.useBlackBlock or not slot1 then
		return
	end

	for slot5, slot6 in pairs(slot0.scrollItems) do
		slot0:updateItemBlackBlock(slot6)
	end
end

slot0_0.updateItemBlackBlock = function(slot0, slot1)
	if slot0.contextData.useBlackBlock then
		if slot0.selectedMax == 1 then
			slot1:updateBlackBlock(slot0.contextData.otherSelectedIds)
		else
			slot1:updateBlackBlock(slot0.selectedIds)
		end
	else
		slot1:updateBlackBlock()
	end
end

slot0_0.unselecteAllShips = function(slot0)
	slot0.selectedIds = {}

	slot0:updateSelected()
	slot0:updateDestroyRes()
end

slot0_0.updateSelected = function(slot0)
	local slot1, slot7, slot8
	if slot0.shipContainer then
		for slot4, slot5 in pairs(slot0.scrollItems) do
			if not slot5.isClear then
				local slot6_1
				slot6_1 = slot5.shipVO and slot5.shipVO.id or nil

				slot5:updateSelected(slot5.shipVO and underscore.any(slot0.selectedIds, function (slot0)
					return slot6_1 == slot0
				end))
			end
		end
	end

	if slot0.phantomContainer then
		for slot4, slot5 in pairs(slot0.scrollPhantoms) do
			if not slot5.isClear then
				local slot6_1_1
				slot6_1_1 = slot5.shipCard.shipVO.id
				slot7 = {}
				slot8 = getGameset("technology_shadow_num")[1]

				for slot12_1 = 0, slot8 do
					if slot12_1 == 0 then
						slot7[slot12_1] = underscore.any(slot0.selectedIds, function (slot0)
							return slot6_1_1 == slot0
						end)
					else
						slot7[slot12_1] = underscore.any(slot0.selectedMarks, function (slot0)
							return slot0 == ShipPhantom.PackMark(slot6_1_1, slot12_1)
						end)
					end
				end

				slot5:updateSelected(slot7)
			end
		end
	end

	if slot0.selectedMax == 0 then
		setText(slot0.selectPanel:Find("bottom_info/bg_input/count"), slot0:GetSelectCount())
	else
		slot1 = slot0:GetSelectCount()

		if slot0.contextData.mode ~= slot0_0.MODE_DESTROY or slot0:GetSelectCount() == 0 then
			slot1 = setColorStr(slot1, COLOR_WHITE)
		elseif slot0.contextData.mode == slot0_0.MODE_DESTROY then
			slot1 = setColorStr(slot1, #slot0.selectedIds == 10 and COLOR_RED or COLOR_GREEN)
		end

		setText(slot0.selectPanel:Find("bottom_info/bg_input/count"), slot1 .. "/" .. slot0.selectedMax)
	end

	if slot0:GetSelectCount() < slot0.selectedMin then
		setActive(slot0.selectPanel:Find("confirm_button/mask"), true)
	else
		setActive(slot0.selectPanel:Find("confirm_button/mask"), false)
	end

	if slot0.contextData.mode == slot0_0.MODE_MOD then
		slot0:updateModAttr()
	end
end

slot0_0.updateItemDetailType = function(slot0)
	for slot4, slot5 in pairs(slot0.scrollItems) do
		slot5:updateDetail(slot0.itemDetailType)
	end

	slot0.shipLayout.anchoredPosition = slot0.shipLayout.anchoredPosition + Vector3(0, 0.001, 0)
end

slot0_0.closeDestroyMode = function(slot0)
	setActive(slot0.awardTF, false)
	setActive(slot0.bottomTipsText, true)
end

slot0_0.updateDestroyRes = function(slot0_1)
	local slot2_1, slot3_1, slot4_1, slot5_1
	if table.getCount(slot0_1.selectedIds) == 0 then
		slot0_1:closeDestroyMode()
	else
		setActive(slot0_1.awardTF, true)
		setActive(slot0_1.bottomTipsText, false)
	end

	slot2_1, slot3_1, slot4_1 = ShipCalcHelper.CalcDestoryRes(_.map(slot0_1.selectedIds, function (slot0)
		return slot0_1.shipVOsById[slot0]
	end))
	slot5_1 = slot3_1 == 0

	if slot0_1.destroyResList then
		slot0_1.destroyResList:make(function (slot0, slot1, slot2)
			local slot3, slot4, slot5
			if slot0 == UIItemList.EventUpdate then
				slot3 = ""
				slot4 = 0

				if slot1 == 0 then
					slot4 = slot2_1
					slot3 = "Props/gold"
				elseif slot1 == 1 then
					if not slot5_1 then
						slot4 = slot3_1
						slot3 = "Props/oil"
					else
						slot5 = slot4_1[1]
						slot4 = slot5.count
						slot3 = Item.getConfigData(slot5.id).icon
					end
				elseif slot1 > 1 then
					slot5 = slot5_1 and slot4_1[slot1]
					slot5 = slot5 or slot4_1[slot1 - 1]
					slot4 = slot5.count
					slot3 = Item.getConfigData(slot5.id).icon
				end

				GetImageSpriteFromAtlasAsync(slot3, "", slot2:Find("icon"))
				setText(slot2:Find("Text"), "X" .. slot4)
			end
		end)
		slot0_1.destroyResList:align((slot5_1 and 1 or 2) + #slot4_1)
	end

	if slot0_1.destroyPage and slot0_1.destroyPage:GetLoaded() and slot0_1.destroyPage:isShowing() then
		slot0_1.destroyPage:RefreshRes()
	end
end

slot0_0.setModShip = function(slot0, slot1)
	slot0.modShip = slot1
end

slot0_0.updateModAttr = function(slot0)
	local slot2
	if table.getCount(slot0.selectedIds) == 0 then
		slot0:closeModAttr()
	else
		setActive(slot0.modAttrsTF, true)
		setActive(slot0.bottomTipsText, false)
	end

	slot1 = slot0.contextData.ignoredIds[1]
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.selectedIds) do
		table.insert(slot2, slot0.shipVOsById[slot7])
	end

	slot3 = ShipModLayer.getModExpAdditions(slot0.modShip, slot2)

	for slot7, slot8 in pairs(ShipModAttr.ID_TO_ATTR) do
		if slot7 ~= ShipModLayer.IGNORE_ID then
			slot9 = slot0.modAttrContainer:Find("attr_" .. slot7)

			setText(slot9:Find("value"), slot3[slot8])
			setText(slot9:Find("name"), ShipModAttr.id2Name(slot7))
		end
	end
end

slot0_0.closeModAttr = function(slot0)
	setActive(slot0.modAttrsTF, false)
	setActive(slot0.bottomTipsText, true)
end

slot0_0.removeShip = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.selectedIds) do
		if slot6 == slot1 then
			table.remove(slot0.selectedIds, slot5)

			break
		end
	end

	for slot5 = #slot0.shipVOs, 1, -1 do
		if slot0.shipVOs[slot5].id == slot1 then
			table.remove(slot0.shipVOs, slot5)

			break
		end
	end

	slot0.shipVOsById[slot1] = nil
end

slot0_0.updateShipCount = function(slot0, slot1)
	slot0.shipContainer:SetTotalCount(#slot0.shipVOs, defaultValue(slot1, -1))
	setActive(slot0.listEmptyTF, #slot0.shipVOs <= 0)
end

slot0_0.ClearShipsBlackBlock = function(slot0)
	if not slot0.shipVOsById then
		return
	end

	for slot4, slot5 in pairs(slot0.shipVOsById) do
		slot5.blackBlock = false
	end
end

slot0_0.willExit = function(slot0)
	local slot1
	slot0:closeDestroyMode()
	slot0:closeModAttr()
	slot0:ClearShipsBlackBlock()

	if slot0.guildShipEquipmentsPage then
		slot0.guildShipEquipmentsPage:Destroy()
	end

	if slot0.settingPanel then
		slot0.settingPanel:Destroy()
	end

	if slot0.destroyPage then
		slot0.destroyPage:Destroy()
	end

	if slot0.destroyConfirmWindow then
		slot0.destroyConfirmWindow:Destroy()
	end

	if slot0.contextData.mode == slot0_0.MODE_MOD then
		-- Nothing
	elseif not slot0.contextData.sortData then
		if _G[slot0.contextData.preView] then
			_G[slot0.contextData.preView].sortIndex = slot0.sortIndex
			_G[slot0.contextData.preView].selectAsc = slot0.selectAsc
			_G[slot0.contextData.preView].typeIndex = slot0.typeIndex
			_G[slot0.contextData.preView].campIndex = slot0.campIndex
			_G[slot0.contextData.preView].rarityIndex = slot0.rarityIndex
			_G[slot0.contextData.preView].extraIndex = slot0.extraIndex
			_G[slot0.contextData.preView].commonTag = slot0.commonTag
		else
			DockyardScene.sortIndex = slot0.sortIndex
			DockyardScene.selectAsc = slot0.selectAsc
			DockyardScene.typeIndex = slot0.typeIndex
			DockyardScene.campIndex = slot0.campIndex
			DockyardScene.rarityIndex = slot0.rarityIndex
			DockyardScene.extraIndex = slot0.extraIndex
			DockyardScene.commonTag = slot0.commonTag
		end
	end

	if slot0.shipContainer then
		slot0.shipContainer.enabled = false

		for slot4, slot5 in pairs(slot0.scrollItems) do
			slot5:clear()
			GetOrAddComponent(slot5.go, "UILongPressTrigger").onLongPressed:RemoveAllListeners()
		end
	end

	if slot0.phantomContainer then
		slot0.phantomContainer.enabled = false

		for slot4, slot5 in pairs(slot0.scrollPhantoms) do
			slot5:clear()
		end
	end

	if LeanTween.isTweening(go(slot0.energyDescTF)) then
		setActive(slot0.energyDescTF, false)
		LeanTween.cancel(go(slot0.energyDescTF))
	end

	slot0:cancelAnimating()

	if slot0.isRemouldOrUpgradeMode then
		slot1 = getProxy(SettingsProxy)

		slot1:SetDockYardLockBtnFlag(slot0.isFilterLockForMod)
		slot1:SetDockYardLevelBtnFlag(slot0.isFilterLevelForMod)
	end

	if slot0.bulinTip then
		slot0.bulinTip:Destroy()

		slot0.bulinTip = nil
	end

	if slot0.searchBar then
		slot0.searchBar:Dispose()

		slot0.searchBar = nil
	end

	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)

	if slot0:isLayer() then
		slot0:UnOverlayPanel(slot0._tf)
	end
end

slot0_0.uiStartAnimating = function(slot0)
	slot1 = slot0.topPanel:Find("back")
	slot2 = 0
	slot3 = 0.3

	if isActive(slot0.selectPanel) then
		shiftPanel(slot0.selectPanel, nil, 0, slot3, slot2, true, true)
	end
end

slot0_0.uiExitAnimating = function(slot0)
	if slot0.contextData.mode ~= slot0_0.MODE_OVERVIEW then
		shiftPanel(slot0.selectPanel, nil, -1 * slot0.selectPanel.rect.height, 0.3, 0, true, true)
	end
end

slot0_0.back = function(slot0)
	if slot0.exited then
		return
	end

	slot0:closeView()
end

slot0_0.cancelAnimating = function(slot0)
	if LeanTween.isTweening(go(slot0.topPanel)) then
		LeanTween.cancel(go(slot0.topPanel))
	end

	if LeanTween.isTweening(go(slot0.selectPanel)) then
		LeanTween.cancel(go(slot0.selectPanel))
	end

	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end
end

slot0_0.quickExitFunc = function(slot0_1)
	seriesAsync({
		function (slot0)
			if slot0_1.contextData.onQuickHome then
				slot0_1.contextData.onQuickHome(slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			slot0_1:emit(slot0_0.ON_HOME)
		end
	})
end

slot0_0.displayDestroyPanel = function(slot0)
	slot0.destroyPage:ExecuteAction("Show")
	slot0.destroyPage:ActionInvoke("Refresh", slot0.selectedIds, slot0.shipVOsById)
end

slot0_0.closeDestroyPanel = function(slot0)
	if slot0.destroyPage:isShowing() then
		slot0.destroyPage:Hide()
	end
end

slot0_0.checkDestroyShips = function(slot0_1, slot1_1, slot2)
	local slot3, slot10, slot12, slot4_1_1, slot5_1, slot6_1
	slot3 = {}

	if PlayerPrefs.GetInt("RetireProtect", 1) == 0 then
		local slot4_1
		slot4_1 = {}

		for slot8, slot9 in pairs(slot1_1) do
			slot10 = 0

			for slot14, slot15 in pairs(slot1_1) do
				if slot15:getGroupId() == slot9:getGroupId() then
					slot10 = slot10 + 1
				end
			end

			if #getProxy(BayProxy):findShipsByGroup(slot9:getGroupId()) == slot10 then
				slot12 = false

				for slot16, slot17 in pairs(slot4_1) do
					if slot17:getGroupId() == slot9:getGroupId() then
						slot12 = true

						break
					end
				end

				if not slot12 then
					table.insert(slot4_1, slot9)
				end
			end
		end

		if #slot4_1 > 0 then
			table.insert(slot3, function (slot0)
				slot0_1.destroyConfirmWindow:ExecuteAction("ShowOneShipProtect", slot4_1, slot0)
			end)
		end
	end

	slot4_1_1, slot5_1 = ShipCalcHelper.GetEliteAndHightLevelShips(slot1_1)

	if #slot4_1_1 > 0 or #slot5_1 > 0 then
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = false

			if slot0_1.contextData.mode == slot0_0.MODE_DESTROY then
				slot1 = ({
					ShipCalcHelper.CalcDestoryRes(slot1_1)
				})[4]
			end

			slot0_1.destroyConfirmWindow:ExecuteAction("Show", slot4_1_1, slot5_1, slot1, slot0)
		end)
	end

	slot6_1 = underscore.filter(slot1_1, function (slot0)
		return slot0:getFlag("inElite")
	end)

	if #slot6_1 > 0 then
		table.insert(slot3, function (slot0)
			slot0_1.destroyConfirmWindow:ExecuteAction("ShowEliteTag", slot6_1, slot0)
		end)
	end

	seriesAsync(slot3, slot2)
end

return slot0_0
