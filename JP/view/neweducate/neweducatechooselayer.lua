local slot0_0
slot0_0 = class("NewEducateChooseLayer", import("view.newEducate.base.NewEducateBaseUI"))
slot0_0.TYPE = {
	ENTYR = 2,
	TAROT = 1
}

slot0_0.getUIName = function(slot0)
	return "NewEducateChooseUI"
end

slot0_0.preload = function(slot0, slot1)
	seriesAsync({
		function (slot0)
			local slot1
			slot1 = getProxy(NewEducateProxy):GetCurChar()

			if #slot1:GetFSM():GetPriorityState():GetChoices() > 0 then
				slot0()
			else
				pg.m02:sendNotification(GAME.NEW_EDUCATE_REQUEST_CHOICES, {
					id = slot1.id,
					callback = slot0
				})
			end
		end
	}, slot1)
end

slot0_0.init = function(slot0_1)
	slot0_1.blockTF = slot0_1._tf:Find("block")

	setActive(slot0_1.blockTF, true)

	slot0_1.showPanel = slot0_1._tf:Find("show_panel")

	setText(slot0_1.showPanel:Find("title"), i18n("child2_choose_title"))

	slot0_1.tipBtn = slot0_1.showPanel:Find("tip")

	setText(slot0_1.showPanel:Find("refresh/Text"), i18n("child2_refresh_title"))

	slot0_1.refreshCntText = slot0_1.showPanel:Find("refresh/value"):GetComponent(typeof(Text))
	slot0_1.toggleTF = slot0_1.showPanel:Find("toggle")

	setText(slot0_1.toggleTF:Find("Text"), i18n("child2_show_detail_desc"))

	slot0_1.tarotTF = slot0_1.showPanel:Find("current/tarot")
	slot0_1.tarotCard = NewEducateTarotCard.New(slot0_1.tarotTF)
	slot0_1.emptyTarotTF = slot0_1.showPanel:Find("current/empty")

	setText(slot0_1.emptyTarotTF:Find("Text"), i18n("child2_tarot_empty"))

	slot0_1.tarotUIList = UIItemList.New(slot0_1.showPanel:Find("tarot_list"), slot0_1.showPanel:Find("tarot_list/tpl"))

	slot0_1.tarotUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot2.name = slot1 + 1
			slot0_1.cards[slot1 + 1] = NewEducateTarotCard.New(slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTarotChoice(slot1, slot2)
		end
	end)

	slot0_1.entryUIList = UIItemList.New(slot0_1.showPanel:Find("entry_list"), slot0_1.showPanel:Find("entry_list/tpl"))

	slot0_1.entryUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot2.name = slot1 + 1
			slot0_1.cards[slot1 + 1] = NewEducateEntryCard.New(slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateEntryChoice(slot1, slot2)
		end
	end)

	slot0_1.giveupBtn = slot0_1.showPanel:Find("btns/giveup")

	setText(slot0_1.giveupBtn:Find("Text"), i18n("child2_choose_giveup"))

	slot0_1.hideBtn = slot0_1.showPanel:Find("btns/hide")

	setText(slot0_1.hideBtn:Find("Text"), i18n("child2_choose_hide"))

	slot0_1.hidePanel = slot0_1._tf:Find("hide_panel")
	slot0_1.showBtn = slot0_1.hidePanel:Find("show")

	setActive(slot0_1.showPanel, true)
	setActive(slot0_1.hidePanel, false)

	slot0_1.emptyIds = pg.gameset.child2_pool_exhausted_token.description
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.tipBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.child2_choose_help.tip
		})
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.toggleTF, function (slot0)
		NewEducateHelper.SetTarotDeatilDescData(slot0)
		slot0_1:SwitchDescMode(slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.giveupBtn, function ()
		slot0_1:emit(NewEducateChooseMediator.ON_GIVE_UP_CHOICE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.hideBtn, function ()
		slot0_1:UnOverlayPanel(slot0_1._tf)
		setActive(slot0_1.showPanel, false)
		setActive(slot0_1.hidePanel, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.showBtn, function ()
		setActive(slot0_1.showPanel, true)
		setActive(slot0_1.hidePanel, false)
		slot0_1:BlurPanel(slot0_1._tf, {
			groupDelta = 3
		})
	end, SFX_PANEL)

	slot0_1.config = pg.child2_benefit_list
	slot0_1.tarotRefreshCnt = pg.gameset.child2_tarot_refresh_limit.key_value
	slot0_1.entryRefreshCnt = pg.gameset.child2_effect_refresh_limit.key_value
	slot0_1.cards = {}

	slot0_1:UpdateView()
	triggerButton(slot0_1.showBtn)
	triggerToggle(slot0_1.toggleTF, NewEducateHelper.IsShowTarotDeatilDesc())
	NewEducateGuideSequence.CheckGuide(slot0_1.__cname)

	slot0_1.isMaked = false

	onDelayTick(function ()
		setActive(slot0_1.blockTF, false)
	end, tonumber(pg.gameset.child2_select_sleep_time.description))
end

slot0_0.IsPoolEmpty = function(slot0_1)
	return underscore.any(slot0_1.emptyIds, function (slot0)
		return table.contains(slot0_1.choices, slot0)
	end)
end

slot0_0.UpdateView = function(slot0)
	slot0.tarotId = slot0.contextData.char:GetTarotId()
	slot0.state = slot0.contextData.char:GetFSM():GetPriorityState()
	slot0.choices = slot0.state:GetChoices()
	slot0.usedCnts = slot0.state:GetUsedCnts()

	slot0:UpdateRefreshCnt()

	slot0.type = slot0.config[slot0.choices[1]].type == NewEducateBuff.TYPE.TAROT and slot0_0.TYPE.TAROT or slot0_0.TYPE.ENTYR

	slot0:UpdateTarotPanel()
	slot0:UpdateGiveUpBtn()
	slot0:UpdateChoices()
	setActive(slot0.hideBtn, slot0.tarotId)
end

slot0_0.UpdateRefreshCnt = function(slot0)
	slot0.refreshCnt = slot0.contextData.char:GetResByType(NewEducateChar.RES_TYPE.REFRESH_CHOICE)
	slot0.refreshCntText.text = slot0.refreshCnt
end

slot0_0.UpdateTarotPanel = function(slot0)
	setActive(slot0.emptyTarotTF, not slot0.tarotId)
	setActive(slot0.tarotTF, slot0.tarotId)

	if slot0.tarotId then
		slot0.tarotCard:Update(slot0.tarotId, NewEducateTarotCard.TYPE.CURRENT)
	end
end

slot0_0.UpdateGiveUpBtn = function(slot0)
	local slot2
	setActive(slot0.giveupBtn, slot0.tarotId)

	if slot0.tarotId then
		slot2 = slot0.contextData.char:getConfig(slot0.state:IsFromShop() and "shop_disclaim_refund" or "event_disclaim_refund")

		setText(slot0.giveupBtn:Find("res/Text"), "+" .. (slot0.type == slot0_0.TYPE.TAROT and slot2[2] or slot2[2])[3])
	end
end

slot0_0.UpdateChoices = function(slot0)
	local slot1
	setActive(slot0.tarotUIList.container, slot0.type == slot0_0.TYPE.TAROT)
	setActive(slot0.entryUIList.container, slot0.type == slot0_0.TYPE.ENTYR)

	slot1 = slot0.type == slot0_0.TYPE.TAROT and slot0.tarotUIList
	slot1 = slot1 or slot0.entryUIList

	slot1:align(#slot0.choices)
end

slot0_0.UpdateTarotChoice = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot1 + 1

	slot0_1.cards[slot3_1]:Update(slot0_1.choices[slot3_1])
	onButton(slot0_1, slot2, function ()
		seriesAsync({
			function (slot0)
				if slot0_1.tarotId then
					slot0_1:emit(slot0_0.ON_BOX, {
						content = i18n("child2_replace_sure_tip"),
						onYes = slot0
					})
				else
					slot0()
				end
			end
		}, function ()
			slot0_1:emit(NewEducateChooseMediator.ON_MAKE_CHOICE, slot3_1)
		end)
	end, SFX_PANEL)
	slot0_1:UpdateRefreshBtn(slot3_1, slot2:Find("refresh_blue"), slot2:Find("refresh_grey"))
end

slot0_0.UpdateEntryChoice = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot1 + 1

	slot0_1.cards[slot3_1]:Update(slot0_1.choices[slot3_1])
	onButton(slot0_1, slot2, function ()
		if slot0_1.isMaked then
			return
		end

		slot0_1:emit(NewEducateChooseMediator.ON_MAKE_CHOICE, slot3_1)

		slot0_1.isMaked = true
	end, SFX_PANEL)
	slot0_1:UpdateRefreshBtn(slot3_1, slot2:Find("refresh_blue"), slot2:Find("refresh_grey"))
end

slot0_0.UpdateRefreshBtn = function(slot0_1, slot1_1, slot2, slot3)
	local slot6, slot7_1, slot8_1
	slot6 = (slot0_1.type == slot0_0.TYPE.TAROT and slot0_1.tarotRefreshCnt or slot0_1.entryRefreshCnt) - slot0_1.usedCnts[slot1_1]
	slot7_1 = slot0_1.refreshCnt > 0 and slot6 > 0
	slot8_1 = slot0_1:IsPoolEmpty()

	setText(slot2:Find("Text"), math.min(slot6, slot0_1.refreshCnt))
	setText(slot3:Find("Text"), math.min(slot6, slot0_1.refreshCnt))
	setActive(slot2, slot7_1 and not slot8_1)
	setActive(slot3, not slot7_1 or slot8_1)
	onButton(slot0_1, slot2, function ()
		if not slot7_1 then
			return
		end

		slot0_1:emit(NewEducateChooseMediator.ON_REFRESH_CHOICE, slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot3, function ()
		if not slot8_1 then
			return
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("child2_pool_exhausted"))
	end, SFX_PANEL)
end

slot0_0.GetUIList = function(slot0)
	return slot0.type == slot0_0.TYPE.TAROT and slot0.tarotUIList or slot0.entryUIList
end

slot0_0.SwitchDescMode = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.tarotId then
		slot0_1.tarotCard:UpdateDescMode(slot1_1)
	end

	slot2 = slot0_1:GetUIList()

	slot2:eachActive(function (slot0, slot1)
		slot0_1.cards[slot0 + 1]:UpdateDescMode(slot1_1)
	end)
end

slot0_0.UpdateDataAfterRefresh = function(slot0_1)
	local slot1
	slot1 = slot0_1.contextData.char
	slot1 = slot1:GetFSM()
	slot0_1.state = slot1:GetPriorityState()
	slot1 = slot0_1.state
	slot0_1.choices = slot1:GetChoices()
	slot1 = slot0_1.state
	slot0_1.usedCnts = slot1:GetUsedCnts()

	slot0_1:UpdateRefreshCnt()

	slot1 = slot0_1:GetUIList()

	slot1:eachActive(function (slot0, slot1)
		slot0_1:UpdateRefreshBtn(slot0 + 1, slot1:Find("refresh_blue"), slot1:Find("refresh_grey"))
	end)
end

slot0_0.OnRefreshDone = function(slot0_1, slot1_1)
	slot0_1:UpdateDataAfterRefresh()
	eachChild(slot0_1:GetUIList().container, function (slot0)
		if tonumber(slot0.name) == slot1_1.idx then
			local slot1_2
			slot1_2 = slot0:GetComponent(typeof(DftAniEvent))

			slot1_2:SetTriggerEvent(function ()
				slot1_2:SetTriggerEvent(nil)
				slot0_1.cards[slot1_1.idx]:Update(slot1_1.newId)
				slot0_1.cards[slot1_1.idx]:UpdateDescMode(slot0_1.toggleTF:GetComponent(typeof(Toggle)).isOn)
			end)
			slot0:GetComponent(typeof(Animation)):Play(slot0_1.type == slot0_0.TYPE.TAROT and "Anim_Neweducate_talent_tpl_change" or "Anim_Neweducate_tentry_tpl_change1")
		end
	end)
end

slot0_0.OnMakeChoiceDone = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.type == slot0_0.TYPE.TAROT and "Anim_Neweducate_talent_tpl_out" or "Anim_Neweducate_entry_tpl_out1"

	eachChild(slot0_1:GetUIList().container, function (slot0)
		if tonumber(slot0.name) ~= slot1_1.idx then
			slot0:GetComponent(typeof(Animation)):Play(slot2_1)
		end
	end)
	seriesAsync({
		function (slot0)
			onDelayTick(slot0, 0.15)
		end,
		function (slot0_2)
			if #slot1_1.drops > 0 then
				slot0_1:emit(slot0_0.ON_DROP, {
					items = slot1_1.drops,
					removeFunc = function ()
						slot0_2()
					end
				})
			else
				slot0_2()
			end
		end
	}, function ()
		slot0_1:closeView()
	end)
end

slot0_0.OnGiveUpDone = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0_2)
			if #slot1_1.drops > 0 then
				slot0_1:emit(slot0_0.ON_DROP, {
					items = slot1_1.drops,
					removeFunc = function ()
						slot0_2()
					end
				})
			else
				slot0_2()
			end
		end
	}, function ()
		slot0_1:closeView()
	end)
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}

	slot0.tarotCard:Dispose()
	slot0:UnOverlayPanel(slot0._tf)
	existCall(slot0.contextData.onExit)
end

return slot0_0
