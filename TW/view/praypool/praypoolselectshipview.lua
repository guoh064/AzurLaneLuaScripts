local slot0_0
slot0_0 = class("PrayPoolSelectShipView", import("..base.BaseSubView"))
slot0_0.WIDTH_MIN = 328
slot0_0.WIDTH_MAX = 438
slot0_0.FONT_SIZE_MIN = 55
slot0_0.FONT_SIZE_MID = 44
slot0_0.FONT_SIZE_MAX = 34

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot8, slot9
	slot1 = {
		"weaponframes"
	}

	for slot5, slot6 in ipairs(pg.activity_ship_create.all) do
		slot8 = ipairs
		slot9 = pg.activity_ship_create[slot6].pickup_list or {}

		for slot11, slot12 in slot8(slot9) do
			table.insertto(slot1, ResPathSupport.GetPaintingSquareIconListByPaintingName(Ship.getPaintingName(slot12)))
		end
	end

	slot3 = ipairs
	slot4 = getProxy(PrayProxy):getSelectedShipIDList() or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = Ship.getPaintingName(slot7)

		table.insertto(slot1, ResPathSupport.GetPaintingListByPaintingName(slot8))
		table.insertto(slot1, ResPathSupport.GetPaintingHeroHrzIconListByPaintingName(slot8))
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "PrayPoolSelectShipView"
end

slot0_0.ShipIndex = {
	typeIndex = ShipIndexConst.TypeAll,
	campIndex = ShipIndexConst.CampAll,
	rarityIndex = ShipIndexConst.RarityAll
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
		}
	}
}

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:updateUI()
	slot0:Show()
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.OnBackPress = function(slot0)
end

slot0_0.initData = function(slot0)
	slot0.prayProxy = getProxy(PrayProxy)
	slot0.poolType = slot0.prayProxy:getSelectedPoolType()
	slot0.selectedCount = slot0.prayProxy:getSelectedShipCount()
	slot0.pickUpNum = pg.activity_ship_create[slot0.poolType].pickup_num
	slot0.fliteList = Clone(pg.activity_ship_create[slot0.poolType].pickup_list)

	slot0:orderIDListByRarity(slot0.fliteList)

	slot0.orderFullList = Clone(slot0.fliteList)
end

slot0_0.initUI = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14
	slot0_1.minRaritySpriteMap = {}
	slot0_1.maxRaritySpriteMap = {}
	slot0_1.ratioSpriteMap = {}
	slot1 = slot0_1._tf:Find("MiniRarity")
	slot2 = slot0_1._tf:Find("MaxRarity")
	slot3 = slot0_1._tf:Find("Ratio")

	for slot7 = 2, 6 do
		slot9 = getImageSprite(slot2:Find(tostring(slot7)))
		slot10 = getImageSprite(slot3:Find(tostring(slot7)))
		slot0_1.minRaritySpriteMap[slot7] = getImageSprite(slot1:Find(tostring(slot7)))
		slot0_1.maxRaritySpriteMap[slot7] = slot9
		slot0_1.ratioSpriteMap[slot7] = slot10
	end

	slot0_1.poolSpriteMap = {}
	slot4 = slot0_1._tf:Find("Pool")

	for slot8 = 1, 3 do
		slot0_1.poolSpriteMap[slot8] = getImageSprite(slot4:Find(tostring(slot8)))
	end

	slot0_1.poolNameImg = slot0_1._tf:Find("PoolNameImg")
	slot0_1.shipCardTpl = slot0_1._tf:Find("ShipCardTpl")
	slot5 = slot0_1._tf:Find("SelectedShipMax")
	slot6 = slot5:Find("Light")
	slot7 = slot5:Find("Ship1")
	slot8 = slot5:Find("Ship2")
	slot9 = slot0_1._tf:Find("SelectedShipMini")
	slot10 = slot9:Find("Light")
	slot11 = slot9:Find("Ship1")
	slot12 = slot9:Find("Ship2")
	slot0_1.selectedShipTFMap = {
		Max = {
			slot7,
			slot8,
			lightTF = slot6
		},
		Min = {
			slot11,
			slot12,
			lightTF = slot10
		}
	}
	slot13 = slot0_1:isMinPrefs()

	setActive(slot5, not slot13)
	setActive(slot9, slot13)

	slot0_1.shipListArea = slot0_1._tf:Find("ShipListArea")
	slot0_1.shipListContainer = slot0_1.shipListArea:Find("Viewport/Content")
	slot0_1.shipListSC = GetComponent(slot0_1.shipListArea, "LScrollRect")

	setLocalPosition(slot0_1.shipListArea, {
		x = 0,
		y = slot13 and -40 or -120
	})

	slot0_1.bg2 = slot0_1._tf:Find("BG2")

	setLocalPosition(slot0_1.bg2, {
		x = 0,
		y = slot13 and -62.5 or -174
	})

	slot0_1.indexBtn = slot0_1._tf:Find("IndexBtn")
	slot0_1.preBtn = slot0_1._tf:Find("PreBtn")
	slot0_1.nextBtn = slot0_1._tf:Find("NextBtn")
	slot0_1.nextBtnCom = GetComponent(slot0_1.nextBtn, "Button")

	slot0_1.indexBtn:GetComponent(typeof(Image)):SetNativeSize()

	for slot17, slot18 in ipairs(slot0_1.selectedShipTFMap.Max) do
		slot18:Find("Tip/Tip"):GetComponent(typeof(Image)):SetNativeSize()
	end

	for slot17, slot18 in ipairs(slot0_1.selectedShipTFMap.Min) do
		slot18:Find("Tip/Tip"):GetComponent(typeof(Image)):SetNativeSize()
	end

	slot0_1.nextBtnCom.interactable = false
	slot14 = slot0_1._tf

	setText(slot14:Find("InstructionText"), i18n("pray_build_select_ship_instruction"))
	onButton(slot0_1, slot0_1.preBtn, function ()
		slot0_1.prayProxy:updatePageState(PrayProxy.STATE_SELECT_POOL)
		slot0_1:emit(PrayPoolConst.SWITCH_TO_SELECT_POOL_PAGE, PrayProxy.STATE_SELECT_POOL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("warning_pray_build_pool"),
			onYes = function ()
				local slot0, slot2
				slot0 = function()
					slot0_1:emit(PrayPoolConst.CLICK_BUILD_BTN, {
						pooltype = slot0_1.prayProxy:getSelectedPoolType(),
						shipIDList = slot0_1.prayProxy:getSelectedShipIDList()
					})
				end

				if not slot0_1:isMinPrefs() then
					slot0()
				else
					slot2 = {}

					for slot7, slot8 in ipairs(slot0_1.prayProxy:getSelectedShipIDList()) do
						PaintingGroupConst.AddPaintingNameByShipConfigID(slot2, slot8)
					end

					PaintingGroupConst.PaintingDownload({
						isShowBox = true,
						paintingNameList = slot2,
						finishFunc = slot0
					})
				end
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		local slot0
		slot0 = Clone(slot0_0.ShipIndexData)
		slot0.indexDatas = Clone(slot0_0.ShipIndex)

		slot0.callback = function(slot0)
			slot0_0.ShipIndex.typeIndex = slot0.typeIndex
			slot0_0.ShipIndex.rarityIndex = slot0.rarityIndex

			if slot0.campIndex then
				slot0_0.ShipIndex.campIndex = slot0.campIndex
			end

			slot0_1:fliteShipIDList()
			slot0_1:updateShipList(slot0_1.fliteList)
		end

		slot0_1:emit(PrayPoolConst.CLICK_INDEX_BTN, slot0)
	end)
end

slot0_0.updateUI = function(slot0)
	setImageSprite(slot0.poolNameImg, slot0.poolSpriteMap[slot0.poolType], true)
	slot0:updateSelectedShipList()
	slot0:updateShipList(slot0.fliteList)
end

slot0_0.updateSelectedShipList = function(slot0_1)
	local slot2, slot3, slot4, slot8
	slot2 = {}
	slot3 = ipairs
	slot4 = slot0_1.prayProxy:getSelectedShipIDList() or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = Ship.getPaintingName(slot7)

		table.insertto(slot2, ResPathSupport.GetPaintingListByPaintingName(slot8))
		table.insertto(slot2, ResPathSupport.GetPaintingHeroHrzIconListByPaintingName(slot8))
	end

	SplitPackConst.DownloadByLuaArr(slot2, function ()
		if slot0_1:isMinPrefs() then
			slot0_1:updateMin()
		else
			slot0_1:updateMax()
		end
	end)
end

slot0_0.updateMax = function(slot0_1)
	local slot1, slot2, slot3, slot8, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19
	slot1 = slot0_1.prayProxy:getSelectedShipIDList()
	slot2 = slot0_1.selectedShipTFMap.Max

	for slot6 = 1, 2 do
		local slot7_1, slot9_1
		slot7_1 = slot1[slot6]
		slot8 = slot2[slot6]
		slot9_1 = slot8:Find("Paint")
		slot10 = slot8:Find("Tip")
		slot11 = slot8:Find("Info")
		slot12 = slot8:Find("Btn")
		slot13 = slot11:Find("Name/Text")
		slot14 = slot8:Find("RarityBG")
		slot15 = slot11:Find("Ratio/NumImg")

		if slot7_1 then
			setActive(slot9_1, true)
			slot0_1._loader:GetPaintingPrefab({
				slot9_1,
				Ship.getPaintingName(slot7_1),
				"biandui"
			}, true, nil)

			if slot6 == 2 then
				setLocalRotation(slot9_1, {
					z = 180
				})
			end

			setActive(slot10, false)
			setActive(slot11, true)

			slot16 = pg.ship_data_statistics[slot7_1].name

			setText(slot13, slot16)

			slot17 = slot13.localPosition
			slot18 = #slot16

			if slot18 <= 6 then
				slot11.sizeDelta = Vector2(slot0_0.WIDTH_MIN, slot11.sizeDelta.y)
				GetComponent(slot13, "Text").fontSize = slot0_0.FONT_SIZE_MIN

				setAnchoredPosition(slot13, {
					y = 14
				})
			elseif slot18 <= 21 then
				slot11.sizeDelta = Vector2(slot0_0.WIDTH_MAX, slot11.sizeDelta.y)
				GetComponent(slot13, "Text").fontSize = slot0_0.FONT_SIZE_MID

				setAnchoredPosition(slot13, {
					y = 19
				})
			else
				slot11.sizeDelta = Vector2(slot0_0.WIDTH_MAX, slot11.sizeDelta.y)
				GetComponent(slot13, "Text").fontSize = slot0_0.FONT_SIZE_MAX

				setAnchoredPosition(slot13, {
					y = 25
				})
			end

			slot19 = pg.ship_data_statistics[slot7_1].rarity

			setImageSprite(slot15, slot0_1.ratioSpriteMap[slot19], true)
			setActive(slot14, true)
			setImageSprite(slot14, slot0_1.maxRaritySpriteMap[slot19])
		else
			setActive(slot9_1, false)
			setActive(slot10, true)
			setActive(slot11, false)
			setActive(slot14, false)
		end

		onButton(slot0_1, slot12, function ()
			if isActive(slot9_1) then
				slot0_1.prayProxy:removeSelectedShipIDList(slot7_1)

				slot0_1.selectedCount = slot0_1.selectedCount - 1

				slot0_1:updateSelectedShipList()
				slot0_1:updateShipList(slot0_1.fliteList)
			end
		end, SFX_PANEL)
	end

	slot3 = slot2.lightTF

	if #slot1 == slot0_1.pickUpNum then
		slot0_1.nextBtnCom.interactable = true

		setActive(slot3, true)
	elseif #slot1 < slot0_1.pickUpNum then
		slot0_1.nextBtnCom.interactable = false

		setActive(slot3, false)
	end
end

slot0_0.updateMin = function(slot0_1)
	local slot1, slot2, slot3, slot8, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19
	slot1 = slot0_1.prayProxy:getSelectedShipIDList()
	slot2 = slot0_1.selectedShipTFMap.Min

	for slot6 = 1, 2 do
		local slot7_1, slot9_1
		slot7_1 = slot1[slot6]
		slot8 = slot2[slot6]
		slot9_1 = slot8:Find("Mask/Paint")
		slot10 = slot8:Find("Tip")
		slot11 = slot8:Find("Info")
		slot12 = slot8:Find("Btn")
		slot13 = slot11:Find("Name/Text")
		slot14 = slot8:Find("Mask/RarityBG")
		slot15 = slot11:Find("Ratio/NumImg")

		if slot7_1 then
			setActive(slot9_1, true)
			setImageSprite(slot9_1, LoadSprite("herohrzicon/" .. Ship.getPaintingName(slot7_1)))
			setActive(slot10, false)
			setActive(slot11, true)

			slot16 = pg.ship_data_statistics[slot7_1].name

			setText(slot13, slot16)

			slot17 = slot13.localPosition
			slot18 = #slot16

			if slot18 <= 6 then
				slot11.sizeDelta = Vector2(slot0_0.WIDTH_MIN, slot11.sizeDelta.y)
				GetComponent(slot13, "Text").fontSize = slot0_0.FONT_SIZE_MIN

				setAnchoredPosition(slot13, {
					y = 0
				})
			elseif slot18 <= 21 then
				slot11.sizeDelta = Vector2(slot0_0.WIDTH_MAX, slot11.sizeDelta.y)
				GetComponent(slot13, "Text").fontSize = slot0_0.FONT_SIZE_MID

				setAnchoredPosition(slot13, {
					y = 5
				})
			else
				slot11.sizeDelta = Vector2(slot0_0.WIDTH_MAX, slot11.sizeDelta.y)
				GetComponent(slot13, "Text").fontSize = slot0_0.FONT_SIZE_MAX

				setAnchoredPosition(slot13, {
					y = 11
				})
			end

			Canvas.ForceUpdateCanvases()

			slot19 = pg.ship_data_statistics[slot7_1].rarity

			setImageSprite(slot15, slot0_1.ratioSpriteMap[slot19], true)
			setActive(slot14, true)
			setImageSprite(slot14, slot0_1.minRaritySpriteMap[slot19])
		else
			setActive(slot9_1, false)
			setActive(slot10, true)
			setActive(slot11, false)
			setActive(slot14, false)
		end

		onButton(slot0_1, slot12, function ()
			if isActive(slot9_1) then
				slot0_1.prayProxy:removeSelectedShipIDList(slot7_1)

				slot0_1.selectedCount = slot0_1.selectedCount - 1

				slot0_1:updateSelectedShipList()
				slot0_1:updateShipList(slot0_1.fliteList)
			end
		end, SFX_PANEL)
	end

	slot3 = slot2.lightTF

	if #slot1 == slot0_1.pickUpNum then
		slot0_1.nextBtnCom.interactable = true

		setActive(slot3, true)
	elseif #slot1 < slot0_1.pickUpNum then
		slot0_1.nextBtnCom.interactable = false

		setActive(slot3, false)
	end
end

slot0_0.updateShipList = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.prayProxy:getSelectedShipIDList()

	slot0_1.shipListSC.onUpdateItem = function(slot0, slot1)
		local slot4, slot6, slot9, slot2_2, slot8_2, slot13_2
		slot2_2 = slot1_1[slot0 + 1]
		slot1 = tf(slot1)

		GetImageSpriteFromAtlasAsync("SquareIcon/" .. Ship.getPaintingName(slot2_2), "", slot1:Find("BG/Icon"))

		slot4 = slot1:Find("BG/GroupLocked")
		slot6 = pg.ship_data_template[slot2_2].group_type

		if slot6 and slot6 > 0 then
			setActive(slot4, not getProxy(CollectionProxy):getShipGroup(slot6))
		else
			setActive(slot4, false)
		end

		slot8_2 = pg.ship_data_statistics[slot2_2].rarity
		slot9 = ShipRarity.Rarity2Print(slot8_2)

		setFrame(slot1:Find("BG/icon_bg/frame"), slot9)
		setIconColorful(slot1:Find("BG"), slot8_2 - 1, {})
		setImageSprite(slot1:Find("BG"), LoadSprite("weaponframes", "bg" .. slot9))
		setText(slot1:Find("NameBG/NameText"), shortenString(pg.ship_data_statistics[slot2_2].name, 6))

		slot13_2 = slot1:Find("BG/SelectedImg")

		if table.indexof(slot2_1, slot2_2, 1) then
			SetActive(slot13_2, true)
		else
			SetActive(slot13_2, false)
		end

		setBlackMask(tf(slot1), slot8_2 == ShipRarity.SSR and slot0_1:isSelectedSSR() and not isActive(slot13_2), {
			recursive = true,
			color = Color(0, 0, 0, 0.6)
		})
		onButton(slot0_1, slot1, function ()
			if slot0_1.selectedCount < slot0_1.pickUpNum then
				if isActive(slot13_2) then
					slot0_1.prayProxy:removeSelectedShipIDList(slot2_2)

					slot0_1.selectedCount = slot0_1.selectedCount - 1

					SetActive(slot13_2, false)
					slot0_1:updateSelectedShipList()
					slot0_1:updateShipList(slot0_1.fliteList)
				elseif slot8_2 == ShipRarity.SSR and slot0_1:isSelectedSSR() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("pray_build_UR_warning"))
				else
					slot0_1.prayProxy:insertSelectedShipIDList(slot2_2)

					slot0_1.selectedCount = slot0_1.selectedCount + 1

					SetActive(slot13_2, true)
					slot0_1:updateSelectedShipList()
					slot0_1:updateShipList(slot0_1.fliteList)
				end
			elseif slot0_1.selectedCount == slot0_1.pickUpNum then
				if isActive(slot13_2) then
					slot0_1.prayProxy:removeSelectedShipIDList(slot2_2)

					slot0_1.selectedCount = slot0_1.selectedCount - 1

					SetActive(slot13_2, false)
					slot0_1:updateSelectedShipList()
					slot0_1:updateShipList(slot0_1.fliteList)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("error_pray_select_ship_max"))
				end
			end
		end, SFX_PANEL)
	end

	slot0_1.shipListSC.onReturnItem = function(slot0, slot1)
	end

	slot0_1.shipListSC:SetTotalCount(#slot1_1)
end

slot0_0.orderIDListByRarity = function(slot0, slot1)
	local slot2_1
	slot2_1 = getProxy(CollectionProxy)

	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = pg.ship_data_statistics[slot0].rarity
		slot3 = pg.ship_data_statistics[slot1].rarity
		slot4 = slot2_1:getShipGroup(pg.ship_data_template[slot0].group_type) and 1 or 0
		slot5 = slot2_1:getShipGroup(pg.ship_data_template[slot1].group_type) and 1 or 0

		if slot4 == slot5 then
			return slot3 < slot2
		else
			return slot4 < slot5
		end
	end)
end

slot0_0.fliteShipIDList = function(slot0)
	local slot1, slot2, slot9
	slot1 = {}
	slot2 = slot0.prayProxy:getSelectedShipIDList()

	if slot2 and #slot2 > 0 then
		for slot6, slot7 in ipairs(slot2) do
			table.insert(slot1, 1, slot7)
		end
	end

	for slot6, slot7 in ipairs(slot0.orderFullList) do
		if not table.indexof(slot2, slot7, 1) then
			slot9 = ShipGroup.New({
				id = math.modf(slot7 / 10)
			})

			if ShipIndexConst.filterByType(slot9, slot0_0.ShipIndex.typeIndex) and ShipIndexConst.filterByRarity(slot9, slot0_0.ShipIndex.rarityIndex) and ShipIndexConst.filterByCamp(slot9, slot0_0.ShipIndex.campIndex) then
				slot1[#slot1 + 1] = slot7
			end
		end
	end

	slot0.fliteList = slot1
end

slot0_0.isMinPrefs = function(slot0)
	return GroupHelper.GetGroupPrefsByName("PAINTING") == DMFileChecker.Prefs.Min
end

slot0_0.isSelectedSSR = function(slot0)
	local slot2
	slot1 = false
	slot2 = slot0.prayProxy:getSelectedShipIDList()

	if slot2 and #slot2 > 0 then
		for slot6, slot7 in ipairs(slot2) do
			if pg.ship_data_statistics[slot7].rarity == ShipRarity.SSR then
				slot1 = true

				break
			end
		end
	end

	return slot1
end

return slot0_0
