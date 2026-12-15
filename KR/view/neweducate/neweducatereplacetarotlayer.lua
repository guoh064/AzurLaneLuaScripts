local slot0_0
slot0_0 = class("NewEducateReplaceTarotLayer", import("view.newEducate.base.NewEducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewEducateReplaceTarotUI"
end

slot0_0.init = function(slot0)
	setText(slot0._tf:Find("title"), i18n("child2_replace_title"))
	setText(slot0._tf:Find("tip"), i18n("child2_replace_tip"))

	slot0.toggleTF = slot0._tf:Find("toggle")

	setText(slot0.toggleTF:Find("Text"), i18n("child2_show_detail_desc"))

	slot0.oldTF = slot0._tf:Find("old")
	slot0.oldCard = NewEducateTarotCard.New(slot0.oldTF)
	slot0.newTF = slot0._tf:Find("new")
	slot0.newCard = NewEducateTarotCard.New(slot0.newTF)
	slot0.cancelBtn = slot0._tf:Find("cancel_btn")

	setText(slot0.cancelBtn:Find("Text"), i18n("child2_replace_cancel"))

	slot0.sureBtn = slot0._tf:Find("sure_btn")

	setText(slot0.sureBtn:Find("Text"), i18n("child2_replace_sure"))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:BlurPanel(slot0_1._tf, {
		groupDelta = 3
	})
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1.state:SetHoldId(slot0_1.oldId)
		slot0_1:CheckState()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		slot0_1.state:SetHoldId(slot0_1.newId)
		slot0_1:CheckState()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.toggleTF, function (slot0)
		NewEducateHelper.SetTarotDeatilDescData(slot0)
		slot0_1.oldCard:UpdateDescMode(slot0)
		slot0_1.newCard:UpdateDescMode(slot0)
	end, SFX_PANEL)
	slot0_1:UpdateView()
	triggerToggle(slot0_1.toggleTF, NewEducateHelper.IsShowTarotDeatilDesc())
end

slot0_0.UpdateView = function(slot0)
	slot0.state = getProxy(NewEducateProxy):GetCurChar():GetFSM():GetPriorityState()
	slot0.oldId = slot0.state:GetHoldId()

	if slot0.oldId == 0 then
		slot0.oldId = slot0.contextData.char:GetTarotId()
	end

	slot0.newId = slot0.state:GetFirstId()

	slot0.oldCard:Update(slot0.oldId, NewEducateTarotCard.TYPE.CURRENT)
	slot0.newCard:Update(slot0.newId, NewEducateTarotCard.TYPE.REPLACE)
	triggerToggle(slot0.toggleTF, false)
end

slot0_0.CheckState = function(slot0)
	slot0.state:PopId()

	if slot0.state:IsFinish() then
		slot0:emit(NewEducateReplaceTarotMediator.ON_REPLACE_TAROT, slot0.state:GetHoldId() == slot0.contextData.char:GetTarotId() and 0 or slot0.state:GetHoldId())
	else
		slot0:closeView()
	end
end

slot0_0.OnReplaceDone = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0)
			slot0_1._tf:GetComponent(typeof(Animation)):Play("Anim_NewEducateReplaceTarotUI_cliek")
			onDelayTick(slot0, 0.4)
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

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	slot0.oldCard:Dispose()
	slot0.newCard:Dispose()
	slot0:UnOverlayPanel(slot0._tf)
	existCall(slot0.contextData.onExit)
end

return slot0_0
