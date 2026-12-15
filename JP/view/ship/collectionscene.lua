local slot0_0, slot1_0
slot0_0 = class("CollectionScene", import("..base.BaseUI"))
slot0_0.SHOW_DETAIL = "event show detail"
slot0_0.GET_AWARD = "event get award"
slot0_0.ACTIVITY_OP = "event activity op"
slot0_0.BEGIN_STAGE = "event begin state"
slot0_0.ON_INDEX = "event on index"
slot0_0.UPDATE_RED_POINT = "CollectionScene:UPDATE_RED_POINT"
slot0_0.ShipOrderAsc = false
slot0_0.ShipIndex = {
	typeIndex = ShipIndexConst.TypeAll,
	campIndex = ShipIndexConst.CampAll,
	rarityIndex = ShipIndexConst.RarityAll,
	collExtraIndex = ShipIndexConst.CollExtraAll
}
slot0_0.ShipIndexData = {
	customPanels = {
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
		collExtraIndex = {
			blueSeleted = true,
			mode = CustomIndexLayer.Mode.AND,
			options = ShipIndexConst.CollExtraIndexs,
			names = ShipIndexConst.CollExtraNames
		}
	},
	groupList = {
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
				"collExtraIndex"
			}
		}
	}
}
slot0_0.SHIPCOLLECTION_INDEX = 1
slot0_0.MANGA_INDEX = 4
slot0_0.GALLERY_INDEX = 5
slot0_0.MUSIC_INDEX = 6

slot0_0.isDefaultStatus = function(slot0)
	return slot0_0.ShipIndex.typeIndex == ShipIndexConst.TypeAll and (slot0_0.ShipIndex.campIndex == ShipIndexConst.CampAll or slot0.contextData.toggle == 1 and slot0.contextData.cardToggle == 2) and slot0_0.ShipIndex.rarityIndex == ShipIndexConst.RarityAll and slot0_0.ShipIndex.collExtraIndex == ShipIndexConst.CollExtraAll
end

slot0_0.getUIName = function(slot0)
	return "CollectionUI"
end

slot0_0.getResource = function(slot0)
	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/collectionui",
		"ui/share/index_atlas"
	}, (function ()
		local slot0, slot12
		slot0 = {}

		for slot4, slot5 in ipairs(pg.storeup_data_template.all) do
			slot7 = ipairs
			slot8 = pg.storeup_data_template[slot5].char_list or {}

			for slot10, slot11 in slot7(slot8) do
				slot12 = ShipGroup.getDefaultSkin(slot11)

				if slot12 then
					table.insertto(slot0, ResPathSupport.GetShipSkinSpineShipModelList(slot12.id))
				end
			end
		end

		return slot0
	end)(), (function ()
		local slot0, slot7, slot8, slot9, slot10
		slot0 = {}

		for slot4, slot5 in ipairs(pg.ship_data_group.all) do
			slot7 = pg.ship_data_group[slot5].group_type
			slot8 = ShipGroup.getDefaultSkin(slot7)
			slot9 = ShipGroup.New({
				id = slot7
			})

			if slot8 then
				table.insertto(slot0, ResPathSupport.GetShipSkinPaintingShipYardIconList(slot8.id))
			end

			table.insert(slot0, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot9:rarity2bgPrint(false)))

			if pg.ship_data_trans[slot7] then
				slot10 = ShipGroup.getModSkin(slot7)

				if slot10 then
					table.insertto(slot0, ResPathSupport.GetShipSkinPaintingShipYardIconList(slot10.id))
				end

				slot9.trans = true

				table.insert(slot0, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot9:rarity2bgPrint(true)))
			end
		end

		return slot0
	end)(), (function ()
		local slot8, slot9, slot0_2, slot1_2
		slot0_2 = {}

		slot1_2 = function(slot0)
			local slot1, slot2, slot3
			slot1 = Drop.New({
				type = slot0[1],
				id = slot0[2],
				count = slot0[3]
			})

			if slot1.type == DROP_TYPE_SHIP then
				slot2 = Ship.New({
					configId = slot1.id
				})

				table.insertto(slot0_2, ResPathSupport.GetPaintingSquareIconListByPaintingName(slot2:getPainting()))
				table.insertto(slot0_2, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot2:getPainting()))
				table.insert(slot0_2, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot2:rarity2bgPrint()))
			elseif slot1.type == DROP_TYPE_EQUIP then
				table.insert(slot0_2, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Equipment.Equip, slot1:getSubClass():getConfig("icon")))
			elseif slot1.type == DROP_TYPE_FURNITURE then
				table.insert(slot0_2, ResPathSupport.CombinePath(ResPathSupport.ConstPath.FurnitureIcon, slot1:getIcon()))
			elseif slot1.type == DROP_TYPE_ITEM or slot1.type == DROP_TYPE_VITEM or slot1.type == DROP_TYPE_META_PT or slot1.type == DROP_TYPE_LOVE_LETTER then
				slot2 = slot1:getSubClass()
				slot3 = slot2.icon
				slot3 = slot3 or slot2:getConfig("icon")

				if noEmptyStr(slot3) then
					table.insert(slot0_2, slot3)
				end
			elseif slot1.type == DROP_TYPE_RESOURCE then
				slot2 = id2ItemId(slot1.id)

				if slot2 then
					slot1_2({
						DROP_TYPE_ITEM,
						slot2,
						slot1.count
					})
				end
			end
		end

		for slot5, slot6 in ipairs(pg.storeup_data_template.all) do
			slot8 = ipairs
			slot9 = pg.storeup_data_template[slot6].award_display or {}

			for slot11, slot12 in slot8(slot9) do
				slot1_2(slot12)
			end
		end

		return slot0_2
	end)(), (function ()
		local slot0, slot7
		slot0 = {}

		for slot4, slot5 in ipairs(pg.music_album.all) do
			slot7 = pg.music_album[slot5].cover

			if slot7 and slot7 ~= "" then
				table.insert(slot0, MusicCollectionConst.MUSIC_COVER_PATH_PREFIX .. slot7)
			end
		end

		for slot4, slot5 in ipairs(pg.music_collect_config.all) do
			table.insert(slot0, MusicCollectionConst.MUSIC_SONG_PATH_PREFIX .. pg.music_collect_config[slot5].music .. ".b")
		end

		return slot0
	end)()))
end

slot0_0.setShipGroups = function(slot0, slot1)
	slot0.shipGroups = slot1
end

slot0_0.setAwards = function(slot0, slot1)
	slot0.awards = slot1
end

slot0_0.setCollectionRate = function(slot0, slot1, slot2, slot3)
	slot0.rate = slot1
	slot0.count = slot2
	slot0.totalCount = slot3
end

slot0_0.setLinkCollectionCount = function(slot0, slot1)
	slot0.linkCount = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setProposeList = function(slot0, slot1)
	slot0.proposeList = slot1
end

slot0_0.init = function(slot0_1)
	local slot1, slot4, slot5, slot6, slot8, slot9
	slot0_1:initEvents()

	slot0_1.blurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1.top = slot0_1._tf:Find("blur_panel/adapt/top")
	slot0_1.leftPanel = slot0_1._tf:Find("blur_panel/adapt/left_length")
	slot0_1.backBtn = findTF(slot0_1.top, "back_btn")
	slot0_1.contextData.toggle = slot0_1.contextData.toggle or 2
	slot0_1.toggles = {
		slot0_1.leftPanel:Find("frame/tagRoot/card"),
		slot0_1.leftPanel:Find("frame/tagRoot/display"),
		slot0_1.leftPanel:Find("frame/tagRoot/trans"),
		slot0_1.leftPanel:Find("frame/tagRoot/manga"),
		slot0_1.leftPanel:Find("frame/tagRoot/gallery"),
		slot0_1.leftPanel:Find("frame/tagRoot/music")
	}
	slot0_1.toggleUpdates = {
		"initCardPanel",
		"initDisplayPanel",
		"initCardPanel",
		"initMangaPanel",
		"initGalleryPanel",
		"initMusicPanel"
	}
	slot0_1.cardList = slot0_1._tf:Find("main/list_card/scroll"):GetComponent("LScrollRect")

	slot0_1.cardList.onInitItem = function(slot0)
		slot0_1:onInitCard(slot0)
	end

	slot0_1.cardList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateCard(slot0, slot1)
	end

	slot0_1.cardList.onReturnItem = function(slot0, slot1)
		slot0_1:onReturnCard(slot0, slot1)
	end

	slot0_1.cardItems = {}
	slot0_1.cardContent = tf(slot0_1.cardList):Find("ships")
	slot0_1.contextData.cardToggle = slot0_1.contextData.cardToggle or 1
	slot0_1.cardToggleGroup = slot0_1._tf:Find("main/list_card/types")
	slot0_1.cardToggles = {
		slot0_1.cardToggleGroup:Find("char"),
		slot0_1.cardToggleGroup:Find("link"),
		slot0_1.cardToggleGroup:Find("blueprint"),
		slot0_1.cardToggleGroup:Find("meta")
	}
	slot0_1.cardList.decelerationRate = 0.07
	slot1 = slot0_1.cardContent:GetComponentInChildren(typeof(GridLayoutGroup))
	slot4 = slot1.spacing.x
	slot5 = tf(slot0_1.cardList).rect.width - slot1.padding.left - slot1.padding.right
	slot6 = slot1.cellSize.x + slot4

	if slot6 > 0 then
		slot1.constraintCount = math.max(6, math.floor((slot5 + slot4) / slot6))
	end

	slot0_1.bonusPanel = slot0_1._tf:Find("bonus_panel")
	slot0_1.charTpl = slot0_1:getTpl("chartpl")
	slot0_1.tip = slot0_1.toggles[2]:Find("tip")
	slot0_1.favoriteVOs = {}

	for slot11, slot12 in ipairs(pg.storeup_data_template.all) do
		table.insert(slot0_1.favoriteVOs, Favorite.New({
			id = slot11
		}))
	end

	slot0_1.memoryGroups = _.map(pg.memory_group.all, function (slot0)
		return pg.memory_group[slot0]
	end)
	slot0_1.memories = nil
	slot0_1.memoryList = slot0_1._tf:Find("main/list_memory"):GetComponent("LScrollRect")

	slot0_1.memoryList.onInitItem = function(slot0)
		slot0_1:onInitMemory(slot0)
	end

	slot0_1.memoryList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateMemory(slot0, slot1)
	end

	slot0_1.memoryList.onReturnItem = function(slot0, slot1)
		slot0_1:onReturnMemory(slot0, slot1)
	end

	slot0_1.memoryViewport = slot0_1._tf:Find("main/list_memory/viewport")
	slot0_1.memoriesGrid = slot0_1._tf:Find("main/list_memory/viewport/memories"):GetComponent(typeof(GridLayoutGroup))
	slot0_1.memoryItems = {}
	slot8 = tf(slot0_1.memoryList):Find("memory")
	slot0_1.memoryMask = slot0_1._tf:Find("blur_panel/story_mask")

	setActive(slot8, false)
	setActive(slot0_1.memoryMask, false)

	slot9 = slot0_1.top
	slot0_1.memoryTogGroup = slot9:Find("memory")

	setActive(slot0_1.memoryTogGroup, false)

	slot0_1.memoryToggles = {
		slot0_1.top:Find("memory/0"),
		slot0_1.top:Find("memory/1"),
		slot0_1.top:Find("memory/2"),
		slot0_1.top:Find("memory/3")
	}
	slot0_1.memoryFilterIndex = {
		true,
		true,
		true
	}
	slot0_1.galleryPanelContainer = slot0_1._tf:Find("main/GalleryContainer")
	slot0_1.musicPanelContainer = slot0_1._tf:Find("main/MusicContainer")
	slot0_1.mangaPanelContainer = slot0_1._tf:Find("main/MangaContainer")

	slot0_1:initIndexPanel()
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot4, slot6, slot5_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1.contextData.cardScrollValue = 0

		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)

	slot1 = slot0_1.leftPanel
	slot0_1.helpBtn = slot1:Find("help_btn")

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		if slot0_1.contextData.toggle == slot0_0.MUSIC_INDEX then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip.NewMusic_help.tip
			})
		else
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip.collection_help.tip
			})
		end
	end, SFX_PANEL)

	slot1 = slot0_1.top
	slot1 = slot1:Find("stamp")
	slot4 = getProxy(TaskProxy)

	setActive(slot1, slot4:mingshiTouchFlagEnabled())

	slot5_1 = function()
		getProxy(TaskProxy):dealMingshiTouchFlag(8)
	end

	slot6 = SFX_CONFIRM

	onButton(slot0_1, slot1, slot5_1, slot6)

	for slot5_1, slot6 in ipairs(slot0_1.toggles) do
		if PLATFORM_CODE == PLATFORM_CH and (slot5_1 == 1 or slot5_1 == 3) and LOCK_COLLECTION then
			setActive(slot6, false)
		else
			onToggle(slot0_1, slot6, function (slot0)
				local slot1
				if slot0 then
					if slot0_1.contextData.toggle ~= slot5_1 then
						if slot0_1.contextData.toggle == slot0_0.SHIPCOLLECTION_INDEX then
							setActive(slot0_1.helpBtn, false)

							if slot0_1.bulinTip then
								slot0_1.bulinTip.buffer:Hide()
							end

							if slot0_1.contextData.cardToggle == 1 then
								slot0_1.contextData.cardScrollValue = slot0_1.cardList.value
							end
						end

						slot0_1.contextData.toggle = slot5_1

						if slot0_1.toggleUpdates[slot5_1] then
							slot0_1[slot0_1.toggleUpdates[slot5_1]](slot0_1)
							slot0_1:calFavoriteRate()
						end
					end

					if slot5_1 == slot0_0.SHIPCOLLECTION_INDEX then
						setActive(slot0_1.helpBtn, true)

						slot1 = getProxy(SettingsProxy)

						if not slot1:IsShowCollectionHelp() then
							triggerButton(slot0_1.helpBtn)
							slot1:SetCollectionHelpFlag(true)
						end

						if slot0_1.bulinTip then
							slot0_1.bulinTip.buffer:Show()
						else
							slot0_1.bulinTip = AprilFoolBulinSubView.ShowAprilFoolBulin(slot0_1, slot0_1._tf:Find("main"))
						end
					end

					if slot5_1 ~= slot0_0.MUSIC_INDEX then
						if slot0_1.musicView and slot0_1.musicView:CheckState(BaseSubView.STATES.INITED) then
							slot0_1.musicView:tryPauseMusic()
							slot0_1.musicView:closeAlbumListPanel()
						end

						pg.BgmMgr.GetInstance():ContinuePlay()
					elseif slot5_1 == slot0_0.MUSIC_INDEX then
						pg.BgmMgr.GetInstance():StopPlay()

						if slot0_1.musicView and slot0_1.musicView:CheckState(BaseSubView.STATES.INITED) then
							slot0_1.musicView:tryPlayMusic()
						end
					end
				end
			end, SFX_UI_TAG)
		end
	end

	for slot5_1, slot6 in ipairs(slot0_1.memoryToggles) do
		local slot7_1
		slot7_1 = onToggle

		slot7_1(slot0_1, slot6, function (slot0)
			if slot0 then
				if slot5_1 == 1 then
					slot0_1.memoryFilterIndex = {
						true,
						true,
						true
					}
				else
					for slot4 in ipairs(slot0_1.memoryFilterIndex) do
						slot0_1.memoryFilterIndex[slot4] = slot5_1 - 1 == slot4
					end
				end

				slot0_1:memoryFilter()
			end
		end, SFX_UI_TAG)
	end

	slot0_1.contextData.toggle = -1

	triggerToggle(slot0_1.toggles[slot0_1.contextData.toggle], true)

	slot3 = slot0_1.contextData.memoryGroup

	if slot3 and pg.memory_group[slot3] then
		slot0_1:showSubMemories(pg.memory_group[slot3])
	else
		triggerToggle(slot0_1.memoryToggles[1], true)
	end

	for slot7_1, slot8 in ipairs(slot0_1.cardToggles) do
		triggerToggle(slot8, slot0_1.contextData.cardToggle == slot7_1)
		onToggle(slot0_1, slot8, function (slot0)
			if slot0 and slot0_1.contextData.cardToggle ~= slot7_1 then
				if slot0_1.contextData.cardToggle == 1 then
					slot0_1.contextData.cardScrollValue = slot0_1.cardList.value
				end

				slot0_1.contextData.cardToggle = slot7_1

				slot0_1:initCardPanel()
				slot0_1:calFavoriteRate()
			end
		end)
	end

	slot0_1:calFavoriteRate()
	slot0_1:OverlayPanel(slot0_1.blurPanel)
	onButton(slot0_1, slot0_1.bonusPanel, function ()
		slot0_1:closeBonus()
	end, SFX_PANEL)
end

slot0_0.updateCollectNotices = function(slot0, slot1)
	setActive(slot0.tip, slot1)
	setActive(slot0.toggles[slot0_0.GALLERY_INDEX]:Find("tip"), getProxy(AppreciateProxy):isGalleryHaveNewRes())
	setActive(slot0.toggles[slot0_0.MUSIC_INDEX]:Find("tip"), getProxy(AppreciateProxy):isMusicHaveNewRes())
	setActive(slot0.toggles[slot0_0.MANGA_INDEX]:Find("tip"), getProxy(AppreciateProxy):isMangaHaveNewRes())
end

slot0_0.calFavoriteRate = function(slot0)
	local slot1
	slot1 = slot0.contextData.toggle == 1 and slot0.contextData.cardToggle == 2

	setActive(slot0.top:Find("total/char"), not slot1)
	setActive(slot0.top:Find("total/link"), slot1)
	setText(slot0.top:Find("total/char/rate/Text"), slot0.rate * 100 .. "%")
	setText(slot0.top:Find("total/char/count/Text"), slot0.count .. "/" .. slot0.totalCount)
	setText(slot0.top:Find("total/link/count/Text"), slot0.linkCount)
end

slot0_0.initCardPanel = function(slot0_1)
	GetSpriteFromAtlasAsync("ui/share/index_atlas", slot0_1:isDefaultStatus() and "shaixuan_off" or "shaixuan_on", function (slot0)
		setImageSprite(slot0_1.indexBtn, slot0, true)
	end)

	if slot0_1.contextData.toggle == 1 then
		setActive(slot0_1.cardToggleGroup, true)
		slot0_1:cardFilter()
	elseif slot0_1.contextData.toggle == 3 then
		setActive(slot0_1.cardToggleGroup, false)
		slot0_1:transFilter()
	end

	table.sort(slot0_1.codeShips, function (slot0, slot1)
		return slot0.index_id < slot1.index_id
	end)
	slot0_1.cardList:SetTotalCount(#slot0_1.codeShips, slot0_1.contextData.cardScrollValue or 0)
end

slot0_0.initIndexPanel = function(slot0_1)
	local slot1
	slot1 = slot0_1.top
	slot0_1.indexBtn = slot1:Find("index_button")

	onButton(slot0_1, slot0_1.indexBtn, function ()
		local slot0
		slot0 = Clone(slot0_0.ShipIndexData)

		if slot0_1.contextData.toggle == 1 and slot0_1.contextData.cardToggle == 2 then
			slot0.customPanels.campIndex = nil
			slot0.groupList[2] = nil
		end

		slot0.indexDatas = Clone(slot0_0.ShipIndex)

		slot0.callback = function(slot0)
			slot0_0.ShipIndex.typeIndex = slot0.typeIndex

			if slot0.campIndex then
				slot0_0.ShipIndex.campIndex = slot0.campIndex
			end

			slot0_0.ShipIndex.rarityIndex = slot0.rarityIndex
			slot0_0.ShipIndex.collExtraIndex = slot0.collExtraIndex

			slot0_1:initCardPanel()
		end

		slot0_1:emit(slot0_0.ON_INDEX, slot0)
	end, SFX_PANEL)
end

slot0_0.onInitCard = function(slot0_1, slot1)
	local slot2_1
	if slot0_1.exited then
		return
	end

	slot2_1 = CollectionShipCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if not slot0_1.isClicked then
			slot0_1.isClicked = true

			LeanTween.delayedCall(0.2, System.Action(function ()
				slot0_1.isClicked = false

				if not slot2_1:getIsInited() then
					return
				end

				if slot2_1.state == ShipGroup.STATE_UNLOCK then
					slot0_1.contextData.cardScrollValue = slot0_1.cardList.value

					slot0_1:emit(slot0_0.SHOW_DETAIL, slot2_1.showTrans, slot2_1.shipGroup.id)
				elseif slot2_1.state == ShipGroup.STATE_NOTGET then
					if slot2_1.showTrans == true and slot2_1.shipGroup.trans == true then
						return
					end

					if slot2_1.config then
						slot0_1:showObtain(slot2_1.config.description, slot2_1.shipGroup:getShipConfigId())
					end
				end
			end))
		end
	end, SOUND_BACK)

	slot0_1.cardItems[slot1] = slot2_1
end

slot0_0.showObtain = function(slot0, slot1, slot2)
	local slot3
	slot3 = {
		type = MSGBOX_TYPE_OBTAIN,
		shipId = slot2,
		list = slot1,
		mediatorName = CollectionMediator.__cname
	}

	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		slot3.unknown_small = true
	end

	slot0.contextData.cardScrollValue = slot0.cardList.value

	pg.MsgboxMgr.GetInstance():ShowMsgBox(slot3)
end

slot0_0.skipIn = function(slot0, slot1, slot2)
	slot0.contextData.displayGroupId = slot2

	triggerToggle(slot0.toggles[slot1], true)
end

slot0_0.onUpdateCard = function(slot0, slot1, slot2)
	local slot3, slot5
	if slot0.exited then
		return
	end

	slot3 = slot0.cardItems[slot2]

	if not slot3 then
		slot0:onInitCard(slot2)

		slot3 = slot0.cardItems[slot2]
	end

	slot5 = slot0.codeShips[slot1 + 1]

	if not slot5 then
		return
	end

	slot6 = false

	if slot5.group then
		slot6 = slot0.proposeList[slot5.group.id]
	end

	slot3:update(slot5.code, slot5.group, slot5.showTrans, slot6, slot5.id)
end

slot0_0.onReturnCard = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.cardItems[slot2]

	if slot3 then
		slot3:clear()
	end
end

slot0_0.cardFilter = function(slot0_1)
	local slot1, slot7, slot8
	slot0_1.codeShips = {}
	slot1 = _.filter(pg.ship_data_group.all, function (slot0)
		return pg.ship_data_group[slot0].handbook_type == slot0_1.contextData.cardToggle - 1
	end)

	table.sort(slot1)

	for slot5, slot6 in ipairs(slot1) do
		slot7 = pg.ship_data_group[slot6]
		slot8 = slot0_1.shipGroups[slot7.group_type]
		slot8 = slot8 or ShipGroup.New({
			id = slot7.group_type
		})

		if ShipIndexConst.filterByType(slot8, slot0_0.ShipIndex.typeIndex) and (slot0_1.contextData.cardToggle == 2 or ShipIndexConst.filterByCamp(slot8, slot0_0.ShipIndex.campIndex)) and slot0_1.contextData.cardToggle == 4 == Nation.IsMeta(ShipGroup.getDefaultShipConfig(slot7.group_type).nationality) and ShipIndexConst.filterByRarity(slot8, slot0_0.ShipIndex.rarityIndex) and ShipIndexConst.filterByCollExtra(slot8, slot0_0.ShipIndex.collExtraIndex) then
			slot0_1.codeShips[#slot0_1.codeShips + 1] = {
				showTrans = false,
				id = slot6,
				code = slot6 - (slot0_1.contextData.cardToggle - 1) * 10000,
				group = slot0_1.shipGroups[slot7.group_type],
				index_id = slot7.index_id
			}
		end
	end
end

slot0_0.transFilter = function(slot0)
	local slot1, slot7, slot8
	slot0.codeShips = {}
	slot1 = _.filter(pg.ship_data_group.all, function (slot0)
		return pg.ship_data_group[slot0].handbook_type == 0
	end)

	table.sort(slot1)

	for slot5, slot6 in ipairs(slot1) do
		slot7 = pg.ship_data_group[slot6]

		if pg.ship_data_trans[slot7.group_type] then
			slot8 = slot0.shipGroups[slot7.group_type]
			slot8 = slot8 or ShipGroup.New({
				remoulded = true,
				id = slot7.group_type
			})

			if ShipIndexConst.filterByType(slot8, slot0_0.ShipIndex.typeIndex) and ShipIndexConst.filterByCamp(slot8, slot0_0.ShipIndex.campIndex) and ShipIndexConst.filterByRarity(slot8, slot0_0.ShipIndex.rarityIndex) and ShipIndexConst.filterByCollExtra(slot8, slot0_0.ShipIndex.collExtraIndex) then
				slot0.codeShips[#slot0.codeShips + 1] = {
					showTrans = true,
					id = slot6,
					code = 3000 + slot6,
					group = slot8.trans and slot8 or nil,
					index_id = slot7.index_id
				}
			end
		end
	end
end

slot0_0.sortDisplay = function(slot0_1)
	local slot1, slot2
	table.sort(slot0_1.favoriteVOs, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:getState(slot0_1.shipGroups, slot0_1.awards)
		slot3 = slot1:getState(slot0_1.shipGroups, slot0_1.awards)

		if slot2 == slot3 then
			return slot0.id < slot1.id
		else
			return slot2 < slot3
		end
	end)

	slot1 = 0
	slot2 = slot0_1.contextData.displayGroupId

	for slot6, slot7 in ipairs(slot0_1.favoriteVOs) do
		if slot7:containShipGroup(slot2) then
			slot1 = slot6

			break
		end
	end

	slot0_1.displayRect:SetTotalCount(#slot0_1.favoriteVOs, slot0_1.displayRect:HeadIndexToValue(slot1 - 1))
end

slot0_0.initDisplayPanel = function(slot0_1)
	local slot1
	if not slot0_1.isInitDisplay then
		slot0_1.isInitDisplay = true
		slot1 = slot0_1._tf
		slot1 = slot1:Find("main/list_display")
		slot0_1.displayRect = slot1:GetComponent("LScrollRect")
		slot0_1.displayRect.decelerationRate = 0.07

		slot0_1.displayRect.onInitItem = function(slot0)
			slot0_1:initFavoriteCard(slot0)
		end

		slot0_1.displayRect.onUpdateItem = function(slot0, slot1)
			slot0_1:updateFavoriteCard(slot0, slot1)
		end

		slot0_1.favoriteCards = {}
	end

	slot0_1:sortDisplay()
end

slot0_0.initFavoriteCard = function(slot0_1, slot1)
	local slot2_1
	if slot0_1.exited then
		return
	end

	slot2_1 = FavoriteCard.New(slot1, slot0_1.charTpl)

	onButton(slot0_1, slot2_1.awardTF, function ()
		if slot2_1.state == Favorite.STATE_AWARD then
			slot0_1:emit(slot0_0.GET_AWARD, slot2_1.favoriteVO.id, slot2_1.favoriteVO:getNextAwardIndex(slot2_1.awards))
		elseif slot2_1.state == Favorite.STATE_LOCK then
			pg.TipsMgr.GetInstance():ShowTips(i18n("collection_lock"))
		elseif slot2_1.state == Favorite.STATE_FETCHED then
			pg.TipsMgr.GetInstance():ShowTips(i18n("collection_fetched"))
		elseif slot2_1.state == Favorite.STATE_STATE_WAIT then
			pg.TipsMgr.GetInstance():ShowTips(i18n("collection_nostar"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.box, function ()
		slot0_1:openBonus(slot2_1.favoriteVO)
	end, SFX_PANEL)

	slot0_1.favoriteCards[slot1] = slot2_1
end

slot0_0.updateFavoriteCard = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.favoriteCards[slot2]

	if not slot3 then
		slot0:initFavoriteCard(slot2)

		slot3 = slot0.favoriteCards[slot2]
	end

	slot3:update(slot0.favoriteVOs[slot1 + 1], slot0.shipGroups, slot0.awards)
end

slot0_0.openBonus = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot10, slot11
	if not slot0_1.isInitBound then
		slot0_1.isInitBound = true
		slot0_1.boundName = findTF(slot0_1.bonusPanel, "frame/name/Text"):GetComponent(typeof(Text))
		slot0_1.progressSlider = findTF(slot0_1.bonusPanel, "frame/process"):GetComponent(typeof(Slider))
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.bonusPanel)
	setActive(slot0_1.bonusPanel, true)

	slot0_1.boundName.text = slot1:getConfig("name")
	slot2 = slot1:getConfig("award_display")
	slot3 = slot1:getConfig("level")

	for slot7, slot8 in ipairs(slot3) do
		slot9 = slot2[slot7]
		slot10 = findTF(slot0_1.bonusPanel, "frame/awards/award" .. slot7)

		setText(findTF(slot10, "process"), slot8)

		slot11 = slot1:getAwardState(slot0_1.shipGroups, slot0_1.awards, slot7)

		setActive(findTF(slot10, "item_tpl/unfinish"), slot11 == Favorite.STATE_WAIT)
		setActive(findTF(slot10, "item_tpl/get"), slot11 == Favorite.STATE_AWARD)
		setActive(findTF(slot10, "item_tpl/got"), slot11 == Favorite.STATE_FETCHED)
		setActive(findTF(slot10, "item_tpl/lock"), slot11 == Favorite.STATE_LOCK)
		setActive(findTF(slot10, "item_tpl/icon_bg"), slot11 ~= Favorite.STATE_LOCK)
		setActive(findTF(slot10, "item_tpl/bg"), slot11 ~= Favorite.STATE_LOCK)

		if slot9 then
			local slot12_1
			slot12_1 = {
				count = 0,
				type = slot9[1],
				id = slot9[2]
			}

			updateDrop(findTF(slot10, "item_tpl"), slot12_1)

			slot12_1.count = slot9[3]

			onButton(slot0_1, slot10, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot12_1)
			end, SFX_PANEL)
		else
			GetOrAddComponent(slot10, typeof(Button)).onClick:RemoveAllListeners()
		end
	end

	slot0_1.progressSlider.value = slot1:getStarCount(slot0_1.shipGroups) / slot3[#slot3]
end

slot0_0.closeBonus = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.bonusPanel, slot0._tf)
	setActive(slot0.bonusPanel, false)
end

slot0_0.showSubMemories = function(slot0, slot1)
	slot0.contextData.memoryGroup = slot1.id
	slot0.memories = _.map(slot1.memories, function (slot0)
		return pg.memory_template[slot0]
	end)

	for slot5 in ipairs(slot0.memories) do
		slot0.memories[slot5].index = slot5
	end

	slot0.memoryList:SetTotalCount(#slot0.memories, 0)
	setActive(slot0.top:Find("memory"), false)
end

slot1_0 = 3

slot0_0.return2MemoryGroup = function(slot0)
	local slot1, slot2, slot3, slot5
	slot1 = slot0.contextData.memoryGroup
	slot0.contextData.memoryGroup = nil
	slot0.memories = nil
	slot2 = 0

	if slot1 then
		slot3 = 0

		for slot7, slot8 in ipairs(slot0.memoryGroups) do
			if slot8.id == slot1 then
				slot3 = slot7

				break
			end
		end

		if slot3 >= 0 then
			slot5 = slot0.memoriesGrid.cellSize.y + slot0.memoriesGrid.spacing.y
			slot2 = Mathf.Clamp01((slot5 * math.floor((slot3 - 1) / slot1_0) + slot0.memoryList.paddingFront) / (slot5 * math.ceil(#slot0.memoryGroups / slot1_0) - slot0.memoryViewport.rect.height))
		end
	end

	slot0.memoryList:SetTotalCount(#slot0.memoryGroups, slot2)
	setActive(slot0.top:Find("memory"), true)
end

slot0_0.initMemoryPanel = function(slot0_1)
	local slot4, slot7, slot8, slot2_1
	slot2_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.QIXI_ACTIVITY_ID)

	if slot2_1 and not slot2_1:isEnd() then
		slot4 = _.flatten(slot2_1:getConfig("config_data"))
		slot7 = getProxy(TaskProxy):getTaskById(slot4[#slot4])

		if slot7 and not slot7:isFinish() then
			slot8 = pg.NewStoryMgr.GetInstance()

			slot8:Play("HOSHO8", function ()
				slot0_1:emit(CollectionScene.ACTIVITY_OP, {
					cmd = 2,
					activity_id = slot2_1.id
				})
			end, true)
		end
	end

	slot0_1:memoryFilter()
end

slot0_0.onInitMemory = function(slot0_1, slot1)
	local slot2_1
	if slot0_1.exited then
		return
	end

	slot2_1 = MemoryCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if slot2_1.info then
			if slot2_1.isGroup then
				slot0_1:showSubMemories(slot2_1.info)
			elseif slot2_1.info.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot2_1.info.unlock_pre, true) then
				slot0_1:playMemory(slot2_1.info)
			end
		end
	end, SOUND_BACK)

	slot0_1.memoryItems[slot1] = slot2_1
end

slot0_0.onUpdateMemory = function(slot0, slot1, slot2)
	local slot3_1
	if slot0.exited then
		return
	end

	slot3_1 = slot0.memoryItems[slot2]

	if not slot3_1 then
		slot0:onInitMemory(slot2)

		slot3_1 = slot0.memoryItems[slot2]
	end

	if slot0.memories then
		slot3_1:update(false, slot0.memories[slot1 + 1])
	else
		slot3_1:update(true, slot0.memoryGroups[slot1 + 1])
	end

	_.any({
		slot3_1.lock,
		slot3_1.normal,
		slot3_1.group
	}, function (slot0)
		local slot1
		slot1 = isActive(slot0)

		if slot1 then
			slot3_1.go:GetComponent(typeof(Button)).targetGraphic = slot0:GetComponent(typeof(Image))
		end

		return slot1
	end)
end

slot0_0.onReturnMemory = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.memoryItems[slot2]

	if slot3 then
		slot3:clear()
	end
end

slot0_0.playMemory = function(slot0_1, slot1)
	local slot2, slot3
	if slot1.type == 1 then
		slot2 = findTF(slot0_1.memoryMask, "pic")

		if string.len(slot1.mask) > 0 then
			setActive(slot2, true)

			slot2:GetComponent(typeof(Image)).sprite = LoadSprite(slot1.mask)
		else
			setActive(slot2, false)
		end

		setActive(slot0_1.memoryMask, true)

		slot3 = pg.NewStoryMgr.GetInstance()

		slot3:Play(slot1.story, function ()
			setActive(slot0_1.memoryMask, false)
		end, true)
	elseif slot1.type == 2 then
		slot2 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot1.story)

		slot0_1:emit(slot0_0.BEGIN_STAGE, {
			memory = true,
			system = SYSTEM_PERFORM,
			stageId = slot2
		})
	end
end

slot0_0.memoryFilter = function(slot0)
	local slot6
	slot0.memoryGroups = {}

	for slot4, slot5 in ipairs(pg.memory_group.all) do
		slot6 = pg.memory_group[slot5]

		if slot0.memoryFilterIndex[slot6.type] then
			table.insert(slot0.memoryGroups, slot6)
		end
	end

	table.sort(slot0.memoryGroups, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0.memoryList:SetTotalCount(#slot0.memoryGroups, 0)
end

slot0_0.willExit = function(slot0)
	if slot0.bulinTip then
		slot0.bulinTip:Destroy()

		slot0.bulinTip = nil
	end

	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end

	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)

	if slot0.bonusPanel.gameObject.activeSelf then
		slot0:closeBonus()
	end

	Destroy(slot0.bonusPanel)

	slot0.bonusPanel = nil

	for slot4, slot5 in pairs(slot0.cardItems) do
		slot5:clear()
	end

	if slot0.resPanel then
		slot0.resPanel:exit()

		slot0.resPanel = nil
	end

	if slot0.galleryView then
		slot0.galleryView:Destroy()

		slot0.galleryView = nil
	end

	if slot0.musicView then
		slot0.musicView:Destroy()

		slot0.musicView = nil
	end

	if slot0.mangaView then
		slot0.mangaView:Destroy()

		slot0.mangaView = nil
	end
end

slot0_0.initGalleryPanel = function(slot0)
	if not slot0.galleryView then
		slot0.galleryView = GalleryView.New(slot0.galleryPanelContainer, slot0.event, slot0.contextData)

		slot0.galleryView:RegisterView(slot0)
		slot0.galleryView:Reset()
		slot0.galleryView:Load()
	end
end

slot0_0.initMusicPanel = function(slot0)
	if not slot0.musicView then
		slot0.musicView = MusicCollectionView.New(slot0.musicPanelContainer, slot0.event, slot0.contextData)

		slot0.musicView:Reset()
		slot0.musicView:Load()
		pg.CriMgr.GetInstance():StopBGM()
	end
end

slot0_0.initMangaPanel = function(slot0)
	if not slot0.mangaView then
		slot0.mangaView = MangaView.New(slot0.mangaPanelContainer, slot0.event, slot0.contextData)

		slot0.mangaView:Reset()
		slot0.mangaView:Load()
	end
end

slot0_0.initEvents = function(slot0_1)
	slot0_1:bind(slot0_0.UPDATE_RED_POINT, function ()
		slot0_1:updateCollectNotices()
	end)
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if slot0.bonusPanel.gameObject.activeSelf then
		slot0:closeBonus()

		return
	end

	if slot0.galleryView then
		if slot0.galleryView:onBackPressed() == true then
			slot0.galleryView:Destroy()

			slot0.galleryView = nil
		else
			return
		end
	end

	if slot0.musicView then
		if slot0.musicView:onBackPressed() == true then
			slot0.musicView:Destroy()

			slot0.musicView = nil
		else
			return
		end
	end

	if slot0.mangaView then
		if slot0.mangaView:onBackPressed() == true then
			slot0.mangaView:Destroy()

			slot0.mangaView = nil
		else
			return
		end
	end

	triggerButton(slot0.backBtn)
end

return slot0_0
