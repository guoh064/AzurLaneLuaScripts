local slot0, slot1_0
slot0 = class("CommanderIndexPanel", import("..base.BasePanel"))
slot1_0 = {
	sort = {
		{
			i18n("word_default"),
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
	nation = {
		Nation.US,
		Nation.EN,
		Nation.JP,
		Nation.DE,
		Nation.CN,
		Nation.SN,
		Nation.FF,
		Nation.MNF
	},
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

slot0.init = function(slot0)
	slot0.inited = false

	slot0:resetData()

	slot0.sortPanel = slot0:findTF("frame/frame/frame/sort_panel")
	slot0.tpl = slot0:findTF("tpl", slot0.sortPanel)
	slot0.nationPanel = slot0:findTF("frame/frame/frame/nation_panel")
	slot0.nationAllBtn = slot0:findTF("all_btn", slot0.nationPanel)
	slot0.rarityPanel = slot0:findTF("frame/frame/frame/rarity_panel")
	slot0.rarityAllBtn = slot0:findTF("content/all", slot0.rarityPanel)
	slot0.cancelBtn = slot0:findTF("frame/frame/cancel_btn")
	slot0.confirmBtn = slot0:findTF("frame/frame/confirm_btn")
	slot0.closeBtn = slot0:findTF("frame/close_btn")
end

slot0.setOverlay = function(slot0)
	setParent(slot0._tf, pg.UIMgr.GetInstance().OverlayMain, true)

	slot1 = slot0._tf.localPosition
	slot0._tf.localPosition = Vector3(slot1.x, slot1.y, 0)
end

slot0.setMainLay = function(slot0)
	setParent(slot0._tf, slot0.parent._tf, true)
end

slot0.initToggle = function(slot0)
	slot0:initSort()
	slot0:initNation()
	slot0:initRarity()
end

slot0.initSort = function(slot0_1)
	local slot6
	slot0_1.sortToggles = {}

	for slot4, slot5_1 in ipairs(slot1_0.sort) do
		slot6 = cloneTplTo(slot0_1.tpl, slot0_1.sortPanel:Find("content"))

		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1.data.sortData = slot5_1[2]
			end
		end, SFX_PANEL)
		setText(slot6:Find("Text"), slot5_1[1])

		slot0_1.sortToggles[slot5_1[2]] = slot6
	end
end

slot0.initNation = function(slot0_1)
	local slot4, slot6, slot5_1
	slot0_1.nationToggles = {}

	slot4 = function(slot0)
		if slot0 then
			for slot4, slot5 in pairs(slot0_1.nationToggles) do
				triggerToggle(slot5, false)
			end

			slot0_1.data.nationData = {}
		end

		setToggleEnabled(slot0_1.nationAllBtn, not slot0)
	end

	slot5_1 = SFX_PANEL

	onToggle(slot0_1, slot0_1.nationAllBtn, slot4, slot5_1)

	for slot4, slot5_1 in pairs(slot1_0.nation) do
		slot6 = cloneTplTo(slot0_1.nationAllBtn, slot0_1.nationPanel:Find("content"))

		onToggle(slot0_1, slot6, function (slot0)
			local slot1
			if slot0 then
				if #slot0_1.data.nationData == 0 then
					triggerToggle(slot0_1.nationAllBtn, false)
				end

				table.insert(slot0_1.data.nationData, slot5_1)

				if #slot0_1.data.nationData == #slot1_0.nation then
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
		setText(slot6:Find("Text"), Nation.Nation2Name(slot5_1))

		slot0_1.nationToggles[slot5_1] = slot6
	end
end

slot0.initRarity = function(slot0_1)
	local slot4, slot6, slot5_1
	slot0_1.rarityToggles = {}

	slot4 = function(slot0)
		if slot0 then
			for slot4, slot5 in pairs(slot0_1.rarityToggles) do
				triggerToggle(slot5, false)
			end

			slot0_1.data.rarityData = {}
		end

		setToggleEnabled(slot0_1.rarityAllBtn, not slot0)
	end

	slot5_1 = SFX_PANEL

	onToggle(slot0_1, slot0_1.rarityAllBtn, slot4, slot5_1)

	for slot4, slot5_1 in pairs(slot1_0.rarity) do
		slot6 = cloneTplTo(slot0_1.rarityAllBtn, slot0_1.rarityPanel:Find("content"))

		onToggle(slot0_1, slot6, function (slot0)
			local slot1
			if slot0 then
				if #slot0_1.data.rarityData == 0 then
					triggerToggle(slot0_1.rarityAllBtn, false)
				end

				table.insert(slot0_1.data.rarityData, slot5_1[2])

				if #slot0_1.data.rarityData == #slot1_0.rarity then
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

slot0.show = function(slot0, slot1)
	setActive(slot0._tf, true)

	if not slot0.inited then
		slot0:initToggle()

		slot0.inited = true
	end

	slot0:updateSelected(slot1)
end

slot0.updateSelected = function(slot0, slot1)
	local slot3, slot4
	triggerToggle(slot0.sortToggles[slot1.sortData or "id"], true)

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
end

slot0.resetData = function(slot0)
	slot0.data = {
		sortData = "id",
		nationData = {},
		rarityData = {}
	}
end

slot0.hide = function(slot0)
	setActive(slot0._tf, false)
	slot0:resetData()
end

slot0.clear = function(slot0)
end

return slot0
