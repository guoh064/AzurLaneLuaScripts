slot0 = class("LanternRiddlesView")

slot0.Ctor = function(slot0, slot1)
	slot0.controller = slot1

	pg.DelegateInfo.New(slot0)
end

slot0.SetUI = function(slot0_1, slot1)
	local slot2, slot5
	slot0_1._tf = slot1
	slot0_1.questioneTFs = {}

	for slot5, slot6 in ipairs(pg.activity_event_question.all) do
		slot0_1.questioneTFs[slot6] = slot0_1._tf:Find("labels/label" .. slot5)
	end

	slot2 = slot0_1._tf
	slot0_1.mainPanel = slot2:Find("main")
	slot2 = slot0_1._tf
	slot2 = slot2:Find("time/Text")
	slot0_1.day = slot2:GetComponent(typeof(Text))
	slot2 = slot0_1.mainPanel
	slot2 = slot2:Find("frame/time")
	slot2:GetComponent(typeof(Text)).text = i18n("LanternRiddle_wait_time_tip")

	setActive(slot0_1.mainPanel, false)
	onButton(slot0_1, slot0_1.mainPanel, function ()
		slot0_1:HideMainPanel()
	end, SFX_PANEL)

	slot5 = slot0_1._tf

	onButton(slot0_1, slot5:Find("back"), function ()
		slot0_1.controller:ExitGame()
	end, SFX_PANEL)

	slot5 = slot0_1._tf

	onButton(slot0_1, slot5:Find("back/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.lanternRiddles_gametip.tip
		})
	end, SFX_PANEL)

	slot5 = slot0_1._tf

	onButton(slot0_1, slot5:Find("option"), function ()
		slot0_1.controller:ExitGameAndGoHome()
	end, SFX_PANEL)
end

slot0.UpdateDay = function(slot0, slot1)
	slot0.day.text = math.min(slot1, 7)
end

slot0.InitLanternRiddles = function(slot0_1, slot1)
	local slot7, slot9
	for slot5, slot6_1 in ipairs(slot1) do
		local slot8_1
		slot7 = slot0_1.questioneTFs[slot6_1.id]
		slot8_1 = slot6_1.isUnlock

		onButton(slot0_1, slot7, function ()
			if not slot8_1 then
				return
			end

			slot0_1:ShowMainPanel(slot6_1)
		end, SFX_PANEL)
		setActive(slot7:Find("finish"), slot6_1.isFinish)

		if LeanTween.isTweening(go(slot7)) then
			LeanTween.cancel(go(slot7))
		end

		slot9 = slot7:Find("image")

		if slot8_1 and not slot6_1.isFinish then
			LeanTween.rotateZ(go(slot7), 10, 2):setLoopPingPong(0):setFrom(0)
		end

		setActive(slot9, slot8_1)
	end
end

slot0.RefreshLanterRiddles = function(slot0, slot1)
	slot0:InitLanternRiddles(slot1)
end

slot0.ShowMainPanel = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot11, slot14
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.mainPanel)
	setActive(slot0_1.mainPanel, true)
	setActive(slot0_1.mainPanel:Find("frame/label_game"), slot1_1.type == 2)
	setActive(slot0_1.mainPanel:Find("frame/label_his"), slot1_1.type == 1)
	setText(slot0_1.mainPanel:Find("frame/Text"), slot1_1.text)
	slot0_1:UpdateMainPanelTime()

	slot2 = slot1_1.answers
	slot3 = slot0_1.mainPanel:Find("frame/answers")
	slot4 = slot1_1.isFinish

	for slot8_1 = 1, 4 do
		local slot10_1
		slot10_1 = slot2[slot8_1][2]
		slot11 = slot3:GetChild(slot8_1 - 1)

		setText(slot11:Find("Text"), slot2[slot8_1][1])

		slot14 = slot11

		setActive(slot11.Find(slot14, "right"), slot4 and slot8_1 == slot1_1.rightIndex)
		setActive(slot11:Find("false"), slot10_1)
		onButton(slot0_1, slot11, function ()
			if slot1_1.isFinish then
				return
			end

			if slot10_1 then
				return
			end

			if pg.TimeMgr.GetInstance():GetServerTime() < slot0_1.controller:GetLockTime() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("lanternRiddles_wait_for_reanswer"))

				return
			end

			slot0_1.controller:SelectAnswer(slot1_1.id, slot8_1)
		end, SFX_PANEL)
	end
end

slot0.UpdateMainPanelTime = function(slot0)
	slot0:RemoveTimer()

	slot2 = pg.TimeMgr.GetInstance():GetServerTime() <= slot0.controller:GetLockTime()

	setActive(slot0.mainPanel:Find("frame/time"), slot2)

	if slot2 then
		slot0:AddTimer()
	end
end

slot0.OnUpdateAnswer = function(slot0, slot1, slot2, slot3)
	local slot6
	slot5 = slot0.mainPanel:Find("frame/answers"):GetChild(slot2 - 1)

	setActive(slot5:Find("right"), slot3)
	setActive(slot5:Find("false"), not slot3)

	if not slot3 then
		slot0:UpdateMainPanelTime()
		pg.TipsMgr.GetInstance():ShowTips(i18n("lanternRiddles_answer_is_wrong"))
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("lanternRiddles_answer_is_right"))

		slot6 = slot0.questioneTFs[slot1.id]

		setActive(slot6:Find("finish"), slot1.isFinish)

		if LeanTween.isTweening(go(slot6)) then
			LeanTween.cancel(go(slot6))
		end
	end
end

slot0.HideMainPanel = function(slot0)
	slot0:RemoveTimer()
	setActive(slot0.mainPanel, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.mainPanel, slot0._tf)
end

slot0.AddTimer = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.controller:GetLockTime()
	slot2_1 = slot0_1.mainPanel:Find("frame/time/Text"):GetComponent(typeof(Text))
	slot0_1.timer = Timer.New(function ()
		local slot1
		slot1 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 <= 0 then
			slot0_1:RemoveTimer()
			setActive(slot0_1.mainPanel:Find("frame/time"), false)
		else
			slot2_1.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:RemoveTimer()
	slot0:HideMainPanel()
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
