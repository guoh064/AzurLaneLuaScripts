local slot0, slot1_0
slot0 = class("EducateMemoryLayer", import(".EducateCollectLayerTemplate"))
slot1_0 = {
	frame_1 = "frame1",
	frame_5 = "frame3",
	frame_3 = "frame2",
	frame_4 = "frame3",
	frame_2 = "frame3"
}

slot0.getUIName = function(slot0)
	return "EducateMemoryUI"
end

slot0.initConfig = function(slot0)
	slot0.config = pg.child_memory
end

slot0.didEnter = function(slot0)
	setText(slot0.windowTF:Find("tip"), i18n("child_buy_memory_tip"))
	setText(slot0.performTF:Find("review_btn/Text"), i18n("child_btn_review"))

	slot0.addPrice = pg.gameset.child_cg_add_price.key_value
	slot0.maxPrice = pg.gameset.child_cg_max_price.key_value

	slot0:Flush()
end

slot0.SetData = function(slot0)
	slot1 = getProxy(EducateProxy)
	slot0.memories = slot1:GetMemories()
	slot0.gameCnt = slot1:GetGameCnt()
	slot0.bugCnt = slot1:GetMemoryBuyCnt()
end

slot0.Flush = function(slot0)
	slot0:SetData()
	setText(slot0.curCntTF, #slot0.memories)
	setText(slot0.allCntTF, "/" .. #slot0.config.all)
	slot0:updatePage()
end

slot0.updateItem = function(slot0_1, slot1_1, slot2)
	local slot4, slot5
	GetImageSpriteFromAtlasAsync("ui/educatememoryui_atlas", slot1_0[slot2.name] .. "_" .. slot1_1.sp_bg, slot2)
	LoadImageSpriteAsync("bg/" .. slot1_1.pic, "", slot2:Find("icon/Image"))
	setText(slot2:Find("unlock/name"), slot1_1.desc)
	setText(slot2:Find("lock/name"), slot1_1.lock_name)
	setText(slot2:Find("lock/desc/Text"), slot1_1.unlock_desc)

	slot4 = table.contains(slot0_1.memories, slot1_1.id)

	setActive(slot2:Find("icon/lock"), not slot4)
	setActive(slot2:Find("lock"), not slot4)
	setActive(slot2:Find("unlock"), slot4)

	if slot4 then
		setActive(slot2:Find("unlock/new"), EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_MEMORY, slot1_1.id))
		onButton(slot0_1, slot2, function ()
			slot0_1:showPerformWindow(slot1_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot2)

		slot5 = slot2:Find("lock/unlock_btn")

		setActive(slot5, slot0_1.gameCnt > 1)
		onButton(slot0_1, slot5, function ()
			slot0_1:OnClickBuyBtn(slot1_1)
		end, SFX_PANEL)
	end
end

slot0.showPerformWindow = function(slot0_1, slot1_1)
	local slot2, slot5
	EducateTipHelper.ClearNewTip(EducateTipHelper.NEW_MEMORY, slot1_1.id)

	slot2 = slot0_1.performTF
	slot2 = slot2:Find("Image")

	LoadImageSpriteAsync("bg/" .. slot1_1.pic, "", slot2)
	setActive(slot0_1.performTF, true)
	onButton(slot0_1, slot2, function ()
		setActive(slot0_1.performTF, false)
	end, SFX_PANEL)

	slot5 = slot0_1.performTF

	onButton(slot0_1, slot5:Find("review_btn"), function ()
		pg.PerformMgr.GetInstance():PlayOne(slot1_1.performance)
	end, SFX_PANEL)
end

slot0.OnClickBuyBtn = function(slot0_1, slot1_1)
	local slot3_1
	slot3_1 = math.min(slot0_1.maxPrice, slot1_1.child_cg_basic_price + slot0_1.bugCnt * slot0_1.addPrice)

	slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
		content = i18n("child_cg_buy", slot3_1, slot1_1.lock_name),
		onYes = function ()
			slot0_1:emit(EducateCollectMediatorTemplate.UNLOCK, {
				type = EducateBuyCollectCommand.TYPE.MEMORY,
				id = slot1_1.id,
				cost = slot3_1
			})
		end
	})
end

slot0.playAnimChange = function(slot0)
	slot0.anim:Stop()
	slot0.anim:Play("anim_educate_memory_change")
end

slot0.playAnimClose = function(slot0)
	slot0.anim:Play("anim_educate_memory_out")
end

return slot0
