local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("EquipmentDesignLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "EquipmentDesignUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/equipmentdesignui",
		"ui/equipmentdesignui_atlas",
		"ui/equipmenttransformui_atlas",
		"equiptype",
		"bg/equipment_bg_1",
		"bg/equipment_bg_2",
		"bg/equipment_bg_3",
		"bg/equipment_bg_4",
		"bg/equipment_bg_5",
		"bg/equipment_bg_6"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.setItems = function(slot0, slot1)
	slot0.itemVOs = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setCapacity = function(slot0, slot1)
	slot0.capacity = slot1
end

slot0_0.init = function(slot0)
	slot0.designScrollView = slot0._tf:Find("equipment_scrollview")
	slot0.equipmentTpl = slot0._tf:Find("equipment_tpl")
	slot0.equipmentContainer = slot0.designScrollView:Find("equipment_grid")
	slot0.msgBoxTF = slot0._tf:Find("msg_panel")

	setActive(slot0.msgBoxTF, false)

	slot0.top = slot0._tf:Find("top")
	slot0.sortBtn = slot0.top:Find("sort_button")
	slot0.indexBtn = slot0.top:Find("index_button")
	slot0.decBtn = slot0.sortBtn:Find("dec_btn")
	slot0.sortImgAsc = slot0.decBtn:Find("asc")
	slot0.sortImgDec = slot0.decBtn:Find("desc")
	slot0.indexPanel = slot0._tf:Find("index")
	slot0.tagContainer = slot0.indexPanel:Find("adapt/mask/panel")
	slot0.tagTpl = slot0.tagContainer:Find("tpl")
	slot0.listEmptyTF = slot0._tf:Find("empty")

	setActive(slot0.listEmptyTF, false)

	slot0.listEmptyTxt = slot0.listEmptyTF:Find("Text")

	setText(slot0.listEmptyTxt, i18n("list_empty_tip_equipmentdesignui"))
	slot0:OverlayPanel(slot0.indexPanel)

	slot0.obtainWayPage = EquipmentDesignObtainWayPage.New(slot0._tf, slot0.event)

	slot0.obtainWayPage:RegisterView(slot0)
end

slot0_0.SetParentTF = function(slot0, slot1)
	slot0.parentTF = slot1
	slot0.equipmentView = slot0.parentTF:Find("adapt/equipment_scrollview")

	setActive(slot0.equipmentView, false)
end

slot0_0.SetTopContainer = function(slot0, slot1)
	slot0.topPanel = slot1
end

slot1_0 = {
	"sort_default",
	"sort_rarity",
	"sort_count"
}

slot0_0.didEnter = function(slot0_1)
	setParent(slot0_1._tf, slot0_1.parentTF)
	slot0_1._tf:SetSiblingIndex(slot0_1.equipmentView:GetSiblingIndex())

	slot0_1.contextData.indexDatas = slot0_1.contextData.indexDatas or {}

	setParent(slot0_1.top, slot0_1.topPanel)
	slot0_1:initDesigns()
	onToggle(slot0_1, slot0_1.sortBtn, function (slot0)
		if slot0 then
			setActive(slot0_1.indexPanel, true)
		else
			setActive(slot0_1.indexPanel, false)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexPanel, function ()
		triggerToggle(slot0_1.sortBtn, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(EquipmentDesignMediator.OPEN_EQUIPMENTDESIGN_INDEX, {
			indexDatas = Clone(slot0_1.contextData.indexDatas),
			customPanels = {
				minHeight = 650,
				typeIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipmentTypeIndexs,
					names = IndexConst.EquipmentTypeNames
				},
				equipPropertyIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipPropertyIndexs,
					names = IndexConst.EquipPropertyNames
				},
				equipPropertyIndex2 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipPropertyIndexs,
					names = IndexConst.EquipPropertyNames
				},
				equipAmmoIndex1 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipAmmoIndexs_1,
					names = IndexConst.EquipAmmoIndexs_1_Names
				},
				equipAmmoIndex2 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipAmmoIndexs_2,
					names = IndexConst.EquipAmmoIndexs_2_Names
				},
				equipCampIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.EquipCampIndexs,
					names = IndexConst.EquipCampNames
				},
				rarityIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.EquipmentRarityIndexs,
					names = IndexConst.RarityNames
				}
			},
			groupList = {
				{
					dropdown = false,
					titleENTxt = "indexsort_typeeng",
					titleTxt = "indexsort_type",
					tags = {
						"typeIndex"
					}
				},
				{
					dropdown = true,
					titleENTxt = "indexsort_indexeng",
					titleTxt = "indexsort_index",
					tags = {
						"equipPropertyIndex",
						"equipPropertyIndex2",
						"equipAmmoIndex1",
						"equipAmmoIndex2"
					}
				},
				{
					dropdown = false,
					titleENTxt = "indexsort_campeng",
					titleTxt = "indexsort_camp",
					tags = {
						"equipCampIndex"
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
			},
			dropdownLimit = {
				equipPropertyIndex = {
					include = {
						typeIndex = IndexConst.EquipmentTypeAll
					},
					exclude = {}
				},
				equipPropertyIndex2 = {
					include = {
						typeIndex = IndexConst.EquipmentTypeEquip
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				},
				equipAmmoIndex1 = {
					include = {
						typeIndex = IndexConst.BitAll({
							IndexConst.EquipmentTypeSmallCannon,
							IndexConst.EquipmentTypeMediumCannon,
							IndexConst.EquipmentTypeBigCannon
						})
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				},
				equipAmmoIndex2 = {
					include = {
						typeIndex = IndexConst.BitAll({
							IndexConst.EquipmentTypeWarshipTorpedo,
							IndexConst.EquipmentTypeSubmaraineTorpedo
						})
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				}
			},
			callback = function (slot0)
				if not isActive(slot0_1._tf) then
					return
				end

				slot0_1.contextData.indexDatas.typeIndex = slot0.typeIndex
				slot0_1.contextData.indexDatas.equipPropertyIndex = slot0.equipPropertyIndex
				slot0_1.contextData.indexDatas.equipPropertyIndex2 = slot0.equipPropertyIndex2
				slot0_1.contextData.indexDatas.equipAmmoIndex1 = slot0.equipAmmoIndex1
				slot0_1.contextData.indexDatas.equipAmmoIndex2 = slot0.equipAmmoIndex2
				slot0_1.contextData.indexDatas.equipCampIndex = slot0.equipCampIndex
				slot0_1.contextData.indexDatas.rarityIndex = slot0.rarityIndex

				slot0_1:filter(slot0_1.contextData.index or 1)
			end
		})
	end, SFX_PANEL)
	slot0_1:initTags()
end

slot0_0.isDefaultStatus = function(slot0)
	return (not slot0.contextData.indexDatas.typeIndex or slot0.contextData.indexDatas.typeIndex == IndexConst.EquipmentTypeAll) and (not slot0.contextData.indexDatas.equipPropertyIndex or slot0.contextData.indexDatas.equipPropertyIndex == IndexConst.EquipPropertyAll) and (not slot0.contextData.indexDatas.equipPropertyIndex2 or slot0.contextData.indexDatas.equipPropertyIndex2 == IndexConst.EquipPropertyAll) and (not slot0.contextData.indexDatas.equipAmmoIndex1 or slot0.contextData.indexDatas.equipAmmoIndex1 == IndexConst.EquipAmmoAll_1) and (not slot0.contextData.indexDatas.equipAmmoIndex2 or slot0.contextData.indexDatas.equipAmmoIndex2 == IndexConst.EquipAmmoAll_2) and (not slot0.contextData.indexDatas.equipCampIndex or slot0.contextData.indexDatas.equipCampIndex == IndexConst.EquipCampAll) and (not slot0.contextData.indexDatas.rarityIndex or slot0.contextData.indexDatas.rarityIndex == IndexConst.EquipmentRarityAll)
end

slot0_0.initTags = function(slot0_1)
	local slot6, slot4_1
	slot4_1 = function()
		slot0_1.asc = not slot0_1.asc
		slot0_1.contextData.asc = slot0_1.asc

		slot0_1:filter(slot0_1.contextData.index or 1)
	end

	onButton(slot0_1, slot0_1.decBtn, slot4_1)

	slot0_1.tagTFs = {}

	eachChild(slot0_1.tagContainer, function (slot0)
		setActive(slot0, false)
	end)

	for slot4_1, slot5 in ipairs(slot1_0) do
		slot6 = slot4_1 <= slot0_1.tagContainer.childCount and slot0_1.tagContainer:GetChild(slot4_1 - 1)
		slot6 = slot6 or cloneTplTo(slot0_1.tagTpl, slot0_1.tagContainer)

		setActive(slot6, true)
		setImageSprite(findTF(slot6, "Image"), LoadSprite("ui/equipmentdesignui_atlas", slot5))
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1:filter(slot4_1)
				triggerButton(slot0_1.indexPanel)

				slot0_1.contextData.index = slot4_1
			else
				triggerButton(slot0_1.indexPanel)
			end
		end, SFX_PANEL)
		table.insert(slot0_1.tagTFs, slot6)

		if not slot0_1.contextData.index then
			slot0_1.contextData.index = slot4_1
		end
	end

	triggerToggle(slot0_1.tagTFs[slot0_1.contextData.index], true)
end

slot0_0.initDesigns = function(slot0_1)
	local slot1
	slot1 = slot0_1.designScrollView
	slot0_1.scollRect = slot1:GetComponent("LScrollRect")
	slot0_1.scollRect.decelerationRate = 0.07

	slot0_1.scollRect.onInitItem = function(slot0)
		slot0_1:initDesign(slot0)
	end

	slot0_1.scollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:updateDesign(slot0, slot1)
	end

	slot0_1.scollRect.onReturnItem = function(slot0, slot1)
		slot0_1:returnDesign(slot0, slot1)
	end

	slot0_1.desgins = {}
end

slot2_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot12
	slot2 = findTF(slot0, "attrs")

	setImageSprite(findTF(slot0, "name_bg/tag"), LoadSprite("equiptype", EquipType.type2Tag(slot1:getConfig("type"))))
	eachChild(slot2, function (slot0)
		setActive(slot0, false)
	end)

	slot3 = underscore.filter(slot1:GetPropertiesInfo().attrs, function (slot0)
		return not slot0.type or slot0.type ~= AttributeType.AntiSiren
	end)
	slot4 = slot1:getConfig("skill_id")
	slot5 = slot4[1]
	slot5 = slot5 and slot4[1][1]

	if slot5 and true then
		slot6 = slot1:isDevice() and {
			1,
			2,
			5
		}

		if not slot6 then
			slot6 = {
				1,
				4,
				2,
				3
			}
		end
	end

	for slot10, slot11 in ipairs(slot6) do
		slot12 = slot2:Find("attr_" .. slot11)

		setActive(slot12, true)

		if slot11 == 5 then
			setText(slot12:Find("value"), getSkillName(slot5))
		else
			slot13 = ""
			slot14 = ""

			if #slot3 > 0 then
				slot13, slot14 = Equipment.GetInfoTrans(table.remove(slot3, 1))
			end

			setText(slot12:Find("tag"), slot13)
			setText(slot12:Find("value"), slot14)
		end
	end
end

slot0_0.createDesign = function(slot0, slot1_1)
	local slot4, slot5, slot2_1, slot3_1
	slot1_1 = tf(slot1_1)
	slot2_1 = findTF(slot1_1, "info/count")
	slot3_1 = findTF(slot1_1, "mask")
	slot4 = slot1_1:Find("name_bg/mask/name")
	slot5 = {
		go = slot1_1,
		nameTxt = slot4
	}

	ClearTweenItemAlphaAndWhite(slot5.go)

	slot5.getItemById = function(slot0, slot1)
		return slot0.itemVOs[slot1] or Item.New({
			count = 0,
			id = slot1
		})
	end

	slot5.update = function(slot0_2, slot1, slot2)
		local slot4, slot5, slot6, slot3_2
		slot0_2.designId = slot1
		slot0_2.itemVOs = slot2
		slot3_2 = pg.compose_data_template[slot1]

		assert(slot3_2, "必须存在配置" .. slot1)

		slot4 = slot3_2.equip_id

		TweenItemAlphaAndWhite(slot0_2.go)

		slot5 = Equipment.getConfigData(slot4)

		assert(slot5, "必须存在装备" .. slot4)
		setText(slot0_2.nameTxt, shortenString(slot5.name, 6))

		slot6 = Equipment.New({
			id = slot4
		})

		updateEquipment(findTF(slot1_1, "equipment/bg"), slot6)
		slot2_0(slot1_1, slot6);
		(function ()
			local slot0, slot1
			slot0 = slot0_2.itemVOs[slot3_2.material_id]
			slot0 = slot0 or Item.New({
				count = 0,
				id = slot3_2.material_id
			})
			slot1 = slot0.count .. "/" .. slot3_2.material_num

			setText(slot2_1, slot3_2.material_num <= slot0.count and setColorStr(slot1, COLOR_WHITE) or setColorStr(slot1, COLOR_RED))
			setActive(slot3_1, slot0.count < slot3_2.material_num)
		end)()
	end

	slot5.clear = function(slot0)
		ClearTweenItemAlphaAndWhite(slot0.go)
	end

	return slot5
end

slot0_0.initDesign = function(slot0_1, slot1)
	local slot5, slot2_1
	slot2_1 = slot0_1:createDesign(slot1)
	slot5 = tf(slot2_1.go)

	onButton(slot0_1, slot5:Find("info/make_btn"), function ()
		slot0_1:showDesignDesc(slot2_1.designId)
	end, SFX_PANEL)

	slot5 = tf(slot2_1.go)

	onButton(slot0_1, slot5:Find("look"), function ()
		slot0_1.obtainWayPage:ExecuteAction("Show", slot2_1.designId)
	end, SFX_PANEL)

	slot0_1.desgins[slot1] = slot2_1
end

slot0_0.updateDesign = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.desgins[slot2]

	if not slot3 then
		slot0:initDesign(slot2)

		slot3 = slot0.desgins[slot2]
	end

	slot3:update(slot0.desginIds[slot1 + 1], slot0.itemVOs)
end

slot0_0.returnDesign = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.desgins[slot2]

	if slot3 then
		slot3:clear()
	end
end

slot0_0.getDesignVO = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6_1
	slot2 = {}
	slot3 = pg.compose_data_template
	slot2.equipmentCfg = Equipment.getConfigData(slot3[slot1].equip_id)
	slot2.designCfg = slot3[slot1]
	slot2.id = slot1
	slot4 = slot0:getItemById(slot3[slot1].material_id).count
	slot2.itemCount = slot4
	slot2.canMakeCount = math.floor(slot4 / slot3[slot1].material_num)
	slot2.canMake = math.min(slot2.canMakeCount, 1)
	slot5 = slot3[slot1].equip_id
	slot6_1 = Equipment.getConfigData(slot5)

	assert(slot6_1, "equip config not exist: " .. slot5)

	slot2.config = slot6_1

	slot2.getNation = function(slot0)
		return slot6_1.nationality
	end

	slot2.getConfig = function(slot0, slot1)
		return slot6_1[slot1]
	end

	return slot2
end

slot0_0.filter = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot7, slot8, slot9, slot15
	LoadSpriteAsync("ui/share/index_atlas", slot0_1:isDefaultStatus() and "shaixuan_off" or "shaixuan_on", function (slot0)
		setImageSprite(slot0_1.indexBtn, slot0, true)
	end)

	slot5 = {}
	slot6 = slot0_1.asc
	slot7 = getProxy(EquipmentProxy)

	for slot11, slot12 in ipairs(pg.compose_data_template.all) do
		if slot0_1:getItemById(pg.compose_data_template[slot12].material_id).count > 0 or slot0_1.contextData.isShowAllDesign and slot7:ShouldShowEquipmentDesignObtainWay(slot12) then
			table.insert(slot5, slot12)
		end
	end

	slot8 = {}
	slot9 = table.mergeArray({}, {
		slot0_1.contextData.indexDatas.equipPropertyIndex,
		slot0_1.contextData.indexDatas.equipPropertyIndex2
	}, true)

	for slot13, slot14 in pairs(slot5) do
		slot15 = slot0_1:getDesignVO(slot14)

		if IndexConst.filterEquipByType(slot15, slot0_1.contextData.indexDatas.typeIndex) and IndexConst.filterEquipByProperty(slot15, slot9) and IndexConst.filterEquipAmmo1(slot15, slot0_1.contextData.indexDatas.equipAmmoIndex1) and IndexConst.filterEquipAmmo2(slot15, slot0_1.contextData.indexDatas.equipAmmoIndex2) and IndexConst.filterEquipByCamp(slot15, slot0_1.contextData.indexDatas.equipCampIndex) and IndexConst.filterEquipByRarity(slot15, slot0_1.contextData.indexDatas.rarityIndex) then
			table.insert(slot8, slot14)
		end
	end

	if slot1 == 1 then
		if slot6 then
			table.sort(slot8, function (slot0, slot1)
				local slot2, slot3
				slot2 = slot0_1:getDesignVO(slot0)
				slot3 = slot0_1:getDesignVO(slot1)

				if slot2.canMake == slot3.canMake then
					if slot2.equipmentCfg.rarity == slot3.equipmentCfg.rarity then
						return slot2.equipmentCfg.id < slot3.equipmentCfg.id
					else
						return slot3.equipmentCfg.rarity < slot2.equipmentCfg.rarity
					end
				else
					return slot2.canMake < slot3.canMake
				end
			end)
		else
			table.sort(slot8, function (slot0, slot1)
				local slot2, slot3
				slot2 = slot0_1:getDesignVO(slot0)
				slot3 = slot0_1:getDesignVO(slot1)

				if slot2.canMake == slot3.canMake then
					if slot2.equipmentCfg.rarity == slot3.equipmentCfg.rarity then
						return slot2.equipmentCfg.id < slot3.equipmentCfg.id
					else
						return slot3.equipmentCfg.rarity < slot2.equipmentCfg.rarity
					end
				else
					return slot3.canMake < slot2.canMake
				end
			end)
		end
	elseif slot1 == 2 then
		if slot0_1.asc then
			table.sort(slot8, function (slot0, slot1)
				local slot2, slot3
				slot2 = slot0_1:getDesignVO(slot0)
				slot3 = slot0_1:getDesignVO(slot1)

				if slot2.equipmentCfg.rarity == slot3.equipmentCfg.rarity then
					return slot2.equipmentCfg.id < slot2.equipmentCfg.id
				end

				return slot2.equipmentCfg.rarity < slot3.equipmentCfg.rarity
			end)
		else
			table.sort(slot8, function (slot0, slot1)
				local slot2, slot3
				slot2 = slot0_1:getDesignVO(slot0)
				slot3 = slot0_1:getDesignVO(slot1)

				if slot2.equipmentCfg.rarity == slot3.equipmentCfg.rarity then
					return slot2.equipmentCfg.id < slot2.equipmentCfg.id
				end

				return slot3.equipmentCfg.rarity < slot2.equipmentCfg.rarity
			end)
		end
	elseif slot1 == 3 then
		if slot0_1.asc then
			table.sort(slot8, function (slot0, slot1)
				local slot2, slot3
				slot2 = slot0_1:getDesignVO(slot0)
				slot3 = slot0_1:getDesignVO(slot1)

				if slot2.itemCount == slot3.itemCount then
					return slot2.equipmentCfg.id < slot3.equipmentCfg.id
				end

				return slot2.itemCount < slot3.itemCount
			end)
		else
			table.sort(slot8, function (slot0, slot1)
				local slot2, slot3
				slot2 = slot0_1:getDesignVO(slot0)
				slot3 = slot0_1:getDesignVO(slot1)

				if slot2.itemCount == slot3.itemCount then
					return slot2.equipmentCfg.id < slot3.equipmentCfg.id
				end

				return slot3.itemCount < slot2.itemCount
			end)
		end
	end

	slot0_1.desginIds = slot8

	slot0_1.scollRect:SetTotalCount(#slot8, slot2 and -1 or 0)
	setActive(slot0_1.listEmptyTF, #slot8 <= 0)
	Canvas.ForceUpdateCanvases()
	setImageSprite(slot0_1.sortBtn:Find("Image"), LoadSprite("ui/equipmentdesignui_atlas", slot1_0[slot1]))
	setActive(slot0_1.sortImgAsc, slot0_1.asc)
	setActive(slot0_1.sortImgDec, not slot0_1.asc)
end

slot0_0.getItemById = function(slot0, slot1)
	return slot0.itemVOs[slot1] or Item.New({
		count = 0,
		id = slot1
	})
end

slot0_0.showDesignDesc = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot9, slot10, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1
	slot0_1.isShowDesc = true

	if IsNil(slot0_1.msgBoxTF) then
		return
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.msgBoxTF)
	setActive(slot0_1.msgBoxTF, true)

	slot2 = slot0_1.msgBoxTF
	slot3 = pg.compose_data_template[slot1_1]
	slot5 = Equipment.New({
		id = slot3.equip_id
	})

	updateEquipInfo(slot2:Find("bg/attrs/content"), slot5:GetPropertiesInfo(), slot5:GetSkill())
	GetImageSpriteFromAtlasAsync("equips/" .. slot5:getConfig("icon"), "", slot2:Find("bg/frame/icon"))
	changeToScrollText(slot2:Find("bg/name"), slot5:getConfig("name"))
	UIItemList.New(slot2:Find("bg/frame/stars"), slot2:Find("bg/frame/stars/sarttpl")):align(slot5:getConfig("rarity"))
	setImageSprite(findTF(slot2, "bg/frame/type"), LoadSprite("equiptype", EquipType.type2Tag(slot5:getConfig("type"))))
	setText(slot2:Find("bg/frame/speciality/Text"), slot5:getConfig("speciality") ~= "无" and slot5:getConfig("speciality") or i18n1("—"))

	slot2:Find("bg/frame"):GetComponent(typeof(Image)).sprite = LoadSprite("bg/equipment_bg_" .. slot5:getConfig("rarity"))
	slot9 = findTF(slot2, "bg/frame/numbers")
	slot10 = slot5:getConfig("tech") or 1

	for slot14_1 = 0, slot9.childCount - 1 do
		setActive(slot9:GetChild(slot14_1), slot14_1 == slot10)
	end

	slot12_1 = math.floor(slot0_1:getItemById(slot3.material_id).count / slot3.material_num)
	slot13_1 = 1
	slot14_1 = slot2:Find("bg/calc/values/Text")
	slot15_1 = slot3.gold_num
	slot16_1 = slot2:Find("bg/calc/gold/Text")

	slot17_1 = function(slot0)
		setText(slot14_1, slot0)
		setText(slot16_1, slot0 * slot15_1)
	end

	slot17_1(slot13_1)
	pressPersistTrigger(findTF(slot2, "bg/calc/minus"), 0.5, function (slot0)
		if slot13_1 <= 1 then
			slot0()

			return
		end

		slot13_1 = slot13_1 - 1

		slot17_1(slot13_1)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(findTF(slot2, "bg/calc/add"), 0.5, function (slot0)
		if slot13_1 == slot12_1 then
			slot0()

			return
		end

		slot13_1 = slot13_1 + 1

		slot17_1(slot13_1)
	end, nil, true, true, 0.1, SFX_PANEL)
	onButton(slot0_1, findTF(slot2, "bg/calc/max"), function ()
		if slot13_1 == slot12_1 then
			return
		end

		slot13_1 = math.max(math.min(slot12_1, slot0_1.player:getMaxEquipmentBag() - slot0_1.capacity), 1)

		slot17_1(slot13_1)
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot2, "bg/cancel_btn"), function ()
		slot0_1:hideMsgBox()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot2, "bg/confirm_btn"), function ()
		slot0_1:emit(EquipmentDesignMediator.MAKE_EQUIPMENT, slot1_1, slot13_1)
		slot0_1:hideMsgBox()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot2, function ()
		slot0_1:hideMsgBox()
	end, SFX_CANCEL)
end

slot3_0 = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = findTF(slot0, "name")
	slot4 = findTF(slot0, "value")

	if not EquipType.isDevice(slot2.configId) and slot1.type == AttributeType.Reload then
		setText(slot3, i18n("word_attr_cd"))
		setText(slot4, setColorStr(string.format("%0.2f", slot2:getWeaponCD()) .. "s", COLOR_YELLOW) .. i18n("word_secondseach"))
	else
		setText(slot3, AttributeType.Type2Name(slot1.type))
		setText(slot4, slot1.value)
	end
end

slot0_0.updateDescAttrs = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot18, slot19, slot20
	slot3 = findTF(slot1, "content")

	setImageSprite(findTF(slot1, "name_bg/tag"), GetSpriteFromAtlas("equiptype", EquipType.type2Tag(slot2.config.type)))

	slot5 = findTF(slot3, "attrs")
	slot6 = findTF(slot5, "attr")
	slot7 = findTF(slot3, "skill")
	slot8 = slot2:GetProperties(true)
	slot9 = slot2:GetSkill()
	slot11 = EquipType.isAircraft(slot2.configId) and pg.aircraft_template[slot2.configId].weapon_ID or {}

	setActive(slot7, slot9)

	if slot9 then
		slot13 = findTF(slot7, "attr/value")

		setText(findTF(slot7, "attr/name"), i18n("skill"))
		setText(slot13, setColorStr(slot9.name, "#FFDE00FF"))
		setText(findTF(slot7, "value/Text"), getSkillDescGet(slot9.id))
	end

	slot12 = 0

	eachChild(slot5, function (slot0)
		setActive(slot0, false)
	end)

	for slot16, slot17 in pairs(slot8) do
		slot12 = slot12 + 1
		slot18 = slot12 <= slot5.childCount and slot5:GetChild(slot12 - 1)
		slot18 = slot18 or cloneTplTo(slot6, slot5)

		setActive(slot18, slot17)

		if slot17 then
			slot3_0(slot18, slot17, slot2)
		end
	end

	for slot16, slot17 in ipairs(slot11) do
		slot12 = slot12 + 1
		slot18 = slot12 <= slot5.childCount and slot5:GetChild(slot12 - 1)
		slot18 = slot18 or cloneTplTo(slot6, slot5)

		setActive(slot18, true)

		slot19 = findTF(slot18, "name")
		slot20 = findTF(slot18, "value")

		setTextFont(slot20, pg.FontMgr.GetInstance().fonts.heiti)
		setText(slot19, "")
		setText(slot20, setColorStr(pg.weapon_property[slot17].name, COLOR_YELLOW))
	end
end

slot0_0.hideMsgBox = function(slot0)
	if not IsNil(slot0.msgBoxTF) then
		slot0.isShowDesc = nil

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.msgBoxTF, slot0._tf)
		setActive(slot0.msgBoxTF, false)
	end
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.indexPanel) then
		triggerButton(slot0.indexPanel)

		return
	end

	if slot0.isShowDesc then
		slot0:hideMsgBox()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		slot0:emit(slot0_0.ON_BACK)
	end
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.indexPanel, slot0._tf)

	if slot0.leftEventTrigger then
		ClearEventTrigger(slot0.leftEventTrigger)
	end

	if slot0.rightEventTrigger then
		ClearEventTrigger(slot0.rightEventTrigger)
	end

	setParent(slot0.sortBtn.parent, slot0._tf)

	if slot0.obtainWayPage then
		slot0.obtainWayPage:Destroy()
	end

	slot0.obtainWayPage = nil
end

return slot0_0
