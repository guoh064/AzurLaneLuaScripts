slot0 = class("NewEducatePolaroidLayer", import(".NewEducateCollectLayerTemplate"))

slot0.getUIName = function(slot0)
	return "NewEducatePolaroidUI"
end

slot0.initConfig = function(slot0)
	slot0.config = pg.child2_polaroid
	slot0.allIds = slot0.contextData.permanentData:GetAllPolaroidGroups()
	slot0.unlockIds = slot0.contextData.permanentData:GetUnlockPolaroidGroups()
	slot0.polaroidGroup2Ids = slot0.contextData.permanentData:GetPolaroidGroup2Ids()
	slot0.polaroids = slot0.contextData.permanentData:GetPolaroids()
end

slot0.didEnter = function(slot0_1)
	slot0_1:InitPageInfo()
	setText(slot0_1.curCntTF, #slot0_1.unlockIds)
	setText(slot0_1.allCntTF, "/" .. #slot0_1.allIds)
	onButton(slot0_1, slot0_1.performTF, function ()
		setActive(slot0_1.performTF, false)
	end, SFX_PANEL)
	slot0_1:InitShowList()
	slot0_1:UpdatePage()
end

slot0.InitShowList = function(slot0_1)
	local slot1, slot3
	slot0_1.showIds = {}
	slot0_1.selectedIndex = 1
	slot1 = slot0_1.performTF
	slot0_1.groupsTF = slot1:Find("bg/groups")
	slot3 = slot0_1.groupsTF
	slot0_1.showList = UIItemList.New(slot0_1.groupsTF, slot3:Find("tpl"))
	slot1 = slot0_1.showList

	slot1:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.showIds[slot1_2 + 1]
			slot4_2 = slot0_1:IsUnlock(slot3_2)

			setText(slot2:Find("unlock/unselected/Text"), slot3_2)
			setText(slot2:Find("unlock/selected/Text"), slot3_2)
			setActive(slot2:Find("lock"), not slot4_2)
			setActive(slot2:Find("unlock"), slot4_2)
			setActive(slot2:Find("unlock/selected"), slot0_1.selectedIndex == slot1_2 + 1)
			setActive(slot2:Find("unlock/unselected"), slot0_1.selectedIndex ~= slot1_2 + 1)
			onButton(slot0_1, slot2, function (slot0)
				if slot4_2 then
					slot0_1.selectedIndex = slot1_2 + 1

					slot0_1:UpdatePerform(slot3_2)
					slot0_1.showList:align(#slot0_1.showIds)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("child_polaroid_lock_tip"))
				end
			end)
		end
	end)
end

slot0.IsUnlock = function(slot0, slot1)
	return true
end

slot0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot3_1
	slot3_1 = slot0_1.polaroidGroup2Ids[slot1]

	table.sort(slot3_1, CompareFuncs({
		function (slot0)
			return table.contains(slot0_1.polaroids, slot0) and 0 or 1
		end,
		function (slot0)
			return slot0
		end
	}))

	slot4 = slot0_1.config[slot3_1[1]]
	slot5 = table.contains(slot0_1.unlockIds, slot1)

	setActive(slot2:Find("lock"), not slot5)
	setActive(slot2:Find("unlock"), slot5)

	if slot5 then
		LoadImageSpriteAsync("neweducateicon/" .. slot4.pic, "", slot2:Find("unlock/mask/Image"), true)
		setText(slot2:Find("unlock/name"), slot4.title)
		onButton(slot0_1, slot2, function ()
			slot0_1:ShowPerformWindow(slot3_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot2)
		setText(slot2:Find("lock/Text"), slot4.condition)
	end
end

slot0.ShowPerformWindow = function(slot0, slot1, slot2)
	slot0.showIds = slot1

	slot0.showList:align(#slot0.showIds)
	triggerButton(slot0.groupsTF:GetChild(0))
	setActive(slot0.performTF, true)
end

slot0.UpdatePerform = function(slot0, slot1)
	slot2 = slot0.config[slot1]

	LoadImageSpriteAsync("neweducateicon/" .. slot2.pic_2, "", slot0.performTF:Find("bg/mask/Image"), true)
	setText(slot0.performTF:Find("bg/Text"), slot2.title)
end

slot0.PlayAnimChange = function(slot0)
	slot0.anim:Stop()
	slot0.anim:Play("anim_educate_Polaroid_change")
end

slot0.PlayAnimClose = function(slot0)
	slot0.anim:Play("anim_educate_Polaroid_out")
end

return slot0
