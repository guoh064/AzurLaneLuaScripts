local slot0_0
slot0_0 = class("IndexLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "IndexUI"
end

slot0_0.panelNames = {
	{
		"indexsort_sort",
		"indexsort_sorteng"
	},
	{
		"indexsort_index",
		"indexsort_indexeng"
	},
	{
		"indexsort_camp",
		"indexsort_campeng"
	},
	{
		"indexsort_rarity",
		"indexsort_rarityeng"
	},
	{
		"indexsort_extraindex",
		"indexsort_indexeng"
	}
}

slot0_0.init = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0._tf
	slot0.panel = slot1:Find("index_panel")
	slot2 = slot0.panel
	slot2 = slot0.panel
	slot2 = slot0.panel
	slot2 = slot0.panel
	slot2 = slot0.panel
	slot2 = slot0.panel
	slot2 = slot0.panel
	slot2 = slot0.panel
	slot4 = "layout/EquipSkinTheme"
	slot0.displayTFs = {
		slot2:Find("layout/sort"),
		slot2:Find("layout/index"),
		slot2:Find("layout/camp"),
		slot2:Find("layout/rarity"),
		slot2:Find("layout/extra"),
		slot2:Find("layout/EquipSkinSort"),
		slot2:Find("layout/EquipSkinIndex"),
		slot2:Find(slot4)
	}

	_.each(slot0.displayTFs, function (slot0)
		setActive(slot0, false)
	end)

	for slot4 = 1, #slot0_0.panelNames do
		setText(slot0.displayTFs[slot4]:Find("title1/Image"), i18n(slot0_0.panelNames[slot4][1]))
		setText(slot0.displayTFs[slot4]:Find("title1/Image_en"), i18n(slot0_0.panelNames[slot4][2]))
	end

	slot0.displayList = {}
	slot0.typeList = {}
	slot0.btnConfirm = slot0.panel:Find("layout/btns/ok")
	slot0.btnCancel = slot0.panel:Find("layout/btns/cancel")
	slot0.greySprite = slot0.panel:Find("resource/grey"):GetComponent(typeof(Image)).sprite
	slot0.blueSprite = slot0.panel:Find("resource/blue"):GetComponent(typeof(Image)).sprite
	slot0.yellowSprite = slot0.panel:Find("resource/yellow"):GetComponent(typeof(Image)).sprite
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		if slot0_1.contextData.callback then
			slot0_1.contextData.callback({
				sort = Clone(slot0_1.contextData.sort),
				index = Clone(slot0_1.contextData.index),
				camp = Clone(slot0_1.contextData.camp),
				rarity = Clone(slot0_1.contextData.rarity),
				extra = Clone(slot0_1.contextData.extra),
				equipSkinSort = Clone(slot0_1.contextData.equipSkinSort),
				equipSkinIndex = Clone(slot0_1.contextData.equipSkinIndex),
				equipSkinTheme = Clone(slot0_1.contextData.equipSkinTheme)
			})

			slot0_1.contextData.callback = nil
		end

		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnCancel, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.panel:Find("btn"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)

	slot0_1.panel.localScale = Vector3.zero

	LeanTween.scale(slot0_1.panel, Vector3(1, 1, 1), 0.2)
	slot0_1:initDisplays()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.initDisplays = function(slot0)
	slot1 = {
		"sort",
		"index",
		"camp",
		"rarity",
		"extra",
		"equipSkinSort",
		"equipSkinIndex",
		"equipSkinTheme"
	}

	for slot5, slot6 in ipairs(slot0.displayTFs) do
		slot7 = tobool(slot0.contextData.display[slot1[slot5]])

		setActive(slot6, slot7)

		if slot7 then
			if slot5 == IndexConst.DisplayEquipSkinSort then
				slot0:initEquipSkinSort()
				slot0:updateEquipSkinSort()
			elseif slot5 == IndexConst.DisplayEquipSkinIndex then
				slot0:initEquipSkinIndex()
				slot0:updateEquipSkinIndex()
			elseif slot5 == IndexConst.DisplayEquipSkinTheme then
				slot0:initEquipSkinTheme()
				slot0:updateEquipSkinTheme()
			end
		end
	end
end

slot0_0.initEquipSkinSort = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = {}

	_.each(IndexConst.EquipSkinSortTypes, function (slot0)
		if bit.band(slot0_1.contextData.display.equipSkinSort, bit.lshift(1, slot0)) > 0 then
			table.insert(slot1_1, slot0)
		end
	end)

	slot0_1.typeList[IndexConst.DisplayEquipSkinSort] = slot1_1
	slot2 = slot0_1.displayTFs[IndexConst.DisplayEquipSkinSort]
	slot3 = UIItemList.New(slot2:Find("panel"), slot2:Find("panel/tpl"))

	slot3:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setText(findTF(slot2, "Image"), IndexConst.EquipSkinSortNames[table.indexof(IndexConst.EquipSkinSortTypes, slot3_2)])
			setImageSprite(slot2, slot0_1.greySprite)
			GetOrAddComponent(slot2, typeof(Button))
			onButton(slot0_1, slot2, function ()
				slot0_1.contextData.equipSkinSort = slot3_2

				slot0_1:updateEquipSkinSort()
			end, SFX_UI_TAG)
		end
	end)
	slot3:align(#slot1_1)

	slot0_1.displayList[IndexConst.DisplayEquipSkinSort] = slot3
end

slot0_0.updateEquipSkinSort = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.displayList[IndexConst.DisplayEquipSkinSort]
	slot2_1 = slot0_1.typeList[IndexConst.DisplayEquipSkinSort]

	slot1:each(function (slot0, slot1)
		local slot3
		slot3 = findTF(slot1, "Image")

		setImageSprite(slot1, slot0_1.contextData.equipSkinSort == slot2_1[slot0 + 1] and slot0_1.yellowSprite or slot0_1.greySprite)
	end)
end

slot0_0.initEquipSkinIndex = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = {}

	_.each(IndexConst.EquipSkinIndexTypes, function (slot0)
		if bit.band(slot0_1.contextData.display.equipSkinIndex, bit.lshift(1, slot0)) > 0 then
			table.insert(slot1_1, slot0)
		end
	end)

	slot0_1.typeList[IndexConst.DisplayEquipSkinIndex] = slot1_1
	slot2 = slot0_1.displayTFs[IndexConst.DisplayEquipSkinIndex]
	slot3 = UIItemList.New(slot2:Find("panel"), slot2:Find("panel/tpl"))

	slot3:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setText(findTF(slot2, "Image"), IndexConst.EquipSkinIndexNames[table.indexof(IndexConst.EquipSkinIndexTypes, slot3_2)])
			setImageSprite(slot2, slot0_1.greySprite)
			GetOrAddComponent(slot2, typeof(Button))
			onButton(slot0_1, slot2, function ()
				slot0_1.contextData.equipSkinIndex = IndexConst.ToggleBits(slot0_1.contextData.equipSkinIndex, slot1_1, IndexConst.EquipSkinIndexAll, slot3_2)

				slot0_1:updateEquipSkinIndex()
			end, SFX_UI_TAG)
		end
	end)
	slot3:align(#slot1_1)

	slot0_1.displayList[IndexConst.DisplayEquipSkinIndex] = slot3
end

slot0_0.updateEquipSkinIndex = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.displayList[IndexConst.DisplayEquipSkinIndex]
	slot2_1 = slot0_1.typeList[IndexConst.DisplayEquipSkinIndex]

	slot1:each(function (slot0, slot1)
		local slot4
		slot4 = findTF(slot1, "Image")

		setImageSprite(slot1, bit.band(slot0_1.contextData.equipSkinIndex, bit.lshift(1, slot2_1[slot0 + 1])) > 0 and slot0_1.yellowSprite or slot0_1.greySprite)
	end)
end

slot0_0.initEquipSkinTheme = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = {}

	_.each(IndexConst.EquipSkinThemeTypes, function (slot0)
		if string.find(IndexConst.StrAnd(slot0_1.contextData.display.equipSkinTheme, IndexConst.StrLShift("1", slot0)), "1") ~= nil then
			table.insert(slot1_1, slot0)
		end
	end)

	slot0_1.typeList[IndexConst.DisplayEquipSkinTheme] = slot1_1
	slot2 = slot0_1.displayTFs[IndexConst.DisplayEquipSkinTheme]
	slot3 = UIItemList.New(slot2:Find("bg/panel"), slot2:Find("bg/panel/tpl"))

	slot3:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setText(findTF(slot2, "Image"), IndexConst.EquipSkinThemeNames[table.indexof(IndexConst.EquipSkinThemeTypes, slot3_2)])
			setImageSprite(slot2, slot0_1.greySprite)
			GetOrAddComponent(slot2, typeof(Button))
			onButton(slot0_1, slot2, function ()
				slot0_1.contextData.equipSkinTheme = IndexConst.ToggleStr(slot0_1.contextData.equipSkinTheme, slot1_1, IndexConst.EquipSkinThemeAll, slot3_2)

				slot0_1:updateEquipSkinTheme()
			end, SFX_UI_TAG)
		end
	end)
	slot3:align(#slot1_1)

	slot0_1.displayList[IndexConst.DisplayEquipSkinTheme] = slot3
end

slot0_0.updateEquipSkinTheme = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.displayList[IndexConst.DisplayEquipSkinTheme]
	slot2_1 = slot0_1.typeList[IndexConst.DisplayEquipSkinTheme]

	slot1:each(function (slot0, slot1)
		local slot5
		slot5 = findTF(slot1, "Image")

		setImageSprite(slot1, string.find(IndexConst.StrAnd(slot0_1.contextData.equipSkinTheme, IndexConst.StrLShift("1", slot2_1[slot0 + 1])), "1") ~= nil and slot0_1.yellowSprite or slot0_1.greySprite)
	end)
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.panel))
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
