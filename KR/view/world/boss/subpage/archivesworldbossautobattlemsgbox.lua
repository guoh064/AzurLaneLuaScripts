local slot0_0
slot0_0 = class("ArchivesWorldBossAutoBattleMsgbox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ArchivesWorldBossAutoBattleMsgUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.contentTxt = slot0._tf:Find("window/msg_panel/content/time"):GetComponent(typeof(Text))
	slot0.startBtn = slot0._tf:Find("window/btns/start")
	slot0.startTxt = slot0.startBtn:Find("pic"):GetComponent(typeof(Text))
	slot0.cancelBtn = slot0._tf:Find("window/btns/cancel")
	slot0.cancelTxt = slot0.cancelBtn:Find("pic"):GetComponent(typeof(Text))
	slot0.closeBtn = slot0._tf:Find("window/top/close")
	slot0.titleTxt = slot0._tf:Find("window/top/title"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("window/msg_panel/content/label"), i18n("world_boss_archives_stop_auto_battle_tip"))
	setText(slot0._tf:Find("window/msg_panel/label1"), i18n("world_boss_archives_stop_auto_battle_tip1"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		if slot0_1.OnNo then
			slot0_1.OnNo()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		if slot0_1.OnYes then
			slot0_1.OnYes()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:RemoveTimer()

	if slot1.onContent then
		slot0:AddTimer(slot1)
	else
		slot0.contentTxt.text = slot1.content
	end

	slot0.titleTxt.text = slot1.title
	slot0.OnYes = slot1.onYes
	slot0.OnNo = slot1.onNo

	setActive(slot0.cancelBtn, not slot1.noNo)

	slot0.startTxt.text = slot1.yesText or i18n("word_ok")
	slot0.cancelTxt.text = slot1.noText or i18n("word_cancel")
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = slot1_1.onContent()

		if slot0 == nil then
			slot0_1:Hide()
		end

		slot0_1.contentTxt.text = slot0
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:RemoveTimer()

	slot0.OnYes = nil
	slot0.OnNo = nil
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
