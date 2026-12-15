slot0 = class("NewEducateMemoryLayer", import(".NewEducateCollectLayerTemplate"))

slot0.getUIName = function(slot0)
	return "NewEducateMemoryUI"
end

slot0.initConfig = function(slot0)
	slot0.config = pg.child2_memory
	slot0.allIds = slot0.contextData.permanentData:GetAllMemoryIds()
	slot0.unlockIds = slot0.contextData.permanentData:GetUnlockMemoryIds()
end

slot0.didEnter = function(slot0)
	slot0:InitPageInfo()
	setText(slot0.performTF:Find("review_btn/Text"), i18n("child_btn_review"))
	setText(slot0.curCntTF, #slot0.unlockIds)
	setText(slot0.allCntTF, "/" .. #slot0.allIds)
	slot0:UpdatePage()
end

slot0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0_1.config[slot1]
	slot4 = table.contains(slot0_1.unlockIds, slot3_1.id)

	setActive(slot2:Find("lock"), not slot4)
	setActive(slot2:Find("unlock"), slot4)
	setActive(slot2:Find("unlock/new"), false)

	if slot4 then
		LoadImageSpriteAsync("bg/" .. slot3_1.pic, "", slot2:Find("unlock/mask/Image"))
		setText(slot2:Find("unlock/name"), slot3_1.desc)
		onButton(slot0_1, slot2, function ()
			slot0_1:ShowPerformWindow(slot3_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot2)
		setText(slot2:Find("lock/Text"), i18n("child_collect_lock"))
	end
end

slot0.ShowPerformWindow = function(slot0_1, slot1_1)
	local slot2, slot5
	slot2 = slot0_1.performTF
	slot2 = slot2:Find("Image")

	LoadImageSpriteAsync("bg/" .. slot1_1.pic, "", slot2)
	setActive(slot0_1.performTF, true)
	onButton(slot0_1, slot2, function ()
		setActive(slot0_1.performTF, false)
	end, SFX_PANEL)

	slot5 = slot0_1.performTF

	onButton(slot0_1, slot5:Find("review_btn"), function ()
		pg.NewStoryMgr.GetInstance():Play(slot1_1.lua, nil, true)
	end, SFX_PANEL)
end

slot0.PlayAnimChange = function(slot0)
	slot0.anim:Stop()
	slot0.anim:Play("anim_educate_memory_change")
end

slot0.PlayAnimClose = function(slot0)
	slot0.anim:Play("anim_educate_memory_out")
end

return slot0
