local slot0_0, slot1_0
slot0_0 = class("SkinAtlasScene", import("...base.BaseUI"))
slot0_0.PAGE_ALL = -1
slot0_0.ON_NEXT_SKIN = "SkinAtlasScene:ON_NEXT_SKIN"
slot0_0.ON_PREV_SKIN = "SkinAtlasScene:ON_PREV_SKIN"

slot0_0.getUIName = function(slot0)
	return "SkinAtlasUI"
end

slot0_0.init = function(slot0)
	local slot3
	slot0.canvasGroup = slot0._tf:GetComponent(typeof(CanvasGroup))
	slot0.backBtn = slot0._tf:Find("adapt/top_panel/back_btn")
	slot0.homeBtn = slot0._tf:Find("adapt/top_panel/option")
	slot0.indexBtn = slot0._tf:Find("adapt/top_panel/index_btn")
	slot0.indexBtnSel = slot0.indexBtn:Find("sel")
	slot0.inptuTr = slot0._tf:Find("adapt/top_panel/search")
	slot0.emptyTr = slot0._tf:Find("adapt/main_panel/empty")
	slot0.rollingCircleRect = RollingCircleRect.New(slot0._tf:Find("adapt/left_panel/mask/content/0"), slot0._tf:Find("adapt/left_panel"))

	slot0.rollingCircleRect:SetCallback(slot0, slot0_0.OnSelectSkinPage, slot0_0.OnConfirmSkinPage)

	slot3 = slot0._tf:Find("adapt/main_panel/scrollrect")
	slot0.scrollrect = slot3:GetComponent("LScrollRect")
	slot0.previewPage = SkinAtlasPreviewPage.New(slot0._tf, slot0.event)

	setText(slot0._tf:Find("adapt/main_panel/empty/Text1"), i18n("skinatlas_search_result_is_empty"))
	setText(slot0._tf:Find("adapt/top_panel/search/holder"), i18n("skinatlas_search_holder"))

	slot0.defaultIndex = {
		typeIndex = ShipIndexConst.TypeAll,
		campIndex = ShipIndexConst.CampAll,
		rarityIndex = ShipIndexConst.RarityAll,
		extraIndex = SkinAtlasIndexLayer.ExtraALL
	}
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.cards = {}

	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(SkinAtlasMediator.OPEN_INDEX, {
			OnFilter = function (slot0)
				slot0_1:OnFilter(slot0)
			end,
			defaultIndex = slot0_1.defaultIndex
		})
	end, SFX_PANEL)
	slot0_1:bind(slot0_0.ON_NEXT_SKIN, function (slot0, slot1)
		slot0_1:SwitchPreviewSkin(slot1 + 1)
	end)
	slot0_1:bind(slot0_0.ON_PREV_SKIN, function (slot0, slot1)
		slot0_1:SwitchPreviewSkin(slot1 - 1)
	end)

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	onInputChanged(slot0_1, slot0_1.inptuTr, function ()
		slot0_1:OnSearch()
	end)
	slot0_1:InitSkinPages()
end

slot0_0.SwitchPreviewSkin = function(slot0, slot1)
	if slot0.displays and slot0.displays[slot1] then
		slot0.previewPage:ExecuteAction("Flush", slot0.displays[slot1], slot1)
	end
end

slot1_0 = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = pg.skin_page_template
	slot2 = slot0_1:GetID()
	slot3 = slot2 == slot0_0.PAGE_ALL and "text_all" or "text_" .. slot1[slot2].res

	LoadSpriteAtlasAsync("SkinClassified", slot3 .. "01", function (slot0)
		local slot1
		slot1 = slot0_1._tr:Find("name"):GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()
	end)
	LoadSpriteAtlasAsync("SkinClassified", slot3, function (slot0)
		local slot1
		slot1 = slot0_1._tr:Find("selected/Image"):GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()
	end)
	setText(slot0_1._tr:Find("eng"), slot2 == slot0_0.PAGE_ALL and "ALL" or slot1[slot2].english_name)
end

slot0_0.InitSkinPages = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = Clone(pg.skin_page_template.all)

	table.insert(slot2_1, 1, slot0_0.PAGE_ALL)

	slot0_1.canvasGroup.blocksRaycasts = false
	slot3 = {}

	for slot7_1, slot8_1 in ipairs(slot2_1) do
		table.insert(slot3, function (slot0)
			slot1_0(slot0_1.rollingCircleRect:AddItem(slot8_1))

			if (slot7_1 - 1) % 3 == 0 or slot7_1 == #slot2_1 then
				onNextTick(slot0)
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot3, function ()
		setActive(slot0_1.scrollrect.gameObject, true)
		slot0_1.rollingCircleRect:ScrollTo(slot0_0.PAGE_ALL)

		slot0_1.canvasGroup.blocksRaycasts = true
	end)
end

slot0_0.OnSelectSkinPage = function(slot0, slot1)
	if slot0.selectedSkinPageItem then
		setActive(slot0.selectedSkinPageItem._tr:Find("selected"), false)
		setActive(slot0.selectedSkinPageItem._tr:Find("name"), true)
	end

	setActive(slot1._tr:Find("selected"), true)
	setActive(slot1._tr:Find("name"), false)

	slot0.selectedSkinPageItem = slot1
end

slot0_0.OnConfirmSkinPage = function(slot0, slot1)
	slot0.skinPageID = slot1:GetID()

	slot0:UpdateSkinCards()
end

slot0_0.OnSearch = function(slot0)
	slot0:UpdateSkinCards()
end

slot0_0.OnFilter = function(slot0, slot1)
	slot0.defaultIndex = {
		typeIndex = slot1.typeIndex,
		campIndex = slot1.campIndex,
		rarityIndex = slot1.rarityIndex,
		extraIndex = slot1.extraIndex
	}

	slot0:UpdateSkinCards()
	setActive(slot0.indexBtnSel, slot1.typeIndex ~= ShipIndexConst.TypeAll or slot1.campIndex ~= ShipIndexConst.CampAll or slot1.rarityIndex ~= ShipIndexConst.RarityAll or slot1.extraIndex ~= SkinAtlasIndexLayer.ExtraALL)
end

slot0_0.ToVShip = function(slot0_1, slot1)
	if not slot0_1.vship then
		slot0_1.vship = {
			getNation = function ()
				return slot0_1.vship.config.nationality
			end,
			getShipType = function ()
				return slot0_1.vship.config.type
			end,
			getTeamType = function ()
				return ShipType.GetTeamFromShipType(slot0_1.vship.config.type)
			end,
			getRarity = function ()
				return slot0_1.vship.config.rarity
			end
		}
	end

	slot0_1.vship.config = slot1

	return slot0_1.vship
end

slot0_0.MatchIndex = function(slot0, slot1)
	local slot2, slot5, slot6, slot7, slot8
	slot2 = slot1:GetDefaultShipConfig()

	if not slot2 then
		return false
	end

	slot3 = slot0:ToVShip(slot2)
	slot5 = ShipIndexConst.filterByCamp(slot3, slot0.defaultIndex.campIndex)
	slot6 = ShipIndexConst.filterByRarity(slot3, slot0.defaultIndex.rarityIndex)
	slot8 = slot1
	slot7 = SkinAtlasIndexLayer.filterByExtra(slot8, slot0.defaultIndex.extraIndex)

	return ShipIndexConst.filterByType(slot3, slot0.defaultIndex.typeIndex) and slot5 and slot6 and slot7
end

slot0_0.GetSkinList = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot8, slot9 in pairs(getProxy(ShipSkinProxy):GetOwnSkins()) do
		if (slot1 == slot0_0.PAGE_ALL or slot9:IsType(slot1)) and not slot9:IsDefault() and slot9:IsMatchKey(slot2) and slot0:MatchIndex(slot9) and slot9:MatchChangeSkinMain() then
			table.insert(slot3, slot9)
		end
	end

	return slot3
end

slot0_0.UpdateSkinCards = function(slot0)
	slot0.displays = slot0:GetSkinList(slot0.skinPageID, getInputText(slot0.inptuTr))

	slot0:SortDisplay(slot0.displays)
	slot0.scrollrect:SetTotalCount(#slot0.displays)
	setActive(slot0.emptyTr, #slot0.displays == 0)
end

slot0_0.SortDisplay = function(slot0, slot1)
	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:getConfig("ship_group")
		slot3 = slot1:getConfig("ship_group")

		if slot2 == slot3 then
			return slot0:getConfig("group_index") < slot1:getConfig("group_index")
		else
			return slot2 < slot3
		end
	end)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = SkinAtlasCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		slot0_1.previewPage:ExecuteAction("Show", slot2_1.skin, slot2_1.index)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.changeSkinUI, function ()
		slot2_1:changeSkinNext()
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	if not slot0.cards[slot2] then
		slot0:OnInitItem(slot2)
	end

	slot0.cards[slot2]:Update(slot0.displays[slot1 + 1], slot1 + 1)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.previewPage and slot0.previewPage:GetLoaded() and slot0.previewPage:isShowing() then
		if slot0.previewPage:IsShowSelectShipView() then
			slot0.previewPage:CloseSelectShipView()

			return
		end

		slot0.previewPage:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil

	if slot0.rollingCircleRect then
		slot0.rollingCircleRect:Dispose()

		slot0.rollingCircleRect = nil
	end

	if slot0.previewPage then
		slot0.previewPage:Destroy()

		slot0.previewPage = nil
	end
end

return slot0_0
