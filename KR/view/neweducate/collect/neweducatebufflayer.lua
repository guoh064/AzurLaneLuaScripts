local slot0, slot1_0, slot2_0
slot0 = class("NewEducateBuffLayer", import("view.base.BaseUI"))
slot1_0 = {
	[NewEducateBuff.TYPE.TAROT] = i18n("child2_collect_tarot_progress"),
	[NewEducateBuff.TYPE.ENTRY] = i18n("child2_collect_entry_progress"),
	[NewEducateBuff.TYPE.TALENT] = i18n("child2_collect_talent_progress")
}
slot2_0 = {
	[NewEducateBuff.TYPE.TAROT] = i18n("child2_collect_tarot"),
	[NewEducateBuff.TYPE.ENTRY] = i18n("child2_collect_entry"),
	[NewEducateBuff.TYPE.TALENT] = i18n("child2_collect_talent")
}

slot0.getUIName = function(slot0)
	return "NewEducateBuffUI"
end

slot0.getGroupName = function(slot0)
	return "NewEducateBaseUI"
end

slot0.init = function(slot0)
	slot0.windowTF = slot0._tf:Find("window")
	slot0.nextBtn = slot0.windowTF:Find("next_btn")
	slot0.lastBtn = slot0.windowTF:Find("last_btn")
	slot0.togglesTF = slot0.windowTF:Find("toggles")
	slot1 = slot0.windowTF:Find("pages")
	slot0.pageTFs = {
		[NewEducateBuff.TYPE.TAROT] = slot1:Find(tostring(NewEducateBuff.TYPE.TAROT)),
		[NewEducateBuff.TYPE.ENTRY] = slot1:Find(tostring(NewEducateBuff.TYPE.ENTRY)),
		[NewEducateBuff.TYPE.TALENT] = slot1:Find(tostring(NewEducateBuff.TYPE.TALENT))
	}
	slot0.boxsTF = slot0._tf:Find("detail_boxs")
	slot0.animCom = slot0._tf:Find("window"):GetComponent(typeof(Animation))
end

slot0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 2
	})
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	eachChild(slot0_1.togglesTF, function (slot0_2)
		setText(slot0_2:Find("name"), slot2_0[tonumber(slot0_2.name)])
		onButton(slot0_1, slot0_2, function ()
			slot0_1.animCom:Play("anim_NewEducateBuffUI_left_click")
			slot0_1:SwtichView(tonumber(slot0_2.name))
		end, SFX_PANEL)
	end)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1.curPageIdx = slot0_1.curPageIdx + 1

		slot0_1.animCom:Play("anim_NewEducateBuffUI_left_click")
		slot0_1:UpdatePage()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.lastBtn, function ()
		slot0_1.curPageIdx = slot0_1.curPageIdx - 1

		slot0_1.animCom:Play("anim_NewEducateBuffUI_left_click")
		slot0_1:UpdatePage()
	end, SFX_PANEL)
	eachChild(slot0_1.boxsTF, function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			setActive(slot0_2, false)
		end, SFX_PANEL)
	end)
	slot0_1:InitData()
	slot0_1:UpdateToggles()
	slot0_1:SwtichView(tonumber(slot0_1.togglesTF:GetChild(0).name))
end

slot0.InitData = function(slot0)
	local slot3
	slot0.config = pg.child2_benefit_list
	slot0.allIdMap = {
		[NewEducateBuff.TYPE.TAROT] = slot0.contextData.permanentData:GetAllTarotIds(),
		[NewEducateBuff.TYPE.ENTRY] = slot0.contextData.permanentData:GetAllEntryIds(),
		[NewEducateBuff.TYPE.TALENT] = slot0.contextData.permanentData:GetAllTalentIds()
	}
	slot3 = slot0.contextData.permanentData
	slot4 = slot3
	slot0.unlockIdMap = {
		[NewEducateBuff.TYPE.TAROT] = slot0.contextData.permanentData:GetActivatedTarotIds(),
		[NewEducateBuff.TYPE.ENTRY] = slot0.contextData.permanentData:GetActivatedEntryIds(),
		[NewEducateBuff.TYPE.TALENT] = slot3.GetActivatedTalentIds(slot4)
	}
	slot0.pageAllCntMap = {}

	for slot4, slot5 in pairs(slot0.allIdMap) do
		slot0.pageAllCntMap[slot4] = math.ceil(#slot5 / slot0.pageTFs[slot4]:Find("content").childCount)
	end
end

slot0.UpdateToggles = function(slot0_1)
	eachChild(slot0_1.togglesTF, function (slot0)
		local slot1
		slot1 = tonumber(slot0.name)

		setText(slot0:Find("value"), #slot0_1.unlockIdMap[slot1] .. "/" .. #slot0_1.allIdMap[slot1])
	end)

	for slot4, slot5 in pairs(slot0_1.pageTFs) do
		setText(slot5:Find("progress/Text"), slot1_0[slot4])
		setText(slot5:Find("progress/cur"), #slot0_1.unlockIdMap[slot4])
		setText(slot5:Find("progress/all"), "/" .. #slot0_1.allIdMap[slot4])
	end
end

slot0.SwtichView = function(slot0, slot1_1)
	local slot3
	if not slot0.curType or slot0.curType ~= slot1_1 then
		slot0.curType = slot1_1

		slot0:UpdateView()
	end

	eachChild(slot0.togglesTF, function (slot0)
		setActive(slot0:Find("sel"), tonumber(slot0.name) == slot1_1)
	end)

	slot3 = slot0.windowTF

	eachChild(slot3:Find("pages"), function (slot0)
		setActive(slot0, tonumber(slot0.name) == slot1_1)
	end)
end

slot0.UpdateView = function(slot0)
	if slot0.reverse then
		slot0.reverse = nil
		slot0.curPageIdx = slot0.pageAllCntMap[slot0.curType]
	else
		slot0.curPageIdx = 1
	end

	slot0:UpdatePage()
end

slot0.GetNextType = function(slot0)
	return switch(slot0.curType, {
		[NewEducateBuff.TYPE.TAROT] = function ()
			return NewEducateBuff.TYPE.ENTRY
		end,
		[NewEducateBuff.TYPE.ENTRY] = function ()
			return NewEducateBuff.TYPE.TALENT
		end,
		[NewEducateBuff.TYPE.TALENT] = function ()
			return nil
		end
	})
end

slot0.GetLastType = function(slot0)
	return switch(slot0.curType, {
		[NewEducateBuff.TYPE.TAROT] = function ()
			return nil
		end,
		[NewEducateBuff.TYPE.ENTRY] = function ()
			return NewEducateBuff.TYPE.TAROT
		end,
		[NewEducateBuff.TYPE.TALENT] = function ()
			return NewEducateBuff.TYPE.ENTRY
		end
	})
end

slot0.UpdatePage = function(slot0)
	local slot2, slot3, slot5, slot6, slot12, slot13
	slot1 = slot0.pageTFs[slot0.curType]
	slot2 = slot0.pageAllCntMap[slot0.curType]

	if slot2 < slot0.curPageIdx then
		slot3 = slot0:GetNextType()

		if slot3 then
			slot0:SwtichView(slot3)

			return
		end
	elseif slot0.curPageIdx < 1 then
		slot3 = slot0:GetLastType()

		if slot3 then
			slot0.reverse = true

			slot0:SwtichView(slot3)

			return
		end
	end

	setActive(slot0.nextBtn, not (slot0.curType == NewEducateBuff.TYPE.TALENT and slot2 <= slot0.curPageIdx))
	setActive(slot0.lastBtn, not (slot0.curType == NewEducateBuff.TYPE.TAROT and slot0.curPageIdx <= 1))
	setText(slot1:Find("pagination"), slot0.curPageIdx .. "/" .. slot2)

	slot5 = slot1:Find("content")
	slot6 = slot5.childCount
	slot7 = (slot0.curPageIdx - 1) * slot6

	for slot11 = 1, slot6 do
		slot12 = slot5:Find(tostring(slot11))
		slot13 = slot0.allIdMap[slot0.curType][slot7 + slot11]

		if slot13 then
			setActive(slot12, true)
			slot0:UpdateItem(slot13, slot12)
		else
			setActive(slot12, false)
		end
	end
end

slot0.UpdateItem = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = table.contains(slot0_1.unlockIdMap[slot0_1.curType], slot1_1)

	setActive(slot2_1:Find("lock"), not slot3_1)
	setActive(slot2_1:Find("unlock"), slot3_1)
	switch(slot0_1.curType, {
		[NewEducateBuff.TYPE.TAROT] = function ()
			local slot1
			slot1 = slot2_1

			NewEducateTarotCard.StaticShow(slot1:Find("unlock"), slot1_1)

			slot1 = slot2_1

			setText(slot1:Find("lock/Text"), slot0_1.config[slot1_1].get)

			slot1 = slot2_1

			setText(slot1:Find("lock/name/Text"), slot0_1.config[slot1_1].name)
			onButton(slot0_1, slot2_1, function ()
				if not slot3_1 then
					return
				end

				slot0_1:ShowDetailBox(slot1_1)
			end, SFX_PANEL)
		end,
		[NewEducateBuff.TYPE.ENTRY] = function ()
			local slot1
			slot1 = slot2_1

			NewEducateEntryCard.StaticShow(slot1:Find("unlock"), slot1_1)

			slot1 = slot2_1

			setText(slot1:Find("lock/Text"), slot0_1.config[slot1_1].get)

			slot1 = slot2_1

			setText(slot1:Find("lock/name"), slot0_1.config[slot1_1].name)
			onButton(slot0_1, slot2_1, function ()
				if not slot3_1 then
					return
				end

				slot0_1:ShowDetailBox(slot1_1)
			end, SFX_PANEL)
		end,
		[NewEducateBuff.TYPE.TALENT] = function ()
			local slot0, slot2, slot3, slot4
			slot0 = slot0_1.config[slot1_1]
			slot3 = slot2_1

			LoadImageSpriteAsync("neweducateicon/" .. slot0.item_icon, slot3:Find("unlock/icon"))

			slot2 = slot2_1

			setText(slot2:Find("lock/Text"), slot0.get)

			slot2 = slot2_1

			setText(slot2:Find("name"), slot0.name)

			slot4 = slot2_1

			LoadImageSpriteAtlasAsync("ui/neweducatebuffui_atlas", "rarity_" .. slot0.rare, slot4:Find("unlock"))
			onButton(slot0_1, slot2_1, function ()
				if not slot3_1 then
					return
				end

				slot0_1:ShowDetailBox(slot1_1)
			end, SFX_PANEL)
		end
	})
end

slot0.ShowDetailBox = function(slot0_1, slot1_1, slot2)
	local slot3_1
	eachChild(slot0_1.boxsTF, function (slot0)
		setActive(slot0, slot0_1.curType == tonumber(slot0.name))
	end)

	slot3_1 = slot0_1.boxsTF
	slot3_1 = slot3_1:Find(tostring(slot0_1.curType))

	switch(slot0_1.curType, {
		[NewEducateBuff.TYPE.TAROT] = function ()
			NewEducateTarotCard.StaticShow(slot3_1:Find("bg/tarot"), slot1_1)
		end,
		[NewEducateBuff.TYPE.ENTRY] = function ()
			NewEducateEntryCard.StaticShow(slot3_1:Find("bg/entry/unlock"), slot1_1)
			setText(slot3_1:Find("bg/entry/lv"), "LV." .. slot0_1.config[slot1_1].benefit_level)
			setActive(slot3_1:Find("bg/entry/unlock"), true)
			setActive(slot3_1:Find("bg/entry/lock"), false)
			setActive(slot3_1:Find("bg/toggles"), false)
		end,
		[NewEducateBuff.TYPE.TALENT] = function ()
			local slot0, slot1
			slot0 = slot0_1.config[slot1_1]
			slot1 = slot3_1:Find("bg/talent")

			LoadImageSpriteAsync("neweducateicon/" .. slot0.item_icon, slot1:Find("rarity/icon"))
			setText(slot1:Find("name"), slot0.name)
			setText(slot1:Find("level"), "LV." .. slot0.benefit_level)
			setText(slot1:Find("desc/Text"), slot0.desc)
			LoadImageSpriteAtlasAsync("ui/neweducatebuffui_atlas", "rarity_" .. slot0.rare, slot1:Find("rarity"))
		end
	})
end

slot0.ShowEntryBox = function(slot0_1, slot1_1, slot2, slot3)
	local slot4_1
	slot4_1 = slot0_1.entryGroup2Ids[slot2]

	table.sort(slot4_1, CompareFuncs({
		function (slot0)
			return slot0_1.config[slot0].benefit_level
		end,
		function (slot0)
			return slot0
		end
	}))
	UIItemList.StaticAlign(slot1_1:Find("bg/toggles"), slot1_1:Find("bg/toggles"):GetChild(0), #slot4_1, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2, slot5_2, slot6_2
			slot3_2 = slot4_1[slot1 + 1]
			slot4_2 = slot0_1.config[slot3_2]
			slot5_2 = slot4_2.benefit_level
			slot2.name = tostring(slot3_2)

			setText(slot2:Find("sel/Text"), "LV." .. slot5_2)
			setText(slot2:Find("unsel/Text"), "LV." .. slot5_2)

			slot6_2 = table.contains(slot0_1.unlockEntryIds, slot3_2)

			setActive(slot2:Find("sel/Image"), not slot6_2)
			setActive(slot2:Find("unsel/Image"), not slot6_2)
			setActive(slot2:Find("sel/Text"), slot6_2)
			setActive(slot2:Find("unsel/Text"), slot6_2)
			onToggle(slot0_1, slot2, function (slot0)
				NewEducateEntryCard.StaticShow(slot1_1:Find("bg/entry/unlock"), slot3_2)
				setText(slot1_1:Find("bg/entry/lv"), "LV." .. slot5_2)
				setActive(slot1_1:Find("bg/entry/unlock"), slot6_2)
				setActive(slot1_1:Find("bg/entry/lock"), not slot6_2)
				setText(slot1_1:Find("bg/entry/lock/Text"), slot4_2.get)
				setText(slot1_1:Find("bg/entry/lock/name"), slot4_2.name)
			end, SFX_PANEL)
		end
	end)
	triggerToggle(slot1_1:Find("bg/toggles"):Find(tostring(slot3)), true)
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0
