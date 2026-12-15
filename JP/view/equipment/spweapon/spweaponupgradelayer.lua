local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0_0 = class("SpWeaponUpgradeLayer", import("view.base.BaseUI"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 1
slot4_0 = 2
slot5_0 = 3
slot6_0 = {
	15015,
	15016,
	15017
}
slot7_0 = {
	typeIndex = IndexConst.SpWeaponTypeAll,
	rarityIndex = IndexConst.SpWeaponRarityAll
}

slot0_0.getUIName = function(slot0)
	return "SpWeaponUpgradeUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"weaponframes",
		"shiptype",
		"ui/iconcolorful",
		"ui/CustomIndexUI",
		"ui/SkillInfoUI",
		"ui/MsgBox"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.init = function(slot0)
	slot0:InitUI()

	slot0.consumeSpweapons = {}
	slot0.consumeItems = {}
	slot0.loader = AutoLoader.New()
end

slot0_0.InitUI = function(slot0)
	slot0.rightPanel = slot0._tf:Find("Right")
	slot0.leftPanel = slot0._tf:Find("Left")
	slot0.equipmentPanel = slot0.rightPanel:Find("EquipmentPanel")
	slot0.equipmentPanelTitleStrengthen = slot0.equipmentPanel:Find("Title/Strengthen")
	slot0.equipmentPanelTitleUpgrade = slot0.equipmentPanel:Find("Title/Upgrade")
	slot0.equipmentPanelTitleComposite = slot0.equipmentPanel:Find("Title/Composite")
	slot0.equipmentPanelIcon1 = slot0.equipmentPanel:Find("Container/Equiptpl")
	slot0.equipmentPanelIcon2 = slot0.equipmentPanel:Find("Container/Equiptpl2")
	slot0.equipmentPanelArrow = slot0.equipmentPanel:Find("Container/Slot")
	slot0.craftTargetCount = slot0.equipmentPanel:Find("TotalCount")
	slot0.materialPanel = slot0.rightPanel:Find("MaterialPanel")
	slot0.materialPanelAttrList = slot0.materialPanel:Find("ScrollView/List")
	slot0.materialPanelExpLv = slot0.materialPanel:Find("ExpLv")
	slot0.materialPanelExpLvText = slot0.materialPanel:Find("ExpLv/Number")

	setActive(slot0.materialPanelExpLvText, false)

	slot0.materialPanelExpFullText = slot0.materialPanel:Find("ExpFull")
	slot0.materialPanelExpBar = slot0.materialPanel:Find("ExpBar")
	slot0.materialPanelExpBarFill = slot0.materialPanel:Find("ExpBar/Fill")
	slot0.materialPanelExpBarFull = slot0.materialPanel:Find("ExpBar/Full")

	setText(slot0.materialPanel:Find("ExpFull"), i18n("spweapon_ui_levelmax"))

	slot0.materialPanelExpTotalText = slot0.materialPanel:Find("ExpTotal")
	slot0.materialPanelExpCurrentText = slot0.materialPanel:Find("ExpTotal/ExpCurrent")
	slot0.materialPanelMaterialList = slot0.materialPanel:Find("Materials/List")
	slot0.materialPanelMaterialListLimit = slot0.materialPanel:Find("Materials/Limit")
	slot0.materialPanelMaterialItems = CustomIndexLayer.Clone2Full(slot0.materialPanelMaterialList, 3)

	setText(slot0.materialPanel:Find("Materials/Title"), i18n("spweapon_ui_need_resource"))
	setText(slot0.materialPanel:Find("Materials/Limit/text"), i18n("spweapon_ui_levelmax2"))

	slot0.materialPanelCostText = slot0.materialPanel:Find("Cost/Consume")
	slot0.materialPanelButton = slot0.materialPanel:Find("Button")
	slot0.materialPanelButtonUpgrade = slot0.materialPanel:Find("Button/Upgrade")
	slot0.materialPanelButtonStrengthen = slot0.materialPanel:Find("Button/Strengthen")
	slot0.materialPanelButtonCreate = slot0.materialPanel:Find("Button/Create")

	setText(slot0.materialPanelButtonUpgrade, i18n("msgbox_text_breakthrough"))
	setText(slot0.materialPanelButtonStrengthen, i18n("msgbox_text_noPos_intensify"))
	setText(slot0.materialPanelButtonCreate, i18n("spweapon_ui_create_button"))

	slot0.leftPanelAutoSelectButton = slot0.leftPanel:Find("Title/AutoSelect")
	slot0.leftPanelClearSelectButton = slot0.leftPanel:Find("Title/ClearSelect")
	slot0.leftPanelItem = slot0.leftPanel:Find("Items")
	slot0.leftPanelItemRect = UIItemList.New(slot0.leftPanel:Find("Items/Content"), slot0.leftPanel:Find("Items/EquipItem"))

	setText(slot0.leftPanel:Find("Items/Top/TextName"), i18n("spweapon_ui_ptitem"))
	setText(slot0.leftPanelAutoSelectButton:Find("On/Text"), i18n("spweapon_ui_autoselect"))
	setText(slot0.leftPanelAutoSelectButton:Find("Off/Text"), i18n("spweapon_ui_autoselect"))
	setText(slot0.leftPanelClearSelectButton:Find("On/Text"), i18n("spweapon_ui_cancelselect"))
	setText(slot0.leftPanelClearSelectButton:Find("Off/Text"), i18n("spweapon_ui_cancelselect"))

	slot0.LeftPanelEquip = slot0.leftPanel:Find("Equips")
	slot0.leftPanelEquipScrollComp = GetComponent(slot0.leftPanel:Find("Equips/Scroll View"), "LScrollRect")

	setText(slot0.leftPanel:Find("Equips/Top/TextName"), i18n("spweapon_ui_spweapon"))

	slot0.leftPanelFilterButton = slot0.leftPanel:Find("Equips/Top/Filter")

	setText(slot0.leftPanel:Find("TipText"), i18n("spweapon_ui_helptext"))
	setText(slot0.equipmentPanel:Find("Ship/Detail"), i18n("spweapon_tip_view"))
	setText(slot0.equipmentPanel:Find("Ship/Title"), i18n("spweapon_tip_ship"))
	setText(slot0.equipmentPanel:Find("ShipType/Title"), i18n("spweapon_tip_type"))
	setText(slot0.craftTargetCount:Find("Tip"), i18n("spweapon_tip_owned", ""))
	Canvas.ForceUpdateCanvases()
end

slot0_0.setItems = function(slot0, slot1)
	slot0.itemVOs = slot1
end

slot0_0.updateRes = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.SetSpWeapon = function(slot0, slot1)
	slot0.spWeaponVO = slot1
end

slot0_0.SetSpWeaponList = function(slot0, slot1)
	slot0.spWeaponList = slot1
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.leftPanelFilterButton, function ()
		slot0_1:emit(SpWeaponUpgradeMediator.OPEN_EQUIPMENT_INDEX, {
			indexDatas = Clone(slot0_1.contextData.indexDatas),
			customPanels = {
				typeIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.SpWeaponTypeIndexs,
					names = IndexConst.SpWeaponTypeNames
				},
				rarityIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.SpWeaponRarityIndexs,
					names = IndexConst.SpWeaponRarityNames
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
					dropdown = false,
					titleENTxt = "indexsort_rarityeng",
					titleTxt = "indexsort_rarity",
					tags = {
						"rarityIndex"
					}
				}
			},
			callback = function (slot0)
				slot0_1.contextData.indexDatas.typeIndex = slot0.typeIndex
				slot0_1.contextData.indexDatas.rarityIndex = slot0.rarityIndex

				slot0_1:UpdateAll()
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftPanelAutoSelectButton, function ()
		slot0_1:AutoSelectMaterials()
	end)
	onButton(slot0_1, slot0_1.leftPanelClearSelectButton, function ()
		table.clear(slot0_1.consumeItems)
		slot0_1:UpdateAll(true)
	end, SFX_CANCEL)

	slot0_1.leftPanelEquipScrollComp.onInitItem = function(slot0)
		ClearTweenItemAlphaAndWhite(slot0.gameObject)
	end

	slot0_1.leftPanelEquipScrollComp.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateEquipItemByIndex(slot0, slot1)
	end

	slot0_1.leftPanelEquipScrollComp.onReturnItem = function(slot0, slot1)
		ClearTweenItemAlphaAndWhite(go(slot1))
	end

	slot0_1.leftPanelItemRect:make(function (slot0, slot1_2, slot2)
		local slot3, slot5, slot8
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventInit then
			pressPersistTrigger(slot2:Find("IconTpl"), 0.5, function (slot0)
				local slot1, slot2, slot3, slot4
				slot1 = slot0_1.candicateMaterials[slot1_2].id
				slot2 = slot0_1:GetSelectMaterial(slot1)
				slot3 = slot2 and slot2.count or 0
				slot4 = slot0_1.itemVOs[slot1] and slot0_1.itemVOs[slot1].count or 0

				if slot0_1.ptMax then
					pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_upgrade"))
					slot0()
				elseif slot3 == slot4 then
					slot0()
				else
					if not slot2 then
						slot2 = Item.New({
							count = 0,
							id = slot1
						})

						table.insert(slot0_1.consumeItems, slot2)
					end

					slot2.count = slot2.count + 1

					slot0_1:UpdateAll(true)
				end
			end, nil, true, true, 0.15, SFX_PANEL)
			pressPersistTrigger(slot2:Find("IconTpl/Reduce"), 0.5, function (slot0)
				local slot2
				slot2 = slot0_1:GetSelectMaterial(slot0_1.candicateMaterials[slot1_2].id)

				if (slot2 and slot2.count or 0) == 0 then
					slot0()

					return
				end

				slot2.count = slot2.count - 1

				if slot2.count <= 0 then
					table.removebyvalue(slot0_1.consumeItems, slot2)
				end

				slot0_1:UpdateAll(true)
			end, nil, true, true, 0.15, SFX_PANEL)
		elseif slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.candicateMaterials[slot1_2]
			slot5 = slot2:Find("IconTpl")

			updateDrop(slot5, Drop.New({
				type = DROP_TYPE_ITEM,
				id = slot3.id,
				count = slot3.count
			}))
			setScrollText(slot2:Find("Mask/NameText"), slot3:getConfig("name"))
			setText(slot2:Find("IconTpl/icon_bg/count"), slot3.count)
			setActive(slot2:Find("IconTpl/mask"), slot3.count == 0)

			slot5 = slot0_1:GetSelectMaterial(slot3.id)
			slot8 = slot2

			setActive(slot2.Find(slot8, "IconTpl/Reduce"), slot5 and slot5.count > 0)

			if slot5 then
				setText(slot2:Find("IconTpl/Reduce/Text"), slot5.count)
			end
		end
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1.contextData.indexDatas = slot0_1.contextData.indexDatas or Clone(slot7_0)

	slot0_1:UpdateAll()
end

slot0_0.UpdateEquipItemByIndex = function(slot0, slot1, slot2)
	TweenItemAlphaAndWhite(slot2)
	slot0:UpdateEquipItem(slot0.candicateSpweapons[slot1 + 1], slot2)
end

slot0_0.UpdateEquipItem = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5
	slot3 = tf(slot2_1)

	onButton(slot0_1, slot3, function ()
		if slot0_1:GetSelectSpWeapon(slot1_1) then
			return
		end

		if slot0_1.ptMax then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_upgrade"))

			return
		end

		seriesAsync({
			function (slot0)
				local slot1
				if not slot1_1:IsImportant() then
					return slot0()
				end

				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					modal = true,
					type = MSGBOX_TYPE_CONFIRM_DELETE,
					title = pg.MsgboxMgr.TITLE_INFORMATION,
					onYes = slot0,
					data = {
						name = slot1_1:GetName()
					}
				})
			end,
			function ()
				table.insert(slot0_1.consumeSpweapons, slot1_1)
				slot0_1:UpdateAll(true)
				slot0_1:UpdateEquipItem(slot1_1, slot2_1)
			end
		})
	end)
	onButton(slot0_1, slot3:Find("IconTpl/Reduce"), function ()
		local slot0
		slot0 = slot0_1:GetSelectSpWeapon(slot1_1)

		if not slot0 then
			return
		end

		table.removebyvalue(slot0_1.consumeSpweapons, slot0)
		slot0_1:UpdateEquipItem(slot1_1, slot2_1)
		slot0_1:UpdateAll(true)
	end)
	updateSpWeapon(slot3:Find("IconTpl"), slot1_1)
	setScrollText(slot3:Find("Mask/NameText"), slot1_1:GetName())

	slot4 = slot1_1:GetShipId()

	setActive(slot3:Find("EquipShip"), slot4)

	if slot4 and slot4 > 0 then
		setImageSprite(slot3:Find("EquipShip/Image"), LoadSprite("qicon/" .. getProxy(BayProxy):getShipById(slot4):getPainting()))
	end

	slot5 = slot0_1:GetSelectSpWeapon(slot1_1)

	setActive(slot3:Find("IconTpl/Reduce"), slot5)

	if slot5 then
		setText(slot3:Find("IconTpl/Reduce/Text"), 1)
	end
end

slot0_0.UpdateSelectPt = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot7_1
	slot0.nextSpWeaponVO = nil
	slot0.upgradeType = nil
	slot0.upgradeMaxLevel = false
	slot0.ptMax = false
	slot1 = slot0.spWeaponVO
	slot1 = slot1:GetPt() + SpWeapon.CalculateHistoryPt(slot0.consumeItems, slot0.consumeSpweapons)
	slot2 = slot0.spWeaponVO
	slot2 = slot2:GetConfigID()
	slot3 = 0
	slot4 = 0
	slot5 = 0
	slot6 = 0
	slot7_1 = {}

	slot8 = function(slot0)
		local slot7
		for slot4, slot5 in ipairs(slot0) do
			local slot6_2
			slot6_2 = slot5[1]
			slot7 = underscore.detect(slot7_1, function (slot0)
				return slot0.id == slot6_2
			end)

			if not slot7 then
				slot7 = Item.New({
					id = slot6_2
				})
				slot7.count = 0

				table.insert(slot7_1, slot7)
			end

			slot7.count = slot7.count + slot5[2]
		end
	end

	if slot0.craftMode == slot1_0 then
		slot10 = SpWeapon.New({
			id = slot2
		}):GetUpgradeConfig()
		slot4 = slot4 + slot10.create_use_pt

		slot8(slot10.create_use_item)

		slot6 = slot6 + slot10.create_use_gold
		slot0.upgradeType = slot3_0
	end

	if slot4 <= slot1 then
		slot0.upgradeType = slot4_0

		while true do
			slot9 = SpWeapon.New({
				id = slot2
			})
			slot10 = slot9:GetNextUpgradeID()

			if slot10 == 0 then
				break
			end

			slot11 = slot9:GetUpgradeConfig()
			slot3 = slot4
			slot4 = slot4 + slot11.upgrade_use_pt
			slot12 = SpWeapon.New({
				id = slot10
			})

			if slot5 > 0 and slot9:GetRarity() < slot12:GetRarity() then
				break
			end

			if slot9:GetRarity() < slot12:GetRarity() then
				slot0.upgradeType = slot5_0
			end

			if slot1 < slot4 then
				break
			end

			slot8(slot11.upgrade_use_item)

			slot6 = slot6 + slot11.upgrade_use_gold
			slot5 = slot5 + 1
			slot2 = slot10

			if slot9:GetRarity() < slot12:GetRarity() then
				break
			end
		end
	end

	slot0.ptMax = slot4 <= slot1
	slot1 = math.min(slot1, slot4)
	slot0.upgradeLevel = slot5
	slot0.upgradePtOrigin = slot3
	slot0.upgradePtTotal = slot1
	slot0.upgradePtMax = slot4
	slot0.upgradNeedMaterials = slot7_1
	slot0.upgradNeedGold = slot6
	slot0.nextSpWeaponVO = slot0.spWeaponVO:MigrateTo(slot2)

	if slot0.craftMode == slot2_0 then
		slot0.upgradeMaxLevel = slot0.spWeaponVO:GetNextUpgradeID() == 0
	end
end

slot0_0.AutoSelectMaterials = function(slot0_1)
	local slot1, slot2, slot3, slot8, slot9, slot4_1, slot5_1, slot7_1
	slot1 = slot0_1.spWeaponVO:GetPt() + SpWeapon.CalculateHistoryPt(slot0_1.consumeItems, slot0_1.consumeSpweapons)
	slot2 = slot0_1.spWeaponVO:GetConfigID()
	slot3 = 0

	if slot0_1.craftMode == slot1_0 then
		slot3 = SpWeapon.New({
			id = slot2
		}):GetUpgradeConfig().create_use_pt
	end

	while true do
		slot4_1 = SpWeapon.New({
			id = slot2
		})
		slot5_1 = slot4_1:GetNextUpgradeID()

		if slot5_1 == 0 then
			break
		end

		slot3 = slot3 + slot4_1:GetUpgradeConfig().upgrade_use_pt

		if slot0_1.spWeaponVO:GetRarity() < SpWeapon.New({
			id = slot5_1
		}):GetRarity() then
			break
		end

		slot2 = slot5_1
	end

	if slot3 <= slot1 then
		return
	end

	slot4_1 = _.values(_.map(slot0_1.candicateMaterials, function (slot0)
		local slot1, slot2
		slot1 = slot0_1:GetSelectMaterial(slot0.id)
		slot2 = slot0.count - (slot1 and slot1.count or 0)

		return slot2 > 0 and Item.New({
			id = slot0.id,
			count = slot2
		}) or nil
	end))

	slot5_1 = function(slot0)
		return Item.getConfigData(slot0.id).usage_arg[1]
	end

	table.sort(slot4_1, function (slot0, slot1)
		return slot5_1(slot1) < slot5_1(slot0)
	end)

	slot7_1 = nil

	slot7_1 = function(slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8
		slot3 = slot4_1[slot0]

		if not slot3 then
			return false
		end

		slot4 = slot5_1(slot3)
		slot5 = math.min(math.ceil(slot1 / slot4), slot3.count)
		slot6 = slot1 - slot4 * slot5
		slot2 = Clone(slot2)

		if slot6 == 0 then
			table.insert(slot2, {
				id = slot3.id,
				count = slot5
			})

			return true, slot2
		elseif slot6 > 0 then
			slot7, slot8 = slot7_1(slot0 + 1, slot6, {})

			if slot7 then
				table.insert(slot2, {
					id = slot3.id,
					count = slot5
				})
				table.insertto(slot2, slot8)

				return true, slot2
			else
				return false
			end
		elseif slot6 < 0 then
			slot7, slot8 = slot7_1(slot0 + 1, slot6 + slot4, {})

			if slot7 then
				table.insert(slot2, {
					id = slot3.id,
					count = math.max(slot5 - 1, 0)
				})
				table.insertto(slot2, slot8)

				return true, slot2
			else
				table.insert(slot2, {
					id = slot3.id,
					count = math.max(slot5, 0)
				})

				return true, slot2
			end
		end
	end

	slot8, slot9 = slot7_1(1, slot3 - slot1, {})

	_.each(slot8 and slot9 or slot4_1, function (slot0)
		slot0_1:UpdateSelectMaterial(slot0.id, slot0.count)
		slot0_1:UpdateAll(true)
	end)
end

slot0_0.UpdateAll = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot7, slot8
	slot2 = not slot0_1.spWeaponVO:IsReal() and slot1_0
	slot0_1.craftMode = slot2 or slot2_0

	slot0_1:UpdateSelectPt()

	slot2 = slot0_1.craftMode == slot2_0 and slot0_1.nextSpWeaponVO:GetConfigID() ~= slot0_1.spWeaponVO:GetConfigID()

	setActive(slot0_1.equipmentPanelIcon2, slot2)
	setActive(slot0_1.equipmentPanelArrow, slot2)

	if slot2 then
		updateSpWeapon(slot0_1.equipmentPanelIcon1, slot0_1.spWeaponVO)
		updateSpWeapon(slot0_1.equipmentPanelIcon2, slot0_1.nextSpWeaponVO)
		slot0_1:UpdateAttrs(slot0_1.materialPanelAttrList, slot0_1.spWeaponVO, slot0_1.nextSpWeaponVO)
	else
		updateSpWeapon(slot0_1.equipmentPanelIcon1, slot0_1.nextSpWeaponVO)
		slot0_1:UpdateAttrs(slot0_1.materialPanelAttrList, slot0_1.nextSpWeaponVO)
	end

	setText(slot0_1.equipmentPanel:Find("Name"), slot0_1.nextSpWeaponVO:GetName())

	slot3 = slot0_1.nextSpWeaponVO:IsUnique()

	setActive(slot0_1.equipmentPanel:Find("ShipType"), not slot3)
	setActive(slot0_1.equipmentPanel:Find("Ship"), slot3)

	if slot3 then
		local slot5_1
		slot4 = ShipGroup.getDefaultShipConfig(slot0_1.nextSpWeaponVO:GetUniqueGroup())

		if slot4 then
			slot5_1 = slot4.id

			if not slot5_1 then
				slot5_1 = nil
			end
		end

		assert(slot5_1 and slot5_1 > 0)

		if slot5_1 and slot5_1 > 0 then
			slot0_1.loader:GetSprite("qicon/" .. Ship.New({
				configId = slot5_1
			}):getPainting(), nil, slot0_1.equipmentPanel:Find("Ship/Icon/Image"))

			slot7 = function()
				slot0_1:emit(BaseUI.ON_DROP, {
					type = DROP_TYPE_SHIP,
					id = slot5_1
				})
			end

			slot0_1.equipmentPanel:Find("Ship/Detail"):GetComponent("RichText"):AddListener(slot7)
			onButton(slot0_1, slot0_1.equipmentPanel:Find("Ship/Icon"), slot7)
		end
	else
		slot4 = ShipType.FilterOverQuZhuType(_.filter(slot0_1.nextSpWeaponVO:GetWearableShipTypes(), function (slot0)
			return table.contains(ShipType.AllShipType, slot0)
		end))
		slot8 = "ShipType/List"

		CustomIndexLayer.Clone2Full(slot0_1.equipmentPanel:Find(slot8), #slot4)

		for slot8, slot9 in ipairs(slot4) do
			slot0_1.loader:GetSprite("shiptype", ShipType.Type2CNLabel(slot9), slot0_1.equipmentPanel:Find("ShipType/List"):GetChild(slot8 - 1))
		end
	end

	slot0_1:UpdateExpBar()
	slot0_1:UpdateMaterials()
	slot0_1:UpdatePtMaterials(slot1)
	slot0_1:UpdateCraftTargetCount()
end

slot0_0.UpdateCraftTargetCount = function(slot0_1)
	local slot3
	setActive(slot0_1.craftTargetCount, slot0_1.craftMode == slot1_0)

	if not slot0_1.craftMode == slot1_0 then
		return
	end

	slot3 = slot0_1.craftTargetCount

	setText(slot3:Find("Text"), _.reduce(slot0_1.spWeaponList, 0, function (slot0, slot1)
		if slot0_1.nextSpWeaponVO:GetOriginID() == slot1:GetOriginID() then
			slot0 = slot0 + 1
		end

		return slot0
	end))
end

slot0_0.UpdateAttrs = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4, slot5 = nil

	if slot0.craftMode == slot1_0 then
		slot4 = SpWeaponHelper.TransformCompositeInfo(slot2)
		slot5 = slot2:GetSkillGroup()
		slot3 = slot2
	elseif slot0.craftMode == slot2_0 then
		slot3 = slot3 or slot2
		slot4 = SpWeaponHelper.TransformUpgradeInfo(slot2, slot3)
		slot5 = slot3:GetSkillGroup()
	end

	slot0:UpdateSpWeaponUpgradeInfo(slot1, slot4, slot5, slot3)
end

slot0_0.UpdateSpWeaponUpgradeInfo = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot5, slot8, slot6_1, slot9_1
	slot5 = slot1:Find("attr_tpl")

	removeAllChildren(slot1:Find("attrs"))

	slot6_1 = function(slot0, slot1)
		local slot2
		slot2 = slot0:Find("base")

		setText(slot2:Find("name"), slot1.name)
		setActive(slot2:Find("value"), true)
		setText(slot2:Find("value"), slot1.value)
		setActive(slot2:Find("effect"), false)
		setActive(slot2:Find("value/up"), slot1.compare and slot1.compare > 0)
		setActive(slot2:Find("value/down"), slot1.compare and slot1.compare < 0)
		triggerToggle(slot2, slot1.lock_open)

		if not slot1.lock_open and slot1.sub and #slot1.sub > 0 then
			GetComponent(slot2, typeof(Toggle)).enabled = true
		else
			setActive(slot2:Find("name/close"), false)
			setActive(slot2:Find("name/open"), false)

			GetComponent(slot2, typeof(Toggle)).enabled = false
		end
	end

	(function (slot0, slot1, slot2)
		for slot6, slot7 in ipairs(slot2) do
			slot6_1(cloneTplTo(slot1, slot0), slot7)
		end
	end)(slot1:Find("attrs"), slot5, slot2)

	slot8 = {}

	if slot3[1].skillId > 0 then
		table.insert(slot8, {
			name = i18n("spweapon_attr_effect"),
			effect = slot3[1]
		})
	end

	for slot12, slot13 in ipairs(slot3[2]) do
		table.insert(slot8, {
			isSkill = true,
			name = i18n("spweapon_attr_skillupgrade"),
			effect = slot13
		})
	end

	slot9_1 = function(slot0, slot1_2)
		local slot2, slot4_2, slot5_2
		slot2 = slot0:Find("base")
		slot4_2 = slot1_2.effect

		setText(slot2:Find("name"), slot1_2.name)
		setActive(slot2:Find("value"), false)
		setActive(slot2:Find("effect"), true)

		slot5_2 = getSkillName(slot4_2.skillId)

		if not slot4_2.unlock then
			slot5_2 = setColorStr(slot5_2, "#a2a2a2")

			setTextColor(slot2:Find("effect"), SummerFeastScene.TransformColor("a2a2a2"))
		else
			setTextColor(slot2:Find("effect"), SummerFeastScene.TransformColor("FFDE00"))
		end

		slot2:Find("effect"):GetComponent("RichText"):AddListener(function (slot0, slot1)
			local slot2, slot3
			if slot0 == "displaySkill" then
				slot2 = getSkillDesc(slot4_2.skillId, slot4_2.lv)

				if not slot4_2.unlock then
					slot2 = setColorStr(i18n("spweapon_tip_skill_locked") .. slot2, "#a2a2a2")
				end

				if not slot1_2.isSkill then
					slot3 = pg.MsgboxMgr.GetInstance()

					slot3:ShowMsgBox({
						type = MSGBOX_TYPE_SINGLE_ITEM,
						drop = {
							type = DROP_TYPE_SPWEAPON,
							id = slot4_1:GetConfigID()
						},
						name = slot5_2,
						content = slot2
					})
				else
					slot0_1:emit(SpWeaponUpgradeMediator.ON_SKILLINFO, slot4_2.skillId, slot4_2.unlock, 10)
				end
			end
		end)
		setText(slot2:Find("effect"), "<material=underline event=displaySkill>" .. slot5_2 .. "</material>")
		setActive(slot2:Find("value/up"), false)
		setActive(slot2:Find("value/down"), false)
		triggerToggle(slot2, false)
		setActive(slot2:Find("name/close"), false)
		setActive(slot2:Find("name/open"), false)

		GetComponent(slot2, typeof(Toggle)).enabled = false
	end

	(function (slot0, slot1, slot2)
		for slot6, slot7 in ipairs(slot2) do
			slot9_1(cloneTplTo(slot1, slot0), slot7)
		end
	end)(slot1:Find("attrs"), slot5, slot8)
end

slot0_0.UpdateExpBar = function(slot0)
	local slot1
	slot1 = slot0.upgradeMaxLevel

	setActive(slot0.materialPanelExpLv, not slot1)
	setActive(slot0.materialPanelExpFullText, slot1)
	setActive(slot0.materialPanelExpBarFull, slot1)

	if not slot1 then
		setSlider(slot0.materialPanelExpBar, 0, 1, (slot0.upgradePtTotal - slot0.upgradePtOrigin) / (slot0.upgradePtMax - slot0.upgradePtOrigin))

		if slot0.upgradeType == slot3_0 then
			setText(slot0.materialPanelExpLv, i18n("spweapon_ui_create_exp"))
		elseif slot0.upgradeType == slot4_0 then
			setText(slot0.materialPanelExpLv, i18n("spweapon_ui_upgrade_exp"))
		elseif slot0.upgradeType == slot5_0 then
			setText(slot0.materialPanelExpLv, i18n("spweapon_ui_breakout_exp"))
		end

		setText(slot0.materialPanelExpCurrentText, slot0.upgradePtTotal - slot0.upgradePtOrigin)
		setText(slot0.materialPanelExpTotalText, slot0.upgradePtMax - slot0.upgradePtOrigin)
	else
		setText(slot0.materialPanelExpCurrentText, 0)
		setText(slot0.materialPanelExpTotalText, 0)
	end
end

slot0_0.UpdateMaterials = function(slot0_1)
	local slot1, slot3, slot10, slot11, slot13, slot15, slot16, slot17, slot2_1, slot4_1, slot5_1
	slot1 = slot0_1.upgradNeedMaterials
	slot2_1 = slot0_1.upgradNeedGold
	slot3 = slot0_1.spWeaponVO:GetNextUpgradeID() == 0

	setActive(slot0_1.materialPanelMaterialList, not slot3)
	setActive(slot0_1.materialPanelMaterialListLimit, slot3)

	slot4_1 = nil
	slot5_1 = true

	for slot9 = 1, #slot0_1.materialPanelMaterialItems do
		slot10 = slot0_1.materialPanelMaterialItems[slot9]

		setActive(findTF(slot10, "off"), not slot1[slot9])
		setActive(findTF(slot10, "Icon"), slot1[slot9])

		if slot1[slot9] then
			local slot14_1, slot18_1
			slot11 = slot1[slot9]
			slot13 = findTF(slot10, "Icon")
			slot14_1 = {
				type = DROP_TYPE_ITEM,
				id = slot11.id,
				count = slot11.count
			}

			updateDrop(slot13, slot14_1)
			onButton(slot0_1, slot13, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot14_1)
			end)

			slot15 = defaultValue(slot0_1.itemVOs[slot11.id], {
				count = 0
			})
			slot16 = slot11.count .. "/" .. slot15.count

			if slot15.count < slot11.count then
				slot16 = setColorStr(slot15.count, COLOR_RED) .. "/" .. slot11.count
				slot5_1 = false
				slot4_1 = slot11.id
			end

			slot17 = findTF(slot13, "icon_bg/count")

			setActive(slot17, true)
			setText(slot17, slot16)

			slot18_1 = slot13:Find("Click")

			setActive(slot18_1, not slot0_1.confirmUpgrade and slot0_1.upgradeType == slot5_0)
			onButton(slot0_1, slot18_1, function ()
				slot0_1.confirmUpgrade = true

				setActive(slot18_1, not slot0_1.confirmUpgrade)
			end)
		end
	end

	setText(slot0_1.materialPanelCostText, slot2_1)
	setActive(slot0_1.materialPanelButtonCreate, slot0_1.craftMode == slot1_0)
	setActive(slot0_1.materialPanelButtonUpgrade, slot0_1.craftMode == slot2_0 and slot0_1.upgradeType == slot5_0)
	setActive(slot0_1.materialPanelButtonStrengthen, slot0_1.craftMode == slot2_0 and slot0_1.upgradeType == slot4_0)
	setActive(slot0_1.equipmentPanelTitleComposite, slot0_1.craftMode == slot1_0)
	setActive(slot0_1.equipmentPanelTitleUpgrade, slot0_1.craftMode == slot2_0 and slot0_1.upgradeType == slot5_0)
	setActive(slot0_1.equipmentPanelTitleStrengthen, slot0_1.craftMode == slot2_0 and slot0_1.upgradeType == slot4_0)
	onButton(slot0_1, slot0_1.materialPanelButton, function ()
		local slot1
		if not slot5_1 then
			if not ItemTipPanel.ShowItemTipbyID(slot4_1) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))
			end

			return
		end

		if slot0_1.playerVO.gold < slot2_1 then
			slot1 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

			GoShoppingMsgBox(slot1, ChargeScene.TYPE_ITEM, {
				{
					59001,
					slot2_1 - slot0_1.playerVO.gold,
					slot2_1
				}
			})

			return
		end

		if not slot0_1.confirmUpgrade and slot0_1.upgradeType == slot5_0 and #slot0_1.upgradNeedMaterials > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_breakout_materal_check"))

			return
		end

		if slot0_1.craftMode == slot1_0 then
			slot0_1:emit(SpWeaponUpgradeMediator.EQUIPMENT_COMPOSITE, slot0_1.spWeaponVO:GetConfigID(), slot0_1.consumeItems, slot0_1.consumeSpweapons)
		elseif slot0_1.craftMode == slot2_0 then
			slot0_1:emit(SpWeaponUpgradeMediator.EQUIPMENT_UPGRADE, slot0_1.spWeaponVO:GetUID(), slot0_1.consumeItems, slot0_1.consumeSpweapons)
		end
	end, SFX_UI_DOCKYARD_REINFORCE)
	setGray(slot0_1.materialPanelButton, slot0_1.upgradeMaxLevel)
	setButtonEnabled(slot0_1.materialPanelButton, not slot0_1.upgradeMaxLevel)
end

slot0_0.UpdatePtMaterials = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot6
	slot0_1.candicateMaterials = _.map(slot6_0, function (slot0)
		return slot0_1.itemVOs[slot0] or Item.New({
			count = 0,
			id = slot0
		})
	end)

	table.sort(slot0_1.candicateMaterials, function (slot0, slot1)
		return slot0.id < slot1.id
	end)

	slot2 = table.equal(slot0_1.contextData.indexDatas, slot7_0)

	setActive(slot0_1.leftPanelFilterButton:Find("Off"), slot2)

	slot6 = "On"

	setActive(slot0_1.leftPanelFilterButton:Find(slot6), not slot2)

	slot0_1.candicateSpweapons = {}

	for slot6, slot7 in pairs(slot0_1.spWeaponList) do
		if slot7:GetUID() ~= slot0_1.spWeaponVO:GetUID() and not slot7:IsUnCraftable() and not slot7:GetShipId() and IndexConst.filterSpWeaponByType(slot7, slot0_1.contextData.indexDatas.typeIndex) and IndexConst.filterSpWeaponByRarity(slot7, slot0_1.contextData.indexDatas.rarityIndex) then
			table.insert(slot0_1.candicateSpweapons, slot7)
		end
	end

	slot3 = SpWeaponSortCfg

	table.sort(slot0_1.candicateSpweapons, CompareFuncs(slot3.sortFunc(slot3.sort[1], true)))
	slot0_1.leftPanelItemRect:align(#slot0_1.candicateMaterials)

	if not slot1 then
		slot0_1.leftPanelEquipScrollComp:SetTotalCount(#slot0_1.candicateSpweapons)
	end

	setActive(slot0_1.leftPanelAutoSelectButton:Find("On"), not slot0_1.ptMax)
	setActive(slot0_1.leftPanelAutoSelectButton:Find("Off"), slot0_1.ptMax)
	setButtonEnabled(slot0_1.leftPanelAutoSelectButton, not slot0_1.ptMax)

	slot5 = #slot0_1.consumeItems > 0

	setActive(slot0_1.leftPanelClearSelectButton:Find("On"), slot5)
	setActive(slot0_1.leftPanelClearSelectButton:Find("Off"), not slot5)
	setButtonEnabled(slot0_1.leftPanelClearSelectButton, slot5)
end

slot0_0.UpdateSelectMaterial = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0:GetSelectMaterial(slot1)
	slot4 = slot3 and slot3.count
	slot4 = slot4 or 0
	slot5 = slot0.itemVOs[slot1] and slot0.itemVOs[slot1].count
	slot5 = slot5 or 0

	if slot2 > 0 then
		if slot0.ptMax then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_upgrade"))

			return true
		end

		slot2 = math.min(slot2, math.max(slot5 - slot4, 0))

		if slot2 > 0 then
			if not slot3 then
				slot3 = Item.New({
					count = 0,
					id = slot1
				})

				table.insert(slot0.consumeItems, slot3)
			end

			slot3.count = slot3.count + slot2
		end

		if slot5 <= slot4 + slot2 then
			return true
		end
	elseif slot2 < 0 then
		slot2 = math.max(slot2, -slot4)

		if slot2 < 0 and slot3 then
			slot3.count = slot3.count + slot2

			if slot3.count <= 0 then
				table.removebyvalue(slot0.consumeItems, slot3)
			end
		end

		if slot4 + slot2 <= 0 then
			return true
		end
	end
end

slot0_0.GetSelectMaterial = function(slot0, slot1_1)
	return _.detect(slot0.consumeItems, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.GetSelectSpWeapon = function(slot0, slot1)
	if table.contains(slot0.consumeSpweapons, slot1) then
		return slot1
	end
end

slot0_0.ClearSelectMaterials = function(slot0)
	table.clear(slot0.consumeItems)
	table.clear(slot0.consumeSpweapons)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	ClearLScrollrect(slot0.leftPanelEquipScrollComp)
	slot0.loader:Clear()
end

return slot0_0
