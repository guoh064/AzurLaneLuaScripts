local slot1, slot0_0
slot0_0 = class("EducateScheduleFilterLayer", import(".base.EducateBaseUI"))

slot1 = function(slot0)
	slot1 = Clone(slot0)

	table.remove(slot1, 1)

	return slot1
end

slot0_0.FILTER_CONFIG = {
	{
		tag = "typeIndex",
		dropdown = false,
		title = i18n("child_filter_type1"),
		options = slot1(EducatePlanIndexConst.TypeIndexs),
		names = slot1(EducatePlanIndexConst.TypeNames),
		default = EducatePlanIndexConst.TypeAll
	},
	{
		dropdown = true,
		title = i18n("child_filter_type2"),
		options = {
			EducatePlanIndexConst.AwardResIndexs,
			EducatePlanIndexConst.AwardNatureIndexs,
			EducatePlanIndexConst.AwardAttr1Indexs,
			EducatePlanIndexConst.AwardAttr2Indexs
		},
		names = {
			EducatePlanIndexConst.AwardResNames,
			EducatePlanIndexConst.AwardNatureNames,
			EducatePlanIndexConst.AwardAttr1Names,
			EducatePlanIndexConst.AwardAttr2Names
		},
		tags = {
			"awardResIndex",
			"awardNatureIndex",
			"awardAttr1Index",
			"awardAttr2Index"
		},
		defaults = {
			EducatePlanIndexConst.AwardResAll,
			EducatePlanIndexConst.AwardNatureAll,
			EducatePlanIndexConst.AwardAttr1All,
			EducatePlanIndexConst.AwardAttr2All
		}
	},
	{
		tag = "costIndex",
		dropdown = false,
		title = i18n("child_filter_type3"),
		options = slot1(EducatePlanIndexConst.CostIndexs),
		names = slot1(EducatePlanIndexConst.CostNames),
		default = EducatePlanIndexConst.CostAll
	}
}

slot0_0.getUIName = function(slot0)
	return "EducateScheduleIndexUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")

	setText(slot0_1.windowTF:Find("top/title"), i18n("child_filter_title"))

	slot0_1.filterContainer = slot0_1.windowTF:Find("frame/filter_content")
	slot0_1.filterTpl = slot0_1._tf:Find("anim_root/filter_tpl")
	slot0_1.itemTpl = slot0_1._tf:Find("anim_root/item_tpl")

	setActive(slot0_1.filterTpl, false)
	setActive(slot0_1.itemTpl, false)

	slot0_1.dropdownPanel = slot0_1._tf:Find("anim_root/dropdown_panel")
	slot0_1.dropdownUIList = UIItemList.New(slot0_1.dropdownPanel:Find("dropdown/list"), slot0_1.dropdownPanel:Find("dropdown/list/tpl"))

	setActive(slot0_1.dropdownPanel, false)
	setText(slot0_1.windowTF:Find("sure_btn/Text"), i18n("word_ok"))
	setText(slot0_1.windowTF:Find("reset_btn/Text"), i18n("word_reset"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.windowTF:Find("sure_btn"), function ()
		if slot0_1.contextData.callback then
			slot0_1.contextData.callback(slot0_1.contextData.indexDatas)

			slot0_1.contextData.callback = nil
		end

		slot0_1:_close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.windowTF:Find("reset_btn"), function ()
		slot0_1.contextData.indexDatas = nil

		removeAllChildren(slot0_1.filterContainer)
		slot0_1:initFilters()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.dropdownPanel, function ()
		slot0_1:closeDropdownPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("anim_root/bg"), function ()
		slot0_1:_close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.windowTF:Find("top/close_btn"), function ()
		slot0_1:_close()
	end, SFX_PANEL)
	slot0_1:initDropdownPanel()
	slot0_1:initFilters()
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 1
	})
end

slot0_0.initDropdownPanel = function(slot0_1)
	local slot1
	slot1 = slot0_1.dropdownUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot5_2, slot6_2, slot7_2
			slot3 = slot1 + 1 + 1
			slot5_2 = slot0_1.dropdownCfg.options[slot0_1.dropdownCfgIndex][slot3]
			slot6_2 = slot0_1.dropdownCfg.tags[slot0_1.dropdownCfgIndex]
			slot7_2 = slot0_1.dropdownCfg.defaults[slot0_1.dropdownCfgIndex]

			setActive(slot2:Find("line"), slot3 ~= #slot0_1.dropdownCfg.options[slot0_1.dropdownCfgIndex])
			setText(slot2:Find("Text"), slot0_1.dropdownCfg.names[slot0_1.dropdownCfgIndex][slot3])
			onButton(slot0_1, slot2, function ()
				if slot0_1.contextData.indexDatas[slot6_2] == slot5_2 then
					slot0_1.contextData.indexDatas[slot6_2] = slot7_2
				else
					slot0_1.contextData.indexDatas[slot6_2] = slot5_2
				end

				slot0_1:closeDropdownPanel()
				slot0_1.uiList[slot0_1.updateListIndex]:align(#slot0_1.dropdownCfg.options)
			end, SFX_PANEL)
		end
	end)
end

slot0_0.initFilters = function(slot0)
	local slot6
	slot0.contextData.indexDatas = slot0.contextData.indexDatas or {}
	slot0.uiList = {}

	for slot4, slot5 in ipairs(slot0_0.FILTER_CONFIG) do
		slot6 = cloneTplTo(slot0.filterTpl, slot0.filterContainer)

		setText(slot6:Find("title/title"), slot5.title)

		if not slot5.dropdown then
			slot0:initNormal(slot4, slot5, slot6)
		else
			slot0:initDropdown(slot4, slot5, slot6)
		end
	end
end

slot0_0.initNormal = function(slot0_1, slot1, slot2_1, slot3)
	local slot5_1
	slot5_1 = UIItemList.New(slot3:Find("content/container"), slot0_1.itemTpl)

	slot5_1:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventInit then
			local slot5_2
			slot3 = slot1 + 1
			slot5_2 = slot2_1.options[slot3]

			setText(slot2:Find("Text"), slot2_1.names[slot3])
			setActive(slot2:Find("line"), slot3 ~= #slot2_1.names)
			setActive(slot2:Find("arrow"), false)

			if not slot0_1.contextData.indexDatas[slot2_1.tag] then
				slot0_1.contextData.indexDatas[slot2_1.tag] = slot2_1.default
			end

			onButton(slot0_1, slot2, function ()
				if slot0_1.contextData.indexDatas[slot2_1.tag] == slot2_1.default then
					slot0_1.contextData.indexDatas[slot2_1.tag] = slot5_2
				else
					slot0_1.contextData.indexDatas[slot2_1.tag] = bit.bxor(slot0_1.contextData.indexDatas[slot2_1.tag], slot5_2)
				end

				if slot0_1.contextData.indexDatas[slot2_1.tag] == 0 then
					slot0_1.contextData.indexDatas[slot2_1.tag] = slot2_1.default
				end

				slot5_1:align(#slot2_1.options)
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot5 = nil
			slot5 = (slot0_1.contextData.indexDatas[slot2_1.tag] ~= slot2_1.default or false) and bit.band(slot0_1.contextData.indexDatas[slot2_1.tag], slot2_1.options[slot1 + 1]) > 0

			setActive(slot2:Find("selected"), slot5)
			setTextColor(slot2:Find("Text"), slot5 and Color.white or Color.NewHex("393a3c"))
		end
	end)
	slot5_1:align(#slot2_1.options)

	slot0_1.uiList[slot1] = slot5_1
end

slot0_0.initDropdown = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot5
	slot5 = UIItemList.New(slot3:Find("content/container"), slot0_1.itemTpl)

	slot5:make(function (slot0, slot1, slot2_2)
		local slot3, slot4, slot5, slot6, slot7
		if slot0 == UIItemList.EventInit then
			local slot3_2
			slot3_2 = slot1 + 1
			slot4 = slot2_1.tags[slot3_2]
			slot5 = slot2_1.defaults[slot3_2]

			setActive(slot2_2:Find("line"), slot3_2 ~= #slot2_1.tags)
			setActive(slot2_2:Find("arrow"), true)

			if not slot0_1.contextData.indexDatas[slot4] then
				slot0_1.contextData.indexDatas[slot4] = slot5
			end

			onButton(slot0_1, slot2_2, function ()
				slot0_1.dropdownCfg = slot2_1
				slot0_1.dropdownCfgIndex = slot3_2
				slot0_1.updateListIndex = slot1_1

				slot0_1:showDropdownPanel(slot0_1._tf:InverseTransformPoint(slot2_2.position))
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot4 = slot2_1.tags[slot3]
			slot6 = ""
			slot7 = true

			if slot0_1.contextData.indexDatas[slot4] == slot2_1.defaults[slot3] then
				slot7 = false
				slot6 = slot2_1.names[slot3][1]
			else
				for slot12, slot13 in ipairs(slot2_1.options[slot3]) do
					if slot0_1.contextData.indexDatas[slot4] == slot13 then
						slot6 = slot2_1.names[slot3][slot12]

						break
					end
				end
			end

			setText(slot2_2:Find("Text"), slot6)
			setActive(slot2_2:Find("selected"), slot7)
			setTextColor(slot2_2:Find("Text"), slot7 and Color.white or Color.NewHex("393a3c"))
			setImageColor(slot2_2:Find("arrow"), slot7 and Color.white or Color.NewHex("393a3c"))
		end
	end)
	slot5:align(#slot2_1.options)

	slot0_1.uiList[slot1_1] = slot5
end

slot0_0.showDropdownPanel = function(slot0, slot1)
	setAnchoredPosition(slot0.dropdownPanel:Find("dropdown"), slot1)
	setActive(slot0.dropdownPanel, true)
	slot0.dropdownUIList:align(#slot0.dropdownCfg.options[slot0.dropdownCfgIndex] - 1)
end

slot0_0.closeDropdownPanel = function(slot0)
	setActive(slot0.dropdownPanel, false)
end

slot0_0._close = function(slot0)
	slot0.anim:Play("anim_educate_scheduleindex_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
