local slot0_0
slot0_0 = class("IslandActivitySpecialOrderPage", import("Mod.Island.View.page.activity.IslandBaseActivityPage"))

slot0_0.OnDataSetting = function(slot0)
end

slot0_0.getTabTipMapList = function(slot0)
	return {
		{
			"island_spoperation_btn_2509_1",
			"island_spoperation_tip_2509_3"
		},
		{
			"island_spoperation_btn_2509_2",
			"island_spoperation_tip_2509_2"
		},
		{
			"island_spoperation_btn_2509_3",
			"island_spoperation_tip_2509_1"
		}
	}
end

slot0_0.getItemTipPrefix = function(slot0)
	return "island_spoperation_item_2509_"
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = slot0_1:getTabTipMapList()

	UIItemList.StaticAlign(slot0_1.rtTabs, slot0_1.rtTabTpl, #slot1_1, function (slot0, slot1_2, slot2)
		local slot3
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3, slot4_2 = unpack(slot1_1[slot1_2])

			setText(slot2:Find("on/Text"), i18n(slot3))
			setText(slot2:Find("off/Text"), i18n(slot3))
			setActive(slot2:Find("line"), slot1_2 < #slot1_1)
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.index = slot1_2

					eachChild(slot0_1.rtPages, function (slot0, slot1)
						setActive(slot0, slot1_2 == slot1 + 1)
					end)
					setText(slot0_1.rtTitle:Find("Text"), i18n(slot4_2))
					eachChild(slot0_1.rtPages:GetChild(slot1_2 - 1):Find("content"), function (slot0, slot1_4)
						local slot3, slot2_4
						slot2_4 = slot0:Find("tpl")
						slot3 = {}

						if slot1_4 > 0 then
							table.insert(slot3, function (slot0)
								setCanvasGroupAlpha(slot2_4, 0)
								LeanTween.delayedCall(slot1_4 * 0.08, System.Action(slot0))
							end)
						end

						seriesAsync(slot3, function ()
							if slot0_1._state == slot0_0.STATES.DESTROY then
								return
							end

							quickPlayAnimation(slot2_4, "Anim_IslandActivitySpecialOrderPageTPl_in")
						end)
					end)
				end
			end, SFX_PANEL)

			if slot1_2 == 1 then
				triggerToggle(slot2, true)
			end
		end
	end)

	slot3 = slot0_1.rtTitle

	setText(slot3:Find("level/Text"), i18n("island_spoperation_level_2509_1"))

	slot3 = slot0_1.rtPages

	eachChild(slot3:Find("page_2/content"), function (slot0, slot1)
		setText(slot0:Find("tpl/name"), i18n(slot0_1:getItemTipPrefix() .. slot1 + 1))
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
end

slot0_0.OnShowFlush = function(slot0)
	quickPlayAnimation(slot0._tf, "Anim_IslandActivitySpecialOrderPage_in")
	triggerToggle(slot0.rtTabs:GetChild((slot0.index or 1) - 1), true)
end

return slot0_0
