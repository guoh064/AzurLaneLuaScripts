local slot0_0
slot0_0 = class("BackYardDecorationFilterPanel", import("....base.BaseSubView"))
slot0_0.SORT_MODE = {
	BY_FUNC = 2,
	BY_CONFIG = 3,
	BY_DEFAULT = 1
}
slot0_0.SORT_TAG = {
	{
		{
			1,
			"default"
		},
		i18n("backyard_sort_tag_default")
	},
	{
		{
			2,
			"sortPriceFunc"
		},
		i18n("backyard_sort_tag_price")
	},
	{
		{
			3,
			"comfortable"
		},
		i18n("backyard_sort_tag_comfortable")
	},
	{
		{
			2,
			"sortSizeFunc"
		},
		i18n("backyard_sort_tag_size")
	}
}
slot0_0.ORDER_MODE_ASC = 1
slot0_0.ORDER_MODE_DASC = 2

slot0_0.getUIName = function(slot0)
	return "BackYardIndexUI"
end

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0_1, slot1, slot2, slot3)

	slot0_1.filterConfig = pg.backyard_theme_template
	slot0_1.sortData = slot0_0.SORT_TAG[1][1]
	slot0_1.sortTxt = slot0_0.SORT_TAG[1][2]
	slot0_1.filterData = _.select(slot0_1.filterConfig.all, function (slot0)
		return slot0_1.filterConfig[slot0].is_view == 1
	end)
	slot0_1.totalThemeCnt = #slot0_1.filterData
	slot0_1.themes = pg.furniture_data_template.get_id_list_by_themeId
end

slot0_0.OnLoaded = function(slot0)
	slot0.sortTpl = slot0._tf:Find("bg/sort_tpl")
	slot0.filterTpl = slot0._tf:Find("bg/filter_tpl")
	slot0.sortContainer = slot0._tf:Find("bg/frame/sorts/sort_container")
	slot0.filterContainer = slot0._tf:Find("bg/frame/filters/rect_view/conent/theme_panel")
	slot0.selectedAllBtn = slot0._tf:Find("bg/frame/filters/rect_view/conent/all_panel/sort_tpl")
	slot0.close = slot0._tf:Find("bg/close")

	setText(slot0._tf:Find("bg/frame/title"), i18n("indexsort_sort"))
	setText(slot0._tf:Find("bg/frame/title_filter"), i18n("indexsort_index"))
	setText(slot0.selectedAllBtn:Find("Text"), i18n("index_all"))
	setText(slot0._tf:Find("bg/frame/confirm_btn/Text"), i18n("word_ok"))
	setText(slot0._tf:Find("bg/title"), i18n("courtyard_label_filter"))
end

slot0_0.setFilterData = function(slot0, slot1)
	slot0.furnitures = slot1 or {}
end

slot0_0.GetFilterData = function(slot0)
	return slot0.furnitures
end

slot0_0.SetDorm = function(slot0, slot1)
	slot0.dorm = slot1
end

slot0_0.updateOrderMode = function(slot0, slot1)
	slot0.orderMode = slot1 or slot0_0.ORDER_MODE_ASC
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg/frame/confirm_btn"), function ()
		slot0_1:filter()
		slot0_1:Hide()

		if slot0_1.confirmFunc then
			slot0_1.confirmFunc()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._go, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.close, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	slot0_1:initSortPanel()
	slot0_1:initFilterPanel()
	triggerToggle(slot0_1.selectedAllBtn, true)
	triggerToggle(slot0_1.sortBtns[1], true)
end

slot0_0.initSortPanel = function(slot0_1)
	local slot6
	slot0_1.sortBtns = {}

	for slot4, slot5_1 in pairs(slot0_0.SORT_TAG) do
		slot6 = cloneTplTo(slot0_1.sortTpl, slot0_1.sortContainer)

		setText(slot6:Find("Text"), slot5_1[2])

		slot0_1.sortBtns[slot4] = slot6

		slot0_1:onSwitch(slot6, function (slot0)
			if slot0 then
				slot0_1.sortData = slot5_1[1]
				slot0_1.sortTxt = slot5_1[2]
			end
		end)
	end
end

slot0_0.onSwitch = function(slot0, slot1_1, slot2_1)
	onToggle(slot0, slot1_1, function (slot0)
		slot1_1:Find("Text"):GetComponent(typeof(Text)).color = slot0 and Color.New(1, 1, 1, 1) or Color.New(0.2235294, 0.227451, 0.2352941, 1)

		slot2_1(slot0)
	end, SFX_PANEL)
end

slot0_0.initFilterPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot8, slot9
	slot0_1.filterBtns = {}
	slot1 = Clone(slot0_1.filterConfig.all)

	table.sort(slot1, function (slot0, slot1)
		return slot0_1.filterConfig[slot0].order < slot0_1.filterConfig[slot1].order
	end)

	slot2 = 0

	for slot6, slot7_1 in ipairs(slot1) do
		slot8 = slot0_1.filterConfig[slot7_1]

		if slot8.is_view == 1 then
			slot9 = cloneTplTo(slot0_1.filterTpl, slot0_1.filterContainer)

			setText(slot9:Find("Text"), slot8.name)

			slot0_1.filterBtns[slot7_1] = slot9

			slot0_1:onSwitch(slot9, function (slot0)
				if slot0 then
					table.insert(slot0_1.filterData, slot7_1)
					triggerToggle(slot0_1.selectedAllBtn, slot0_1:isSelectedAll())
				else
					slot0_1.filterData = _.reject(slot0_1.filterData, function (slot0)
						return slot7_1 == slot0
					end)

					if slot0_1:isSelectedNone() then
						triggerToggle(slot0_1.selectedAllBtn, true)

						slot0_1.selectedAllBtn:Find("Text"):GetComponent(typeof(Text)).color = Color.New(1, 1, 1, 1)
					end
				end
			end)
			setActive(slot9:Find("line"), (slot2 + 1) % 4 ~= 0)
		end
	end

	slot0_1.otherTF = cloneTplTo(slot0_1.filterTpl, slot0_1.filterContainer)
	slot4 = slot0_1.otherTF

	setText(slot4:Find("Text"), i18n("backyard_filter_tag_other"))

	slot3 = slot0_1.otherTF
	slot0_1.otherTFToggle = slot3:GetComponent(typeof(Toggle))
	slot0_1.selectedOther = false

	slot0_1:onSwitch(slot0_1.otherTF, function (slot0)
		slot0_1.selectedOther = slot0

		if slot0 then
			triggerToggle(slot0_1.selectedAllBtn, slot0_1:isSelectedAll())
		elseif slot0_1:isSelectedNone() then
			triggerToggle(slot0_1.selectedAllBtn, true)

			slot0_1.selectedAllBtn:Find("Text"):GetComponent(typeof(Text)).color = Color.New(0.2235294, 0.227451, 0.2352941, 1)
		end
	end)
	onToggle(slot0_1, slot0_1.selectedAllBtn, function (slot0)
		if slot0_1:isSelectedNone() then
			return
		end

		if slot0 then
			_.each(slot0_1.filterData, function (slot0)
				triggerToggle(slot0_1.filterBtns[slot0], false)
			end)

			slot0_1.filterData = {}

			triggerToggle(slot0_1.otherTF, false)

			slot0_1.selectedOther = false
		end

		slot0_1.selectedAllBtn:Find("Text"):GetComponent(typeof(Text)).color = slot0 and Color.New(1, 1, 1, 1) or Color.New(0.2235294, 0.227451, 0.2352941, 1)
	end, SFX_PANEL)
end

slot0_0.isSelectedAll = function(slot0_1)
	return _.all(_.select(slot0_1.filterConfig.all, function (slot0)
		return slot0_1.filterConfig[slot0].is_view == 1
	end), function (slot0)
		return table.contains(slot0_1.filterData, slot0)
	end) and slot0_1.otherTFToggle.isOn == true or slot0_1:isSelectedNone()
end

slot0_0.isSelectedNone = function(slot0)
	return #slot0.filterData == 0 and slot0.otherTFToggle.isOn == false
end

slot0_0.filter = function(slot0_1)
	local slot2, slot7, slot1_1
	if table.getCount(slot0_1.furnitures) == 0 then
		return
	end

	slot1_1 = {}

	for slot5, slot6 in ipairs(slot0_1.filterData) do
		slot7 = slot0_1.themes[slot6] or {}

		for slot11, slot12 in ipairs(slot7) do
			table.insert(slot1_1, slot12)
		end
	end

	slot2 = function(slot0)
		local slot1, slot2, slot3
		slot1 = slot0.id
		slot2 = slot0:getConfig("themeId") == 0
		slot3 = slot0_1.selectedOther and slot2

		if #slot0_1.filterData == slot0_1.totalThemeCnt and slot2 then
			return false
		end

		if slot3 then
			return false
		end

		return not table.contains(slot1_1, slot1)
	end

	if #slot1_1 ~= 0 or not not slot0_1.selectedOther then
		for slot6 = #slot0_1.furnitures, 1, -1 do
			slot7 = slot0_1.furnitures[slot6].id

			if slot2(slot0_1.furnitures[slot6]) then
				table.remove(slot0_1.furnitures, slot6)
			end
		end
	end

	slot0_1:sort(slot0_1.furnitures)
end

slot0_0.SORT_BY_FUNC = function(slot0, slot1, slot2, slot3, slot4)
	if slot0[slot2](slot0) == slot1[slot2](slot1) then
		return slot4()
	elseif slot3 == slot0_0.ORDER_MODE_ASC then
		return slot0[slot2](slot0) < slot1[slot2](slot1)
	else
		return slot1[slot2](slot1) < slot0[slot2](slot0)
	end
end

slot0_0.SORT_BY_CONFIG = function(slot0, slot1, slot2, slot3, slot4)
	if slot0:getConfig(slot2) == slot1:getConfig(slot2) then
		return slot4()
	elseif slot3 == slot0_0.ORDER_MODE_ASC then
		return slot0:getConfig(slot2) < slot1:getConfig(slot2)
	else
		return slot1:getConfig(slot2) < slot0:getConfig(slot2)
	end
end

slot0_0.SortForDecorate = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot6_1
	slot3 = slot2[1]
	slot4 = slot2[2]
	slot5 = slot2[3]
	slot6_1 = slot2[4]
	slot7 = slot2[5]
	slot8 = slot2[6]

	slot0_0.SortByDefault1 = function(slot0, slot1)
		return slot0.id < slot1.id
	end

	slot0_0.SortByDefault2 = function(slot0, slot1)
		return slot1.id < slot0.id
	end

	slot9 = (slot8[slot0_1.configId] or 0) == slot0_1.count and 1 or 0
	slot10 = (slot8[slot1_1.configId] or 0) == slot1_1.count and 1 or 0

	if slot9 == slot10 then
		if slot3 == slot0_0.SORT_MODE.BY_DEFAULT then
			return slot0_0["SortByDefault" .. slot6_1](slot0_1, slot1_1)
		elseif slot3 == slot0_0.SORT_MODE.BY_FUNC then
			return slot0_0.SORT_BY_FUNC(slot0_1, slot1_1, slot4, slot6_1, function ()
				return slot0_0["SortByDefault" .. slot6_1](slot0_1, slot1_1)
			end)
		elseif slot3 == slot0_0.SORT_MODE.BY_CONFIG then
			return slot0_0.SORT_BY_CONFIG(slot0_1, slot1_1, slot4, slot6_1, function ()
				return slot0_0["SortByDefault" .. slot6_1](slot0_1, slot1_1)
			end)
		end
	else
		return slot10 < slot9
	end
end

slot0_0.sort = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1:GetConfigIdAndCntMapInAllFloor(slot0_1.dorm)

	table.sort(slot1, function (slot0, slot1)
		return slot0_0.SortForDecorate(slot0, slot1, {
			slot0_1.sortData[1],
			slot0_1.sortData[2],
			slot0_1.dorm,
			slot0_1.orderMode,
			{},
			slot2_1
		})
	end)

	slot0_1.furnitures = slot1
end

slot0_0.GetConfigIdAndCntMapInAllFloor = function(slot0, slot1)
	local slot2, slot3, slot9
	slot2 = {}

	for slot6, slot7 in pairs(slot1:GetThemeList()) do
		for slot11, slot12 in pairs(slot7:GetAllFurniture()) do
			slot2[slot11] = slot12
		end
	end

	slot3 = {}

	for slot7, slot8 in pairs(slot2) do
		slot9 = slot8.configId

		if not slot3[slot9] then
			slot3[slot9] = 0
		end

		slot3[slot9] = slot3[slot9] + 1
	end

	return slot3
end

slot0_0.Sort = function(slot0)
	slot0:sort(slot0.furnitures)
end

slot0_0.Show = function(slot0)
	setActive(slot0._go, true)
end

slot0_0.Hide = function(slot0)
	setActive(slot0._go, false)

	if slot0.onHideFunc then
		slot0.onHideFunc()
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
