local slot0_0
slot0_0 = class("DOAPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot0.buffModule = slot0.bg:Find("buff_module")
	slot1 = slot0.buffModule
	slot0.buffPanel = slot1:Find("skill")
	slot0.buffLvs = {
		slot0.buffPanel:Find("pow_lv"),
		slot0.buffPanel:Find("tec_lv"),
		slot0.buffPanel:Find("stm_lv"),
		slot0.buffPanel:Find("apl_lv")
	}
	slot0.getGreyBtn = slot0.bg:Find("get_grey_btn")
	slot0.helpBtn = slot0.bg:Find("help_btn")
	slot0.levelPanel = slot0.buffModule:Find("level")
	slot0.f2aPanel = slot0.levelPanel:Find("f_to_a")
	slot0.sPanel = slot0.levelPanel:Find("s_ss")
	slot0.sssPanel = slot0.levelPanel:Find("sss")
	slot0.lvBarImages = slot0.bg:Find("lv_bars")
	slot0.lvTagImages = slot0.bg:Find("lv_tags")
	slot0.shieldEffect = slot0.buffModule:Find("level/shield_effect")
	slot0.starEffect = slot0.buffModule:Find("level/star_effect")
	slot0.mask = slot0.bg:Find("mask")
	slot0.trainWindow = slot0._tf:Find("TrainWindow")
	slot0.trainBtn = slot0.trainWindow:Find("panel/train_btn")
	slot1 = slot0.trainWindow
	slot0.trainSkills = slot1:Find("panel/skills")
	slot0.trainSkillBtns = {
		slot0.trainSkills:Find("pow_btn"),
		slot0.trainSkills:Find("tec_btn"),
		slot0.trainSkills:Find("stm_btn"),
		slot0.trainSkills:Find("apl_btn")
	}
	slot0.curInfoPanel = slot0.trainWindow:Find("panel/info_bg")
	slot0.curInfo = slot0.trainWindow:Find("panel/info_bg/cur")
	slot0.nextInfo = slot0.trainWindow:Find("panel/info_bg/next")
	slot0.msgBox = slot0._tf:Find("MsgBox")
	slot0.msgContent = slot0.msgBox:Find("panel/content")
	slot0.msgBoxMask = slot0.msgBox:Find("mengban")
	slot0.cancelBtn = slot0.msgBox:Find("panel/cancel_btn")
	slot0.confirmBtn = slot0.msgBox:Find("panel/confirm_btn")
	slot0.tipPanel = slot0._tf:Find("Tip")
	slot0.buffBox = slot0._tf:Find("BuffBox")
	slot0.buffMask = slot0.buffBox:Find("mask")
	slot0.buffIconParent = slot0.buffBox:Find("window/panel/icon")
	slot0.buffDescContent = slot0.buffBox:Find("window/panel/intro_view/Viewport/Content")
	slot0.buffDescTpl = slot0.buffBox:Find("window/panel/intro_view/buff_desc_tpl")
	slot0.singleBuffBox = slot0._tf:Find("SingleBuffBox")
	slot0.singleBuffMask = slot0.singleBuffBox:Find("bg")
	slot0.singleSureBtn = slot0.singleBuffBox:Find("window/top/btnBack")
	slot0.singleCloseBtn = slot0.singleBuffBox:Find("window/sure_btn")
	slot0.singleIconParent = slot0.singleBuffBox:Find("window/panel/icon")
	slot0.singleDescContent = slot0.singleBuffBox:Find("window/panel/intro_view/Viewport/Content")
	slot0.singleDescTpl = slot0.singleBuffBox:Find("window/panel/intro_view/buff_desc_tpl")

	setText(slot0.singleBuffBox:Find("window/top/bg/infomation/title"), i18n("words_information"))
	setText(slot0.singleBuffBox:Find("window/sure_btn/pic"), i18n("text_confirm"))
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_0.super.OnFirstFlush(slot0_1)
	setActive(slot0_1.bg, true)
	removeOnButton(slot0_1.getBtn)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot3
		slot0 = {}
		slot1 = slot0_1.ptData:GetAward()
		slot3 = getProxy(PlayerProxy):getData()

		if slot1.type == DROP_TYPE_RESOURCE and slot1.id == PlayerConst.ResGold and slot3:GoldMax(slot1.count) then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("gold_max_tip_title") .. i18n("award_max_warning"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot2, slot3, slot0_3
			slot0_1.isShowEffect = true
			slot0_3 = slot0_1.ptData:CanTrain()
			slot0_3 = slot0_3 and slot0_1.ptData:isInBuffTime()
			slot2, slot3 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot3,
				callback = function ()
					if slot0_3 then
						slot0_1:showUpEffect()
					else
						slot0_1:updateLevelPanel()
					end
				end
			})
		end)
	end, SFX_PANEL)
	removeOnButton(slot0_1.battleBtn)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		local slot0, slot1, slot2, slot3
		slot0, slot1 = nil
		slot2 = slot0_1.activity:getConfig("config_client")

		if slot2 ~= "" then
			slot0 = slot0_1.activity:getConfig("config_client").linkActID

			if slot0 then
				slot1 = getProxy(ActivityProxy):getActivityById(slot0)
			end
		end

		slot3 = slot2.fightLinkActID

		if slot3 then
			slot0_1:emit(ActivityMediator.SKIP_ACTIVITY_MAP, slot3)

			return
		end

		if not slot0 then
			slot0_1:emit(ActivityMediator.BATTLE_OPERA)
		elseif slot1 and not slot1:isEnd() then
			slot0_1:emit(ActivityMediator.BATTLE_OPERA)
		else
			slot0_1:showTip(i18n("common_activity_end"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("doa_pt_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buffModule, function ()
		slot0_1:showBuffBox()
	end, SFX_PANEL)

	if slot0_1.contextData.singleActivity then
		setActive(slot0_1.bg, false)
		slot0_1:showSingleBuffBox()
	end

	slot1 = slot0_1.starEffect
	slot1 = slot1:GetComponent("DftAniEvent")

	slot1:SetEndEvent(function ()
		local slot0
		slot0 = slot0_1

		slot0:updateLevelPanel()

		slot0 = slot0_1

		slot0:managedTween(LeanTween.delayedCall, function ()
			slot0_1:showTrianPanel()
			setActive(slot0_1.starEffect, false)
			setActive(slot0_1.mask, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.mask, slot0_1.bg)
		end, 0.2, nil)
	end)

	slot1 = slot0_1.shieldEffect
	slot1 = slot1:GetComponent("DftAniEvent")

	slot1:SetEndEvent(function ()
		local slot0
		slot0 = slot0_1

		slot0:updateLevelPanel()

		slot0 = slot0_1

		slot0:managedTween(LeanTween.delayedCall, function ()
			slot0_1:showTrianPanel()
			setActive(slot0_1.starEffect, false)
			setActive(slot0_1.mask, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.mask, slot0_1.bg)
		end, 0.2, nil)
	end)

	slot0_1.isShowEffect = false
end

slot0_0.showUpEffect = function(slot0, slot1)
	local slot2
	setSlider(slot0.curPanel, 0, 1, 1)

	slot2 = slot0.ptData:GetBuffLevelProgress()

	if slot2 == 8 or slot2 == 9 then
		setActive(slot0.starEffect, true)
		slot0.starEffect:GetComponent("Animator"):Play("saoguang_anim", -1, 0)
	else
		setActive(slot0.shieldEffect, true)
		slot0.shieldEffect:GetComponent("Animator"):Play("saoguang_anim", -1, 0)
	end

	setActive(slot0.mask, true)
	pg.UIMgr.GetInstance():OverlayPanel(slot0.mask)
end

slot0_0.updateLevelPanel = function(slot0)
	slot1, slot2 = slot0.ptData:GetBuffLevelProgress()

	setActive(slot0.f2aPanel, false)
	setActive(slot0.sPanel, false)
	setActive(slot0.sssPanel, false)

	slot0.curPanel = nil

	if slot1 == 9 then
		slot0.curPanel = slot0.sssPanel
	elseif slot1 > 6 then
		slot0.curPanel = slot0.sPanel
	else
		slot0.curPanel = slot0.f2aPanel
	end

	setActive(slot0.curPanel, true)
	setImageSprite(slot0.curPanel:Find("bar"), slot0.lvBarImages:Find(slot1):GetComponent(typeof(Image)).sprite)
	setImageSprite(slot0.curPanel:Find("lv_tag"), slot0.lvTagImages:Find(slot1):GetComponent(typeof(Image)).sprite, true)
	setSlider(slot0.curPanel, 0, 1, slot2)

	return slot0.curPanel
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot12_1
	setActive(slot0_1.starEffect, false)
	setActive(slot0_1.shieldEffect, false)

	slot1 = slot0_1.ptData:CanTrain()

	if slot1 and slot1 <= slot0_1.ptData.level and slot0_1.ptData:isInBuffTime() and not slot0_1.contextData.singleActivity and not slot0_1.isShowEffect then
		slot0_1:showTrianPanel()
	end

	slot2, slot3, slot4 = slot0_1.ptData:GetLevelProgress()
	slot5, slot6, slot7 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.step, slot2 .. "/" .. slot3)
	setText(slot0_1.progress, (slot7 >= 1 and setColorStr(slot5, COLOR_GREEN) or slot5) .. "/" .. slot6)
	setSlider(slot0_1.slider, 0, 1, slot7)

	if not slot0_1.isShowEffect then
		slot0_1:updateLevelPanel()
	end

	slot8 = slot0_1.ptData:CanGetAward()
	slot9 = slot0_1.ptData:CanGetNextAward()
	slot11 = slot0_1.ptData:CanTrain()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot8 and slot9)
	setActive(slot0_1.getBtn, slot8)
	setActive(slot0_1.getGreyBtn, not slot8)
	setActive(slot0_1.gotBtn, not slot9 and not slot11)
	setActive(slot0_1.buffModule, slot0_1.ptData:isInBuffTime())

	slot12_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot12_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot12_1)
	end, SFX_PANEL)

	for slot16, slot17 in ipairs(slot0_1.ptData:GetCurBuffInfos()) do
		setText(slot0_1.buffLvs[slot17.group], slot17.next and "LV." .. slot17.lv or "MAX")
	end
end

slot0_0.showTrianPanel = function(slot0_1)
	local slot1_1
	setActive(slot0_1.trainWindow, true)

	slot1_1 = slot0_1.ptData:GetCurBuffInfos()
	slot0_1.selectIndex = nil
	slot0_1.selectBuffId = nil
	slot0_1.selectBuffLv = nil
	slot0_1.selectNewBuffId = nil

	for slot5_1, slot6 in ipairs(slot0_1.trainSkillBtns) do
		onButton(slot0_1, slot6, function ()
			for slot3, slot4 in ipairs(slot1_1) do
				if slot5_1 == slot4.group then
					if slot4.next then
						slot0_1.selectIndex = slot5_1
						slot0_1.selectBuffId = slot4.id
						slot0_1.selectNewBuffId = slot4.next
						slot0_1.selectBuffLv = slot4.lv
					else
						slot0_1.selectIndex = nil
						slot0_1.selectBuffId = nil
						slot0_1.selectNewBuffId = nil
						slot0_1.selectBuffLv = nil
					end
				end
			end

			slot0_1:flushTrainPanel()
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.trainBtn, function ()
		slot0_1:showMsgBox()
	end, SFX_PANEL);
	(function ()
		for slot3, slot4 in ipairs(slot1_1) do
			if slot4.next then
				slot0_1.selectIndex = slot4.group
				slot0_1.selectBuffId = slot4.id
				slot0_1.selectNewBuffId = slot4.next
				slot0_1.selectBuffLv = slot4.lv

				return
			end
		end
	end)()
	slot0_1:flushTrainPanel()
end

slot0_0.hideTrianPanel = function(slot0)
	setActive(slot0.trainWindow, false)
end

slot0_0.flushTrainPanel = function(slot0)
	local slot1
	slot1 = slot0.ptData:GetCurBuffInfos()

	if slot1 then
		for slot5, slot6 in ipairs(slot1) do
			setText(slot0.trainSkillBtns[slot6.group]:Find("lv_bg/lv"), slot6.next and "LV." .. slot6.lv or "MAX")
		end
	end

	for slot5, slot6 in ipairs(slot0.trainSkillBtns) do
		if slot5 == slot0.selectIndex then
			setActive(slot6:Find("selected"), true)
		else
			setActive(slot6:Find("selected"), false)
		end
	end

	if slot0.selectIndex then
		setActive(slot0.curInfoPanel, true)
		setActive(slot0.trainBtn, true)
		setText(slot0.curInfo, pg.benefit_buff_template[slot0.selectBuffId].desc)
		setText(slot0.nextInfo, pg.benefit_buff_template[slot0.selectNewBuffId].desc)
	else
		setActive(slot0.curInfoPanel, false)
		setActive(slot0.trainBtn, false)
	end
end

slot0_0.getBuffNameIndex = function(slot0, slot1)
	if slot1 == 35 or slot1 == 36 or slot1 == 37 then
		return 1
	elseif slot1 == 38 or slot1 == 39 or slot1 == 40 then
		return 2
	elseif slot1 == 41 or slot1 == 42 or slot1 == 43 then
		return 3
	elseif slot1 == 44 or slot1 == 45 or slot1 == 46 then
		return 4
	end

	return 1
end

slot0_0.getTip = function(slot0, slot1)
	if slot1 == 35 or slot1 == 36 or slot1 == 37 then
		return i18n("doa_liliang")
	elseif slot1 == 38 or slot1 == 39 or slot1 == 40 then
		return i18n("doa_jiqiao")
	elseif slot1 == 41 or slot1 == 42 or slot1 == 43 then
		return i18n("doa_tili")
	elseif slot1 == 44 or slot1 == 45 or slot1 == 46 then
		return i18n("doa_meili")
	end

	return ""
end

slot0_0.showMsgBox = function(slot0_1)
	if slot0_1.selectBuffId then
		setActive(slot0_1.msgBox, true)
		setText(slot0_1.msgContent, i18n("doa_pt_up", slot0_1:getTip(pg.benefit_buff_template[slot0_1.selectBuffId].id)))
		onButton(slot0_1, slot0_1.msgBoxMask, function ()
			slot0_1:hideMsgBox()
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.cancelBtn, function ()
			slot0_1:hideMsgBox()
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.confirmBtn, function ()
			slot0_1:hideMsgBox()
			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 3,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot0_1.ptData:CanTrain(),
				arg2 = slot0_1.selectNewBuffId,
				oldBuffId = slot0_1.selectBuffId
			})
			slot0_1:hideTrianPanel()
			slot0_1:showTip(i18n("doa_pt_complete"))
		end, SFX_PANEL)
	end
end

slot0_0.hideMsgBox = function(slot0)
	setActive(slot0.msgBox, false)
end

slot0_0.showTip = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = cloneTplTo(slot0.tipPanel, slot0._tf)

	setActive(slot2_1, true)
	setText(slot2_1:Find("Text"), slot1)

	slot2_1.transform.localScale = Vector3(0, 0.1, 1)

	LeanTween.scale(slot2_1, Vector3(1.8, 0.1, 1), 0.1):setUseEstimatedTime(true)
	LeanTween.scale(slot2_1, Vector3(1.1, 1.1, 1), 0.1):setDelay(0.1):setUseEstimatedTime(true)

	slot3 = GetOrAddComponent(slot2_1, "CanvasGroup")

	Timer.New(function ()
		if IsNil(slot2_1) then
			return
		end

		LeanTween.scale(slot2_1, Vector3(0.1, 1.5, 1), 0.1):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
			LeanTween.scale(slot2_1, Vector3.zero, 0.1):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
				Destroy(slot2_1)
			end))
		end))
	end, 3):Start()
end

slot0_0.showBuffBox = function(slot0_1)
	local slot1, slot2, slot8
	setActive(slot0_1.buffBox, true)
	removeAllChildren(slot0_1.buffIconParent)

	slot1 = cloneTplTo(slot0_1:updateLevelPanel(), slot0_1.buffIconParent)

	setLocalPosition(slot1, Vector3(0, 0, 0))
	setLocalScale(slot1, Vector3(1.3, 1.3, 1))

	slot2 = slot0_1.ptData:GetCurBuffInfos()

	if slot2 then
		for slot6, slot7 in ipairs(slot2) do
			slot8 = nil

			setText((slot6 > slot0_1.buffDescContent.childCount or slot0_1.buffDescContent:GetChild(slot6 - 1)) and cloneTplTo(slot0_1.buffDescTpl, slot0_1.buffDescContent), pg.benefit_buff_template[slot7.id].name .. pg.benefit_buff_template[slot7.id].desc)
		end
	end

	onButton(slot0_1, slot0_1.buffMask, function ()
		setActive(slot0_1.buffBox, false)
	end, SFX_PANEL)
end

slot0_0.showSingleBuffBox = function(slot0_1)
	local slot1, slot2, slot8, slot3_1
	setActive(slot0_1.singleBuffBox, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.singleBuffBox)
	removeAllChildren(slot0_1.singleIconParent)

	slot1 = cloneTplTo(slot0_1:updateLevelPanel(), slot0_1.singleIconParent)

	setLocalPosition(slot1, Vector3(0, 0, 0))
	setLocalScale(slot1, Vector3(1.3, 1.3, 1))

	slot2 = slot0_1.ptData:GetCurBuffInfos()

	if slot2 then
		for slot6, slot7 in ipairs(slot2) do
			slot8 = nil

			setText((slot6 > slot0_1.singleDescContent.childCount or slot0_1.singleDescContent:GetChild(slot6 - 1)) and cloneTplTo(slot0_1.singleDescTpl, slot0_1.singleDescContent), pg.benefit_buff_template[slot7.id].name .. pg.benefit_buff_template[slot7.id].desc)
		end
	end

	slot3_1 = function()
		setActive(slot0_1.singleBuffBox, false)
		slot0_1:emit(ActivitySingleScene.EXIT)
		slot0_1:emit(ActivitySingleScene.ON_CLOSE)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.singleBuffBox, slot0_1._tf)
	end

	onButton(slot0_1, slot0_1.singleBuffMask, function ()
		slot3_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.singleCloseBtn, function ()
		slot3_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.singleSureBtn, function ()
		slot3_1()
	end, SFX_PANEL)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.contextData.singleActivity then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.singleBuffBox, slot0._tf)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.contextData.singleActivity then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.singleBuffBox, slot0._tf)
	end
end

return slot0_0
