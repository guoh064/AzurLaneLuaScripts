local slot8, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("CommanderIndexPage", import("...base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot0_0.NATION_OTHER = -1
slot3_0 = {
	Nation.US,
	Nation.EN,
	Nation.JP,
	Nation.DE,
	Nation.CN,
	Nation.SN,
	Nation.FF,
	Nation.MNF
}
slot4_0 = {
	sort = {
		{
			i18n("word_achieved_item"),
			"id"
		},
		{
			i18n("word_level"),
			"Level"
		},
		{
			i18n("word_rarity"),
			"Rarity"
		}
	},
	nation = {},
	rarity = {
		{
			i18n("word_ssr"),
			5
		},
		{
			i18n("word_sr"),
			4
		},
		{
			i18n("word_r"),
			3
		}
	}
}
slot8 = "commandercat_label_custom_name"
slot4_0.name = {
	{
		i18n("commandercat_label_raw_name"),
		slot1_0
	},
	{
		i18n(slot8),
		slot2_0
	}
}

for slot8, slot9 in ipairs(slot3_0) do
	table.insert(slot4_0.nation, slot9)
end

table.insert(slot4_0.nation, slot0_0.NATION_OTHER)

slot0_0.IsOtherNation = function(slot0)
	if not slot0_0.displayNations then
		slot0_0.displayNations = {}

		for slot4, slot5 in ipairs(slot3_0) do
			slot0_0.displayNations[slot5] = true
		end
	end

	return slot0_0.displayNations[slot0] ~= true
end

slot0_0.getUIName = function(slot0)
	return "CommanderIndexUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.sortPanel = slot0._tf:Find("frame/frame/frame/sort_panel/content")
	slot0.nationPanel = slot0._tf:Find("frame/frame/frame/nation_panel/content")
	slot0.rarityPanel = slot0._tf:Find("frame/frame/frame/rarity_panel/content")
	slot0.namePanel = slot0._tf:Find("frame/frame/frame/name_panel/content")
	slot0.sortTpl = slot0.sortPanel:Find("tpl")
	slot0.nationTpl = slot0.nationPanel:Find("tpl")
	slot0.rarityTpl = slot0.rarityPanel:Find("tpl")
	slot0.nameTpl = slot0.namePanel:Find("tpl")
	slot0.cancelBtn = slot0._tf:Find("frame/frame/cancel_btn")
	slot0.confirmBtn = slot0._tf:Find("frame/frame/confirm_btn")
	slot0.closeBtn = slot0._tf:Find("frame/close_btn")

	setText(slot0._tf:Find("frame/frame/frame/sort_panel/title/Text"), i18n("indexsort_sort"))
	setText(slot0._tf:Find("frame/frame/frame/nation_panel/title/Text"), i18n("indexsort_camp"))
	setText(slot0._tf:Find("frame/frame/frame/rarity_panel/title/Text"), i18n("indexsort_rarity"))
	setText(slot0._tf:Find("frame/frame/frame/name_panel/title/Text"), i18n("commandercat_label_display_name"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1.data.displayCustomName = slot0_1.displayName == slot2_0

		slot0_1:emit(CommanderCatDockPage.ON_SORT, slot0_1.data.displayCustomName)
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.nationAllBtn = cloneTplTo(slot0_1.nationTpl, slot0_1.nationPanel)

	setText(slot0_1.nationAllBtn:Find("Text"), i18n("index_all"))
	onToggle(slot0_1, slot0_1.nationAllBtn, function (slot0)
		if slot0 then
			for slot4, slot5 in pairs(slot0_1.nationToggles) do
				triggerToggle(slot5, false)
			end

			slot0_1.data.nationData = {}
		end

		setToggleEnabled(slot0_1.nationAllBtn, not slot0)
	end, SFX_PANEL)

	slot0_1.rarityAllBtn = cloneTplTo(slot0_1.rarityTpl, slot0_1.rarityPanel)

	setText(slot0_1.rarityAllBtn:Find("Text"), i18n("index_all"))
	onToggle(slot0_1, slot0_1.rarityAllBtn, function (slot0)
		if slot0 then
			for slot4, slot5 in pairs(slot0_1.rarityToggles) do
				triggerToggle(slot5, false)
			end

			slot0_1.data.rarityData = {}
		end

		setToggleEnabled(slot0_1.rarityAllBtn, not slot0)
	end, SFX_PANEL)
	slot0_1:Reset()
	slot0_1:InitSort()
	slot0_1:InitNation()
	slot0_1:InitRarity()
	slot0_1:InitDisplayName()
end

slot0_0.InitSort = function(slot0_1)
	local slot6
	slot0_1.sortToggles = {}

	for slot4, slot5_1 in ipairs(slot4_0.sort) do
		slot6 = cloneTplTo(slot0_1.sortTpl, slot0_1.sortPanel)

		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1.data.sortData = slot5_1[2]
			end
		end, SFX_PANEL)
		setText(slot6:Find("Text"), slot5_1[1])

		slot0_1.sortToggles[slot5_1[2]] = slot6
	end
end

slot0_0.InitNation = function(slot0_1)
	local slot6
	slot0_1.nationToggles = {}

	for slot4, slot5_1 in pairs(slot4_0.nation) do
		slot6 = cloneTplTo(slot0_1.nationTpl, slot0_1.nationPanel)

		onToggle(slot0_1, slot6, function (slot0)
			local slot1
			if slot0 then
				if #slot0_1.data.nationData == 0 then
					triggerToggle(slot0_1.nationAllBtn, false)
				end

				table.insert(slot0_1.data.nationData, slot5_1)

				if #slot0_1.data.nationData == #slot4_0.nation then
					triggerToggle(slot0_1.nationAllBtn, true)
				end
			elseif #slot0_1.data.nationData > 0 then
				slot1 = table.indexof(slot0_1.data.nationData, slot5_1)

				if slot1 then
					table.remove(slot0_1.data.nationData, slot1)

					if #slot0_1.data.nationData == 0 then
						triggerToggle(slot0_1.nationAllBtn, true)
					end
				end
			end
		end, SFX_PANEL)
		setText(slot6:Find("Text"), slot0_1:Nation2Name(slot5_1))

		slot0_1.nationToggles[slot5_1] = slot6
	end
end

slot0_0.Nation2Name = function(slot0, slot1)
	if slot1 == slot0_0.NATION_OTHER then
		return i18n("index_other")
	else
		return Nation.Nation2Name(slot1)
	end
end

slot0_0.InitRarity = function(slot0_1)
	local slot6
	slot0_1.rarityToggles = {}

	for slot4, slot5_1 in pairs(slot4_0.rarity) do
		slot6 = cloneTplTo(slot0_1.rarityTpl, slot0_1.rarityPanel)

		onToggle(slot0_1, slot6, function (slot0)
			local slot1
			if slot0 then
				if #slot0_1.data.rarityData == 0 then
					triggerToggle(slot0_1.rarityAllBtn, false)
				end

				table.insert(slot0_1.data.rarityData, slot5_1[2])

				if #slot0_1.data.rarityData == #slot4_0.rarity then
					triggerToggle(slot0_1.rarityAllBtn, true)
				end
			elseif #slot0_1.data.rarityData > 0 then
				slot1 = table.indexof(slot0_1.data.rarityData, slot5_1[2])

				if slot1 then
					table.remove(slot0_1.data.rarityData, slot1)

					if #slot0_1.data.rarityData == 0 then
						triggerToggle(slot0_1.rarityAllBtn, true)
					end
				end
			end
		end, SFX_PANEL)
		setText(slot6:Find("Text"), slot5_1[1])

		slot0_1.rarityToggles[slot5_1[2]] = slot6
	end
end

slot0_0.InitDisplayName = function(slot0_1)
	local slot6
	slot0_1.nameToggles = {}

	for slot4, slot5_1 in ipairs(slot4_0.name) do
		slot6 = cloneTplTo(slot0_1.nameTpl, slot0_1.namePanel)

		setText(slot6:Find("Text"), slot5_1[1])
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1.displayName = slot5_1[2]
			end
		end, SFX_PANEL)

		slot0_1.nameToggles[slot5_1[2]] = slot6
	end
end

slot0_0.Show = function(slot0, slot1)
	setActive(slot0._tf, true)
	slot0:UpdateSelected(slot1)
	setParent(slot0._tf, pg.UIMgr.GetInstance().OverlayMain)
end

slot0_0.UpdateSelected = function(slot0, slot1)
	local slot3, slot4
	triggerToggle(slot0.sortToggles[slot1.sortData or "Level"], true)

	slot3 = slot1.nationData
	slot3 = slot3 or {}

	if #slot3 > 0 then
		for slot7, slot8 in pairs(slot3) do
			triggerToggle(slot0.nationToggles[slot8], true)
		end
	else
		triggerToggle(slot0.nationAllBtn, true)
	end

	slot4 = slot1.rarityData
	slot4 = slot4 or {}

	if #slot4 > 0 then
		for slot8, slot9 in pairs(slot4) do
			triggerToggle(slot0.rarityToggles[slot9], true)
		end
	else
		triggerToggle(slot0.rarityAllBtn, true)
	end

	triggerToggle(slot0.nameToggles[defaultValue(slot1.displayCustomName, true) and slot2_0 or slot1_0], true)
end

slot0_0.Reset = function(slot0)
	slot0.data = {
		displayCustomName = true,
		sortData = "Level",
		nationData = {},
		rarityData = {}
	}
end

slot0_0.Hide = function(slot0)
	setActive(slot0._tf, false)
	slot0:Reset()
	setParent(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.displayNations = nil
end

return slot0_0
