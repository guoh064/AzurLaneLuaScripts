local slot0_0, slot1_0, slot2_0
slot0_0 = class("SpWeaponDesignLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "SpWeaponDesignUI"
end

slot0_0.getResource = function(slot0)
	local slot2_1
	slot2_1 = {}

	_.each(pg.spweapon_data_statistics.all, function (slot0)
		local slot1
		slot1 = SpWeapon.New({
			id = slot0
		})

		if slot1:IsCraftable() then
			table.insert(slot2_1, slot1:GetIconPath())
		end
	end)

	return ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/SpWeaponDesignUI",
		"bg/equipment_bg_1",
		"bg/equipment_bg_2",
		"bg/equipment_bg_3",
		"bg/equipment_bg_4",
		"bg/equipment_bg_5",
		"bg/equipment_bg_6",
		"ui/equipmentdesignui_atlas",
		"ui/share/index_atlas",
		"weaponframes"
	}, slot2_1)
end

slot0_0.SetCraftList = function(slot0, slot1)
	slot0.craftList = slot1
end

slot0_0.SetSpWeapons = function(slot0, slot1_1)
	assert(slot0.craftList)

	if slot0.craftList then
		_.each(slot0.craftList, function (slot0_2)
			slot0_2.owned = slot0_2:IsUnique() and table.Find(slot1_1, function (slot0, slot1)
				return slot1:GetOriginID() == slot0_2:GetConfigID()
			end) and true or false
		end)
	end
end

slot0_0.setItems = function(slot0, slot1)
	slot0.itemVOs = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.init = function(slot0)
	slot0.designScrollView = slot0._tf:Find("equipment_scrollview")
	slot0.equipmentTpl = slot0._tf:Find("Template")

	setActive(slot0.equipmentTpl, false)

	slot0.equipmentContainer = slot0.designScrollView:Find("equipment_grid")
	slot1 = nil
	slot0.equipmentContainer:GetComponent(typeof(GridLayoutGroup)).constraintCount = ((NotchAdapt.CheckNotchRatio == 2 or not getProxy(SettingsProxy):CheckLargeScreen()) and slot0.designScrollView.rect.width > 2000 or NotchAdapt.CheckNotchRatio >= 2) and 8 or 7
	slot0.top = slot0._tf:Find("top")
	slot0.toggleOwned = slot0._tf:Find("toggle_owned")
	slot0.sortBtn = slot0.top:Find("sort_button")
	slot0.indexBtn = slot0.top:Find("index_button")
	slot0.decBtn = slot0.sortBtn:Find("dec_btn")
	slot0.sortImgAsc = slot0.decBtn:Find("desc")
	slot0.sortImgDec = slot0.decBtn:Find("asc")
	slot0.indexPanel = slot0._tf:Find("index")
	slot0.tagContainer = slot0.indexPanel:Find("adapt/mask/panel")
	slot0.tagTpl = slot0.tagContainer:Find("tpl")
	slot0.listEmptyTF = slot0._tf:Find("empty")

	setActive(slot0.listEmptyTF, false)

	slot0.listEmptyTxt = slot0.listEmptyTF:Find("Text")

	setText(slot0.listEmptyTxt, i18n("list_empty_tip_equipmentdesignui"))
	slot0:OverlayPanel(slot0.indexPanel)
end

slot0_0.SetParentTF = function(slot0, slot1)
	slot0.parentTF = slot1
	slot0.equipmentView = slot0.parentTF:Find("adapt/equipment_scrollview")

	setActive(slot0.equipmentView, false)
end

slot0_0.SetTopContainer = function(slot0, slot1)
	slot0.topPanel = slot1
end

slot0_0.SetTopItems = function(slot0, slot1)
	slot0.topItems = slot1
end

slot1_0 = {
	"sort_rarity"
}

slot0_0.didEnter = function(slot0_1)
	setParent(slot0_1._tf, slot0_1.parentTF)
	slot0_1._tf:SetSiblingIndex(slot0_1.equipmentView:GetSiblingIndex())

	slot0_1.contextData.indexDatas = slot0_1.contextData.indexDatas or {}
	slot0_1.contextData.index = slot0_1.contextData.index or 1

	setParent(slot0_1.top, slot0_1.topPanel)
	setParent(slot0_1.toggleOwned, slot0_1.topItems:Find("adapt/bottom_back"))
	slot0_1:initDesigns()
	onToggle(slot0_1, slot0_1.sortBtn, function (slot0)
		setActive(slot0_1.indexPanel, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexPanel, function ()
		triggerToggle(slot0_1.sortBtn, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexBtn, function ()
		slot0_1:emit(SpWeaponDesignMediator.OPEN_EQUIPMENTDESIGN_INDEX, {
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
				if not isActive(slot0_1._tf) then
					return
				end

				slot0_1.contextData.indexDatas.typeIndex = slot0.typeIndex
				slot0_1.contextData.indexDatas.rarityIndex = slot0.rarityIndex

				slot0_1:filter()
			end
		})
	end, SFX_PANEL)

	slot0_1.contextData.showOwned = defaultValue(slot0_1.contextData.showOwned, false)

	triggerToggle(slot0_1.toggleOwned, slot0_1.contextData.showOwned)
	onToggle(slot0_1, slot0_1.toggleOwned, function (slot0)
		slot0_1.contextData.showOwned = slot0

		slot0_1:filter()
	end)
	slot0_1:initTags()
end

slot0_0.isDefaultStatus = function(slot0)
	return (not slot0.contextData.indexDatas.typeIndex or slot0.contextData.indexDatas.typeIndex == IndexConst.SpWeaponTypeAll) and (not slot0.contextData.indexDatas.rarityIndex or slot0.contextData.indexDatas.rarityIndex == IndexConst.SpWeaponRarityAll)
end

slot0_0.initTags = function(slot0_1)
	local slot6, slot4_1
	slot4_1 = function()
		slot0_1.contextData.asc = not slot0_1.contextData.asc

		slot0_1:filter()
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
		setImageSprite(findTF(slot6, "Image"), GetSpriteFromAtlas("ui/equipmentdesignui_atlas", slot5))
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1.contextData.index = slot4_1

				slot0_1:filter()
			end

			triggerButton(slot0_1.indexPanel)
		end, SFX_PANEL)
		table.insert(slot0_1.tagTFs, slot6)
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

slot0_0.initDesign = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = SpWeaponItemView.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		slot0_1:emit(SpWeaponDesignMediator.ON_COMPOSITE, slot2_1.spWeaponVO:GetConfigID())
	end)

	slot0_1.desgins[slot1] = slot2_1
end

slot0_0.updateDesign = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.desgins[slot2]

	if not slot3 then
		slot0:initDesign(slot2)

		slot3 = slot0.desgins[slot2]
	end

	slot3:update(slot0.filterCraftList[slot1 + 1])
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
	return slot1
end

slot2_0 = require("view.equipment.SpWeaponSortCfg")

slot0_0.filter = function(slot0_1)
	local slot2
	GetSpriteFromAtlasAsync("ui/share/index_atlas", slot0_1:isDefaultStatus() and "shaixuan_off" or "shaixuan_on", function (slot0)
		setImageSprite(slot0_1.indexBtn, slot0, true)
	end)

	slot2 = {}

	for slot6, slot7 in pairs(slot0_1.craftList) do
		if IndexConst.filterSpWeaponByType(slot7, slot0_1.contextData.indexDatas.typeIndex) and IndexConst.filterSpWeaponByRarity(slot7, slot0_1.contextData.indexDatas.rarityIndex) and (slot0_1.contextData.showOwned or not slot7.owned) then
			table.insert(slot2, slot7)
		end
	end

	table.sort(slot2, CompareFuncs(slot2_0.sortFunc(slot2_0.sort[1], slot0_1.contextData.asc)))

	slot0_1.filterCraftList = slot2

	slot0_1:UpdateCraftList()
	setImageSprite(slot0_1.sortBtn:Find("Image"), GetSpriteFromAtlas("ui/equipmentdesignui_atlas", slot1_0[slot0_1.contextData.index or 1]))
	setActive(slot0_1.sortImgAsc, slot0_1.contextData.asc)
	setActive(slot0_1.sortImgDec, not slot0_1.contextData.asc)
end

slot0_0.UpdateCraftList = function(slot0)
	slot0.scollRect:SetTotalCount(#slot0.filterCraftList)
	setActive(slot0.listEmptyTF, #slot0.filterCraftList <= 0)
	Canvas.ForceUpdateCanvases()
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.indexPanel) then
		triggerButton(slot0.indexPanel)

		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.indexPanel, slot0._tf)
	setParent(slot0.toggleOwned, slot0._tf)
	setParent(slot0.top, slot0._tf)
end

return slot0_0
