local slot2, slot3, slot0_0, slot1_0
slot0_0 = class("LoveLetterSelectCharLayer", import("..base.BaseUI"))
slot0_0.ON_INDEX = "LoveLetterSelectCharLayer.ON_INDEX"
slot0_0.SELECT_CHAR = "LoveLetterSelectCharLayer.SELECT_CHAR"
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
	return "LoveLetterGroupChangeUI"
end

slot0_0.back = function(slot0)
	if slot0.exited then
		return
	end

	slot0:emit(slot0_0.ON_CLOSE)
end

slot0_0.init = function(slot0_1)
	slot0_1.topTF = slot0_1._tf:Find("blur_panel/adapt/top")
	slot0_1.backBtn = slot0_1.topTF:Find("back_btn")
	slot0_1.indexBtn = slot0_1.topTF:Find("index_button")

	setActive(slot0_1._tf:Find("list_card/types"), false)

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

	slot0_1:OverlayPanel(slot0_1._tf)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:back()
	end)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		local slot0
		slot0 = Clone(slot0_0.ShipIndexData)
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
	slot0_1:updateCardList()
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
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
	local slot1, slot2, slot3, slot9, slot10, slot11, slot12, slot13
	slot1 = {}
	slot2 = {}
	slot3 = nil
	slot3 = (not slot0_1.contextData.isRepair or underscore.map(pg.lover_letter_content.get_id_list_by_year[2018], function (slot0)
		return pg.lover_letter_content[slot0].ship_group
	end)) and pg.lover_character_template.all

	for slot7, slot8 in ipairs(slot3) do
		slot9 = pg.ship_data_group.get_id_list_by_group_type[slot8]

		assert(not slot9 or #slot9 == 1)

		if not slot9 then
			warning(slot8)
		elseif underscore.any(table.insertto({
			slot8
		}, pg.lover_character_template[slot8].relate_group_id), function (slot0)
			return slot0_1.shipGroups[slot0]
		end) then
			table.insert(slot2, slot9[1])
		end
	end

	table.sort(slot2)

	if slot0_0.ShipIndex.typeIndex == ShipIndexConst.TypeAll and slot0_0.ShipIndex.rarityIndex == ShipIndexConst.RarityAll and slot0_0.ShipIndex.campIndex == ShipIndexConst.CampAll then
		for slot7, slot8 in ipairs(slot2) do
			slot9 = pg.ship_data_group[slot8]
			slot10 = nil
			slot11 = false

			if slot9 then
				slot10 = slot0_1.shipGroups[slot9.group_type] or ShipGroup.New({
					id = slot9.group_type
				})
				slot11 = Nation.IsLinkType(ShipGroup.getDefaultShipConfig(slot9.group_type).nationality)
			end

			slot13 = slot1_0(slot9.handbook_type, slot11, slot8)

			if slot13 ~= -1 then
				slot1[slot7] = {
					showTrans = false,
					code = slot13,
					group = slot10
				}
			end
		end
	else
		for slot7, slot8 in ipairs(slot2) do
			slot9 = pg.ship_data_group[slot8]

			if slot9 then
				slot10 = ShipGroup.New({
					id = slot9.group_type
				})
				slot11 = slot0_1.shipGroups[slot9.group_type]

				if slot10 and ShipIndexConst.filterByType(slot10, slot0_0.ShipIndex.typeIndex) and ShipIndexConst.filterByRarity(slot10, slot0_0.ShipIndex.rarityIndex) then
					slot12 = Nation.IsLinkType(slot10:getNation())
					slot13 = slot9.handbook_type

					if ShipIndexConst.filterByCamp(slot10, slot0_0.ShipIndex.campIndex) then
						slot1[#slot1 + 1] = {
							showTrans = false,
							code = slot1_0(slot13, slot12, slot8),
							group = slot11
						}
					end
				end
			end
		end
	end

	slot0_1.cardInfos = slot1

	slot0_1.cardList:SetTotalCount(#slot0_1.cardInfos, -1)
end

slot2 = function(slot0)
	return getProxy(ShipSkinProxy):GetAllSkinForARCamera(slot0)
end

slot3 = function(slot0)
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

	return slot1
end

slot0_0.onInitCard = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = LoveLetterShipCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if slot2_1.shipGroup then
			slot0_1:emit(slot0_0.SELECT_CHAR, slot2_1.shipGroup.id)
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

	slot3:update(slot5.group)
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

return slot0_0
