local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("SnapshotSelectCharLayer", import("..base.BaseUI"))
slot0_0.ON_INDEX = "SnapshotSelectCharLayer.ON_INDEX"
slot0_0.SELECT_CHAR = "SnapshotSelectCharLayer.SELECT_CHAR"
slot0_0.TOGGLE_UNDEFINED = -1
slot0_0.TOGGLE_CHAR = 0
slot0_0.TOGGLE_LINK = 1
slot0_0.TOGGLE_BLUEPRINT = 2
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

slot0_0.setShipGroups = function(slot0, slot1)
	slot0.shipGroups = slot1
end

slot0_0.setProposeList = function(slot0, slot1)
	slot0.proposeList = slot1
end

slot0_0.getUIName = function(slot0)
	return "snapshotselectchar"
end

slot0_0.back = function(slot0)
	if slot0.exited then
		return
	end

	slot0:emit(slot0_0.ON_CLOSE)
end

slot0_0.init = function(slot0_1)
	slot0_1.toggleType = slot0_0.TOGGLE_UNDEFINED
	slot0_1.topTF = slot0_1._tf:Find("blur_panel/adapt/top")
	slot0_1.backBtn = slot0_1.topTF:Find("back_btn")
	slot0_1.indexBtn = slot0_1.topTF:Find("index_button")
	slot0_1.toggleChar = slot0_1._tf:Find("list_card/types/char")
	slot0_1.toggleLink = slot0_1._tf:Find("list_card/types/link")
	slot0_1.toggleBlueprint = slot0_1._tf:Find("list_card/types/blueprint")
	slot0_1.cardItems = {}
	slot0_1.cardList = slot0_1._tf:Find("list_card/scroll"):GetComponent("LScrollRect")

	slot0_1.cardList.onInitItem = function(slot0)
		slot0_1:onInitCard(slot0)
	end

	slot0_1.cardList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateCard(slot0, slot1)
	end

	slot0_1.cardList.onReturnItem = function(slot0, slot1)
		slot0_1:onReturnCard(slot0, slot1)
	end

	slot0_1:initSelectSkinPanel()
	cameraPaintViewAdjust(false)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:back()
	end)
	onToggle(slot0_1, slot0_1.toggleChar, function ()
		if slot0_1.toggleType == slot0_0.TOGGLE_CHAR then
			return
		end

		slot0_1.toggleType = slot0_0.TOGGLE_CHAR

		slot0_1:updateCardList()
	end)
	onToggle(slot0_1, slot0_1.toggleLink, function ()
		if slot0_1.toggleType == slot0_0.TOGGLE_LINK then
			return
		end

		slot0_1.toggleType = slot0_0.TOGGLE_LINK

		slot0_1:updateCardList()
	end)
	onToggle(slot0_1, slot0_1.toggleBlueprint, function ()
		if slot0_1.toggleType == slot0_0.TOGGLE_BLUEPRINT then
			return
		end

		slot0_1.toggleType = slot0_0.TOGGLE_BLUEPRINT

		slot0_1:updateCardList()
	end)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		local slot0
		slot0 = Clone(slot0_0.ShipIndexData)

		if slot0_1.toggleType == slot0_0.TOGGLE_LINK then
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

			slot0_1:updateCardList()
		end

		slot0_1:emit(slot0_0.ON_INDEX, slot0)
	end)
	triggerToggle(slot0_1.toggleChar, true)
end

slot0_0.willExit = function(slot0)
	cameraPaintViewAdjust(true)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot1_0 = function(slot0, slot1, slot2)
	if slot0 == slot0_0.TOGGLE_CHAR and not slot1 then
		return slot2
	elseif slot0 == slot0_0.TOGGLE_LINK and slot1 then
		return slot2 - 10000
	elseif slot0 == slot0_0.TOGGLE_BLUEPRINT then
		return slot2 - 20000
	end

	return -1
end

slot0_0.updateCardList = function(slot0_1)
	local slot1, slot2, slot8, slot9, slot10, slot11
	slot1 = {}
	slot2 = _.filter(pg.ship_data_group.all, function (slot0)
		return pg.ship_data_group[slot0].handbook_type == slot0_1.toggleType
	end)

	if slot0_0.ShipIndex.typeIndex == ShipIndexConst.TypeAll and slot0_0.ShipIndex.rarityIndex == ShipIndexConst.RarityAll and slot0_0.ShipIndex.campIndex == ShipIndexConst.CampAll and slot0_1.toggleType == slot0_0.TOGGLE_CHAR then
		for slot6, slot7 in ipairs(slot2) do
			slot8 = pg.ship_data_group[slot7]
			slot9 = nil
			slot10 = false

			if slot8 then
				slot9 = slot0_1.shipGroups[slot8.group_type]
				slot10 = Nation.IsLinkType(ShipGroup.getDefaultShipConfig(slot8.group_type).nationality)
			end

			slot11 = slot1_0(slot0_1.toggleType, slot10, slot7)

			if slot11 ~= -1 then
				slot1[slot6] = {
					showTrans = false,
					code = slot11,
					group = slot9
				}
			end
		end
	else
		for slot6, slot7 in ipairs(slot2) do
			slot8 = pg.ship_data_group[slot7]

			if slot8 then
				slot9 = ShipGroup.New({
					id = slot8.group_type
				})
				slot10 = slot0_1.shipGroups[slot8.group_type]

				if slot9 and ShipIndexConst.filterByType(slot9, slot0_0.ShipIndex.typeIndex) and ShipIndexConst.filterByRarity(slot9, slot0_0.ShipIndex.rarityIndex) then
					slot11 = Nation.IsLinkType(slot9:getNation())

					if slot0_1.toggleType == slot0_0.TOGGLE_CHAR and not slot11 and ShipIndexConst.filterByCamp(slot9, slot0_0.ShipIndex.campIndex) then
						slot1[#slot1 + 1] = {
							showTrans = false,
							code = slot1_0(slot0_1.toggleType, slot11, slot7),
							group = slot10
						}
					elseif slot0_1.toggleType == slot0_0.TOGGLE_LINK and slot11 then
						slot1[#slot1 + 1] = {
							showTrans = false,
							code = slot1_0(slot0_1.toggleType, slot11, slot7),
							group = slot10
						}
					elseif slot0_1.toggleType == slot0_0.TOGGLE_BLUEPRINT and ShipIndexConst.filterByCamp(slot9, slot0_0.ShipIndex.campIndex) then
						slot1[#slot1 + 1] = {
							showTrans = false,
							code = slot1_0(slot0_1.toggleType, slot11, slot7),
							group = slot10
						}
					end
				end
			end
		end
	end

	slot0_1.cardInfos = slot1

	slot0_1.cardList:SetTotalCount(#slot0_1.cardInfos, -1)
end

slot2_0 = function(slot0)
	return getProxy(ShipSkinProxy):GetAllSkinForARCamera(slot0)
end

slot3_0 = function(slot0)
	local slot1, slot2, slot4
	slot1 = {}
	slot2 = getProxy(ShipSkinProxy)
	slot3 = slot2:getSkinList()
	slot4 = getProxy(CollectionProxy):getShipGroup(slot0)

	if slot4 then
		for slot9, slot10 in ipairs(ShipGroup.getSkinList(slot0)) do
			if slot10.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or table.contains(slot3, slot10.id) or slot10.skin_type == ShipSkin.SKIN_TYPE_REMAKE and slot4.trans or slot10.skin_type == ShipSkin.SKIN_TYPE_PROPOSE and slot4.married == 1 or slot2:hasSkin(slot10.id) then
				slot1[slot10.id] = true
			end
		end
	end

	if HXSet.isHx() then
		for slot8 = #slot1, 1, -1 do
			if pg.ship_skin_template[slot1[slot8].id].isHX == 1 then
				table.remove(slot1, slot8)
			end
		end
	end

	return slot1
end

slot0_0.onInitCard = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = SnapshotShipCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		local slot0
		if slot2_1.shipGroup then
			if HXSet.isHxSkin() then
				slot0_1:emit(slot0_0.SELECT_CHAR, ShipGroup.getDefaultSkin(slot2_1.shipGroup.id).id)
				slot0_1:back()

				return
			end

			slot0 = slot2_0(slot2_1.shipGroup.id)

			if #slot0 > 1 then
				slot0_1:openSelectSkinPanel(slot0, slot3_0(slot2_1.shipGroup.id))
			elseif #slot0 == 1 then
				slot0_1:emit(slot0_0.SELECT_CHAR, slot0[1].id)
				slot0_1:back()
			end
		end
	end)

	slot0_1.cardItems[slot1] = slot2_1
end

slot0_0.onUpdateCard = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = slot0.cardItems[slot2]

	if not slot3 then
		slot0:onInitCard(slot2)

		slot3 = slot0.cardItems[slot2]
	end

	slot5 = slot0.cardInfos[slot1 + 1]

	if not slot5 then
		return
	end

	slot6 = nil

	if slot5.group then
		slot6 = slot0.proposeList[slot5.group.id]
	end

	slot3:update(slot5.code, slot5.group, slot5.showTrans, slot6)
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

	slot0.cardItems[slot2] = nil
end

slot0_0.initSelectSkinPanel = function(slot0_1)
	slot0_1.skinPanel = slot0_1._tf:Find("selectSkinPnl")

	onButton(slot0_1, slot0_1.skinPanel:Find("select_skin/btnBack"), function ()
		slot0_1:closeSelectSkinPanel()
	end)

	slot0_1.skinScroll = slot0_1.skinPanel:Find("select_skin/style_scroll")
	slot0_1.skinContainer = slot0_1.skinScroll:Find("view_port")
	slot0_1.skinCard = slot0_1.skinContainer:GetChild(0)

	setActive(slot0_1.skinCard, false)
	setActive(slot0_1.skinPanel, false)

	slot0_1.skinCardMap = {}
end

slot0_0.openSelectSkinPanel = function(slot0_1, slot1, slot2)
	local slot3, slot9, slot10
	setActive(slot0_1.skinPanel, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.skinPanel)

	for slot6 = slot0_1.skinContainer.childCount, #slot1 - 1 do
		cloneTplTo(slot0_1.skinCard, slot0_1.skinContainer)
	end

	for slot6 = #slot1, slot0_1.skinContainer.childCount - 1 do
		local slot8_1
		slot8_1 = slot0_1.skinContainer:GetChild(slot6)

		setActive(slot8_1, false)
	end

	slot3 = slot0_1.skinContainer.childCount

	for slot7, slot8_1 in ipairs(slot1) do
		local slot11_1
		slot9 = slot0_1.skinContainer:GetChild(slot7 - 1)
		slot10 = slot0_1.skinCardMap[slot9]

		if not slot10 then
			slot10 = ShipSkinCard.New(slot9.gameObject)
			slot0_1.skinCardMap[slot9] = slot10
		end

		slot11_1 = slot2[slot8_1.id]

		slot10:updateSkin(slot8_1, slot11_1)
		slot10:updateUsing(false)
		removeOnButton(slot9)
		onButton(slot0_1, slot9, function ()
			if slot11_1 then
				slot0_1:emit(slot0_0.SELECT_CHAR, slot8_1.id)
				slot0_1:closeSelectSkinPanel()
				slot0_1:back()
			end
		end)
		setActive(slot9, true)
	end
end

slot0_0.closeSelectSkinPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.skinPanel, slot0._tf)
	setActive(slot0.skinPanel, false)
end

return slot0_0
