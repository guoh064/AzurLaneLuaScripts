local slot0_0, slot1_0
slot0_0 = class("IdolTrainPtPage", import(".TemplatePage.PtTemplatePage"))
slot1_0 = {
	"dafeng_idol",
	"tashigan_idol",
	"daiduo_idol",
	"daqinghuayu_idol",
	"baerdimo_idol",
	"luoen_idol",
	"guanghui_idol",
	"edu_idol"
}

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)

	slot0_1.skills = slot0_1.bg:Find("skill")
	slot0_1.skillBtns = {}

	eachChild(slot0_1.skills, function (slot0)
		table.insert(slot0_1.skillBtns, slot0)
	end)

	slot0_1.getGreyBtn = slot0_1.bg:Find("get_grey_btn")
	slot0_1.helpBtn = slot0_1.bg:Find("help_btn")
	slot0_1.idol1 = slot0_1.bg:Find("idol1")
	slot0_1.idol2 = slot0_1.bg:Find("idol2")
	slot0_1.buffInfoBox = slot0_1._tf:Find("BuffInfoBox")
	slot0_1.mask = slot0_1.buffInfoBox:Find("mengban")
	slot0_1.buffWindow = slot0_1.buffInfoBox:Find("panel")
	slot0_1.buffName = slot0_1.buffWindow:Find("title/name")
	slot0_1.titleLv = slot0_1.buffWindow:Find("title/lv")
	slot0_1.titleIcon = slot0_1.buffWindow:Find("title/icon")
	slot0_1.buffTip = slot0_1.buffWindow:Find("content/tip")
	slot0_1.desc = slot0_1.buffWindow:Find("content/desc")
	slot0_1.buffAwardTF = slot0_1.buffWindow:Find("award_bg/award")
	slot0_1.trainWindow = slot0_1._tf:Find("IdolTrainWindow")
	slot0_1.trainTitle = slot0_1.trainWindow:Find("panel/title/Text")
	slot0_1.trainBtn = slot0_1.trainWindow:Find("panel/train_btn")
	slot0_1.trainSkills = slot0_1.trainWindow:Find("panel/skills")
	slot0_1.trainSkillBtns = {}

	eachChild(slot0_1.trainSkills, function (slot0)
		table.insert(slot0_1.trainSkillBtns, slot0)
	end)

	slot0_1.info = slot0_1.trainWindow:Find("panel/info")
	slot0_1.curBuff = slot0_1.info:Find("preview/current")
	slot0_1.nextBuff = slot0_1.info:Find("preview/next")
	slot0_1.msgBox = slot0_1._tf:Find("MsgBox")
	slot0_1.msgIcon = slot0_1.msgBox:Find("panel/title/icon")
	slot0_1.msgContent = slot0_1.msgBox:Find("panel/content")
	slot0_1.msgBoxMask = slot0_1.msgBox:Find("mengban")
	slot0_1.cancelBtn = slot0_1.msgBox:Find("panel/cancel_btn")
	slot0_1.confirmBtn = slot0_1.msgBox:Find("panel/confirm_btn")
	slot0_1.tipPanel = slot0_1._tf:Find("Tip")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3, slot5, slot4_1, slot1_1, slot2_1
	slot0_0.super.OnFirstFlush(slot0_1)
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
			local slot0, slot1
			slot0, slot1 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot1
			})

			if slot0_1.ptData:CanTrain() then
				slot0_1:showTrianPanel()
			end

			slot0_1:playIdolAni()
		end)
	end, SFX_PANEL)
	removeOnButton(slot0_1.battleBtn)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		local slot0, slot1
		slot0, slot1 = nil

		if slot0_1.activity:getConfig("config_client") ~= "" then
			slot0 = slot0_1.activity:getConfig("config_client").linkActID

			if slot0 then
				slot1 = getProxy(ActivityProxy):getActivityById(slot0)
			end
		end

		if not slot0 then
			slot0_1:emit(ActivityMediator.BATTLE_OPERA)
		elseif slot1 and not slot1:isEnd() then
			slot0_1:emit(ActivityMediator.BATTLE_OPERA)
		else
			slot0_1:showTip(i18n("common_activity_end"))
		end
	end, SFX_PANEL)
	slot0_1:hideBuffInfoBox()

	slot4_1 = function()
		slot0_1:hideBuffInfoBox()
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.mask, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.skillBtns) do
		onButton(slot0_1, slot5, function ()
			for slot3, slot4 in ipairs(slot0_1.ptData:GetCurBuffInfos()) do
				if slot4_1 == slot4.group then
					slot0_1:showBuffInfoBox(slot4)
				end
			end
		end, SFX_PANEL)
	end

	slot1_1, slot2_1 = slot0_1:getRandomName()
	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()

	slot3 = PoolMgr.GetInstance()

	slot3:GetSpineChar(slot1_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.prefab1 = slot1_1
		slot0_1.model1 = slot0
		tf(slot0).localScale = Vector3(1, 1, 1)

		slot0:GetComponent("SpineAnimUI"):SetAction("stand2", 0)
		setParent(slot0, slot0_1.idol1)
	end)

	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()

	slot3 = PoolMgr.GetInstance()

	slot3:GetSpineChar(slot2_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.prefab2 = slot2_1
		slot0_1.model2 = slot0
		tf(slot0).localScale = Vector3(1, 1, 1)

		slot0:GetComponent("SpineAnimUI"):SetAction("stand2", 0)
		setParent(slot0, slot0_1.idol2)
	end)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot12_1
	slot1 = slot0_1.ptData:CanTrain()

	if slot1 and slot1 <= slot0_1.ptData.level then
		slot0_1:showTrianPanel()
	end

	slot2, slot3, slot4 = slot0_1.ptData:GetLevelProgress()
	slot5, slot6, slot7 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.step, setColorStr("PHASE  " .. slot2 .. "/", COLOR_WHITE) .. slot3)
	setText(slot0_1.progress, (slot7 >= 1 and setColorStr(slot5 .. "/", COLOR_WHITE) or slot5 .. "/") .. slot6)
	setSlider(slot0_1.slider, 0, 1, slot7)

	slot8 = slot0_1.ptData:CanGetAward()
	slot9 = slot0_1.ptData:CanGetNextAward()
	slot11 = slot0_1.ptData:CanTrain()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot8 and slot9)
	setActive(slot0_1.getBtn, slot8)
	setActive(slot0_1.getGreyBtn, not slot8)
	setActive(slot0_1.gotBtn, not slot9 and not slot11)

	slot12_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot12_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot12_1)
	end, SFX_PANEL)

	for slot16, slot17 in ipairs(slot0_1.ptData:GetCurBuffInfos()) do
		setActive(slot0_1.skillBtns[slot17.group]:Find("lv1"), false)
		setActive(slot0_1.skillBtns[slot17.group]:Find("lv2"), false)
		setActive(slot0_1.skillBtns[slot17.group]:Find("lv3"), false)

		if slot17.next then
			setActive(slot0_1.skillBtns[slot17.group]:Find("lv" .. slot17.lv), true)
		else
			setActive(slot0_1.skillBtns[slot17.group]:Find("lv3"), true)
		end

		setImageSprite(slot0_1.skillBtns[slot17.group]:Find("icon"), LoadSprite(pg.benefit_buff_template[slot17.id].icon))
	end

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("practise_idol_help")
		})
	end, SFX_PANEL)
end

slot0_0.showTrianPanel = function(slot0_1)
	local slot1_1
	setActive(slot0_1.trainWindow, true)
	setText(slot0_1.trainTitle, i18n("upgrade_idol_tip"))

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
	end, SFX_PANEL)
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
			setActive(slot0.trainSkillBtns[slot6.group]:Find("lv1"), false)
			setActive(slot0.trainSkillBtns[slot6.group]:Find("lv2"), false)
			setActive(slot0.trainSkillBtns[slot6.group]:Find("lv3"), false)

			if slot6.next then
				setActive(slot0.trainSkillBtns[slot6.group]:Find("lv" .. slot6.lv), true)
			else
				setActive(slot0.trainSkillBtns[slot6.group]:Find("lv3"), true)
			end

			setImageSprite(slot0.trainSkillBtns[slot6.group]:Find("icon"), LoadSprite(pg.benefit_buff_template[slot6.id].icon))
			setText(slot0.trainSkillBtns[slot6.group]:Find("name"), shortenString(pg.benefit_buff_template[slot6.id].name, 7))
		end
	end

	for slot5, slot6 in ipairs(slot0.trainSkillBtns) do
		if slot5 == slot0.selectIndex then
			setActive(slot6:Find("selected"), true)
			setActive(slot6:Find("name"), true)
		else
			setActive(slot6:Find("selected"), false)
			setActive(slot6:Find("name"), false)
		end
	end

	if slot0.selectIndex then
		setActive(slot0.info, true)
		setActive(slot0.trainBtn, true)
		setText(slot0.curBuff, "Lv." .. slot0.selectBuffLv .. pg.benefit_buff_template[slot0.selectBuffId].desc)
		setText(slot0.nextBuff, "Lv." .. slot0.selectBuffLv + 1 .. pg.benefit_buff_template[slot0.selectNewBuffId].desc)
	else
		setActive(slot0.info, false)
		setActive(slot0.trainBtn, false)
	end
end

slot0_0.showBuffInfoBox = function(slot0_1, slot1)
	local slot2, slot4_1
	slot2 = pg.benefit_buff_template[slot1.id].name

	setText(slot0_1.buffName, slot2)
	setText(slot0_1.desc, pg.benefit_buff_template[slot1.id].desc)
	setText(slot0_1.buffTip, i18n("upgrade_introduce_tip", slot2))
	setImageSprite(slot0_1.titleIcon, LoadSprite(pg.benefit_buff_template[slot1.id].icon))

	slot4_1 = slot1.award

	updateDrop(slot0_1.buffAwardTF, slot4_1)
	onButton(slot0_1, slot0_1.buffAwardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)

	if slot1.next then
		setText(slot0_1.titleLv, "Lv." .. slot1.lv)
		setActive(slot0_1.buffAwardTF:Find("icon_bg/got_mask"), false)
	else
		setText(slot0_1.titleLv, "MAX")
		setActive(slot0_1.buffAwardTF:Find("icon_bg/got_mask"), true)
		removeOnButton(slot0_1.buffAwardTF)
	end

	setActive(slot0_1.buffInfoBox, true)
end

slot0_0.hideBuffInfoBox = function(slot0)
	setActive(slot0.buffInfoBox, false)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.prefab1 and slot0.model1 then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab1, slot0.model1)

		slot0.prefab1 = nil
		slot0.model1 = nil
	end

	if slot0.prefab2 and slot0.model2 then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab2, slot0.model2)

		slot0.prefab2 = nil
		slot0.model2 = nil
	end
end

slot0_0.getRandomName = function(slot0)
	local slot1, slot2
	slot1 = math.random(#slot1_0)
	slot2 = nil

	while slot2 == slot1 or not slot2 do
		slot2 = math.random(#slot1_0)
	end

	return slot1_0[slot1], slot1_0[slot2]
end

slot0_0.playIdolAni = function(slot0)
	if slot0.model1 then
		slot0.model1:GetComponent("SpineAnimUI"):SetAction("idol", 0)
	end

	if slot0.model2 then
		slot0.model2:GetComponent("SpineAnimUI"):SetAction("idol", 0)
	end
end

slot0_0.showMsgBox = function(slot0_1)
	if slot0_1.selectBuffId then
		setActive(slot0_1.msgBox, true)
		setImageSprite(slot0_1.msgIcon, LoadSprite(pg.benefit_buff_template[slot0_1.selectBuffId].icon))
		setText(slot0_1.msgContent, i18n("practise_idol_tip", pg.benefit_buff_template[slot0_1.selectBuffId].name))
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
			slot0_1:showTip(i18n("upgrade_complete_tip"))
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

return slot0_0
