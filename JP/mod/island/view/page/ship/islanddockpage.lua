local slot0_0, slot1_0, slot2_0
slot0_0 = class("IslandDockPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandDockUI"
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.frameTr = slot0_1._tf:Find("frame")
	slot0_1.shipRect = slot0_1._tf:Find("frame/ships"):GetComponent("LScrollRect")
	slot0_1.inputTr = slot0_1._tf:Find("frame/filter_panel/search/input")
	slot0_1.indexBtn = slot0_1._tf:Find("frame/filter_panel/IndexIco")
	slot0_1.orderBtn = slot0_1._tf:Find("frame/filter_panel/index")
	slot0_1.orderIco = slot0_1._tf:Find("frame/filter_panel/index/content/icon/icon")
	slot0_1.orderTxt = slot0_1._tf:Find("frame/filter_panel/index/content/Text"):GetComponent(typeof(Text))

	slot0_1.shipRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.shipRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	setText(slot0_1._tf:Find("frame/title/Text"), i18n("island_chara_list"))
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(IslandCharacterAgency.ADD_SHIP, slot0.OnAddShip)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(IslandCharacterAgency.ADD_SHIP, slot0.OnAddShip)
end

slot0_0.OnAddShip = function(slot0)
	slot0:FlushShips()
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.inputTr, function ()
		slot0_1.searchKey = getInputText(slot0_1.inputTr)

		slot0_1:FlushShips()
	end)
	onToggle(slot0_1, slot0_1.indexBtn, function (slot0)
		if slot0 then
			slot0_1:emit(IslandMediator.OPEN_SHIP_INDEX, {
				OnFilter = function (slot0)
					slot0_1:OnFilter(slot0)
				end,
				defaultIndex = slot0_1.sortData
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.orderBtn, function ()
		slot0_1.selectAsc = not slot0_1.selectAsc

		slot0_1:UpdateSortBtn()
		slot0_1:FlushShips()
	end, SFX_PANEL)

	slot0_1.cards = {}
	slot0_1.searchKey = ""
	slot0_1.selectAsc = true
	slot0_1.sortData = {
		sortIndex = IslandShipIndexLayer.SortLevel,
		campIndex = ShipIndexConst.CampAll,
		rarityIndex = ShipIndexConst.RarityAll,
		extraIndex = IslandShipIndexLayer.ExtraALL
	}

	slot0_1:UpdateSortBtn()
end

slot0_0.OnFilter = function(slot0, slot1)
	slot0.sortData = slot1

	slot0:UpdateSortBtn()
	slot0:FlushShips()
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot0.hideUnlockShip = slot1

	slot0_0.super.Show(slot0)

	slot2 = pg.UIMgr.GetInstance()

	slot2:OverlayPanel(slot0.frameTr, {
		pbList = {
			slot0.frameTr
		}
	})

	slot0.characterAgency = getProxy(IslandProxy):GetIsland():GetCharacterAgency()

	slot0:FlushShips()
end

slot0_0.UpdateSortBtn = function(slot0)
	slot0.orderIco.localScale = slot0.selectAsc and Vector3(1, 1, 1) or Vector3(1, -1, 1)
	slot1, slot2 = IslandShipIndexLayer.getSortFuncAndName(slot0.sortData.sortIndex, slot0.selectAsc)
	slot0.orderTxt.text = i18n(slot2)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandShipCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		slot0_1:ClearSelected(slot0_1.contextData.selectedId)
		slot0_1:emit(IslandShipMainPage.SELECT_SHIP, slot2_1.configId)
		slot2_1:UpdateSelected(slot0_1.contextData.selectedId)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.ClearSelected = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.configId == slot1 then
			slot6:UpdateSelected(nil)

			break
		end
	end
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1], slot0.contextData.selectedId)
end

slot0_0.FlushShips = function(slot0)
	slot0.displays = slot0:GetShips()

	slot0.shipRect:SetTotalCount(#slot0.displays)
end

slot1_0 = function(slot0, slot1)
	if not slot1 or slot1 == "" then
		return true
	end

	return string.find(string.lower(IslandShip.StaticGetName(slot0)), string.lower(string.gsub(slot1, "%.", "%%.")))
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

slot2_0 = function(slot0, slot1, slot2)
	local slot5
	slot5 = slot0:ToVShip(ShipGroup.getDefaultShipConfig(slot1))
	slot6 = slot0.characterAgency:GetShipById(slot1)

	if ShipIndexConst.filterByCamp(slot5, slot2.campIndex) and ShipIndexConst.filterByRarity(slot5, slot2.rarityIndex) and IslandShipIndexLayer.filterByExtra(slot6, slot2.extraIndex) then
		return true
	end

	return false
end

slot0_0.GetShips = function(slot0)
	local slot1, slot2, slot4, slot8, slot9
	slot1 = {}
	slot2 = {}

	for slot7, slot8 in ipairs(slot0.characterAgency:GetUnlockOrCanUnlockShipConfigIds()) do
		if slot1_0(slot8, slot0.searchKey) and slot2_0(slot0, slot8, slot0.sortData) then
			slot9 = slot0.characterAgency:GetShipById(slot8)

			if slot9 then
				table.insert(slot2, slot9)
			else
				table.insert(slot2, {
					isInvite = true,
					configId = slot8
				})
			end
		end
	end

	slot4 = IslandShipIndexLayer.getSortFuncAndName(slot0.sortData.sortIndex, slot0.selectAsc)
	slot8 = slot4

	table.sort(slot2, CompareFuncs(slot8))

	for slot8, slot9 in ipairs(slot2) do
		table.insert(slot1, slot9.configId)
	end

	if slot0.hideUnlockShip then
		for slot8 = #slot1, 1, -1 do
			slot9 = slot1[slot8]

			if slot9 and getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot9) == nil then
				table.remove(slot1, slot8)
			end
		end
	end

	return slot1
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.frameTr, slot0._tf)
	slot0:emit(IslandShipMainPage.CLOSE_DOCK)
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.shipRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

return slot0_0
