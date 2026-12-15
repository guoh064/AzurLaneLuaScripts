local slot0, slot1_0, slot2_0
slot0 = class("TowerClimbingView")

slot1_0 = function(slot0, slot1_1, slot2_1)
	local slot3
	slot3 = GetOrAddComponent(slot0, "EventTriggerListener")

	slot3:AddPointDownFunc(function (slot0, slot1)
		if slot1_1 then
			slot1_1()
		end
	end)
	slot3:AddPointUpFunc(function (slot0, slot1)
		if slot2_1 then
			slot2_1()
		end
	end)
end

slot2_0 = function(slot0)
	slot1 = GetOrAddComponent(slot0, "EventTriggerListener")

	slot1:RemovePointDownFunc()
	slot1:RemovePointUpFunc()
end

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.controller = slot1
	slot0.roomTip = pg.gametip.towerclimbing_gametip.tip
end

slot0.SetUI = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.overView = findTF(slot0._tf, "overview")
	slot0.gameView = findTF(slot0._tf, "AD")
	slot0.maps = {
		findTF(slot0._tf, "overview/maps/1"),
		findTF(slot0._tf, "overview/maps/2"),
		findTF(slot0._tf, "overview/maps/3")
	}
	slot0.exitGameBtn = findTF(slot0.gameView, "back")
	slot0.jumpBtn = findTF(slot0.gameView, "prints/right_btn_layout/up")
	slot0.leftLayout = findTF(slot0.gameView, "prints/left_btn_layout")
	slot0.moveBtn = findTF(slot0.leftLayout, "move_btn")
	slot0.quitPanel = findTF(slot0._tf, "quit_panel")
	slot0.quitPanelCancelBtn = slot0.quitPanel:Find("frame/cancel")
	slot0.quitPanelCconfirmBtn = slot0.quitPanel:Find("frame/confirm")
	slot0.resultPanel = findTF(slot0._tf, "result_panel")
	slot0.resultPanelScoreTxt = slot0.resultPanel:Find("frame/curr/Text"):GetComponent(typeof(Text))
	slot0.resultPanelHScoreTxt = slot0.resultPanel:Find("frame/higtest/Text"):GetComponent(typeof(Text))
	slot0.resultPanelEndBtn = slot0.resultPanel:Find("frame/cancel")
	slot0.helpBtn = slot0._tf:Find("overview/logo/help")
	slot0.enterPanel = slot0._tf:Find("enter_panel")
	slot0.enterPanelTxt = slot0.enterPanel:Find("Text"):GetComponent(typeof(Text))

	slot0:ResetParams()
end

slot0.OnEnter = function(slot0_1, slot1)
	local slot6, slot5_1
	setActive(slot0_1.overView, true)
	setActive(slot0_1.gameView, false)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1.roomTip
		})
	end, SFX_PANEL)

	slot5_1 = function()
		slot0_1:ShowQuitPanel()
	end

	slot6 = SFX_PANEL

	onButton(slot0_1, slot0_1.exitGameBtn, slot5_1, slot6)

	for slot5_1, slot6 in ipairs(slot0_1.maps) do
		onButton(slot0_1, slot6, function ()
			slot0_1.controller:StartGame(slot5_1)
		end, SFX_PANEL)
	end
end

slot0.DoEnter = function(slot0_1, slot1_1)
	local slot2_1
	setActive(slot0_1.overView, false)
	setActive(slot0_1.gameView, true)

	slot0_1.inDownCnt = true

	slot0_1:ActivePanel(slot0_1.enterPanel, true)

	slot2_1 = 4
	slot0_1.timer = Timer.New(function ()
		slot2_1 = slot2_1 - 1

		if slot2_1 == 3 then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_STEP_PILE_COUNTDOWN)
		end

		slot0_1.enterPanelTxt.text = slot2_1

		if slot2_1 == 0 then
			slot1_1()
			slot0_1:ActivePanel(slot0_1.enterPanel, false)
			slot0_1.timer:Stop()

			slot0_1.timer = nil
			slot0_1.inDownCnt = nil
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.OnStartGame = function(slot0_1)
	slot1_0(slot0_1.jumpBtn, function ()
		slot0_1.controller:PlayerJump()
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
	end)
	slot0_1:OnSlip(slot0_1.moveBtn, function ()
		slot0_1.rightOffse = 0.06
		slot0_1.leftOffse = 0
	end, function ()
		slot0_1.rightOffse = 0
		slot0_1.leftOffse = -0.06
	end, function ()
		slot0_1.rightOffse = 0
		slot0_1.leftOffse = 0
	end, function ()
		slot0_1.rightOffse = 0
		slot0_1.leftOffse = 0
	end)
end

slot0.OnSlip = function(slot0, slot1, slot2_1, slot3_1, slot4_1, slot5_1)
	local slot6, slot7, slot8_1, slot9_1, slot10_1, slot11_1
	slot6 = GetOrAddComponent(slot1, "EventTriggerListener")
	slot7 = GameObject.Find("UICamera")
	slot7 = slot7:GetComponent("Camera")
	slot8_1 = slot7:WorldToScreenPoint(slot0.leftLayout.position)
	slot9_1 = 0
	slot10_1 = 10

	slot11_1 = function(slot0, slot1)
		slot9_1 = slot1.position.x - slot8_1.x

		if slot9_1 < -slot10_1 then
			if slot3_1 then
				slot3_1()
			end
		elseif slot10_1 < slot9_1 then
			if slot2_1 then
				slot2_1()
			end
		elseif slot5_1 then
			slot5_1()
		end
	end

	slot6:AddPointDownFunc(function (slot0, slot1)
		slot9_1 = 0

		slot11_1(slot0, slot1)
	end)
	slot6:AddDragFunc(slot11_1)
	slot6:AddPointUpFunc(function (slot0, slot1)
		slot9_1 = 0

		if slot4_1 then
			slot4_1()
		end
	end)
end

slot0.ClearSlip = function(slot0, slot1)
	slot2 = GetOrAddComponent(slot1, "EventTriggerListener")

	slot2:RemovePointDownFunc()
	slot2:RemovePointUpFunc()
	slot2:RemoveDragFunc()
end

slot0.Update = function(slot0)
	slot0:AddDebugInput()

	slot0.hrzOffse = slot0.leftOffse + slot0.rightOffse

	slot0.controller:OnStickChange(slot0.hrzOffse)
end

slot0.AddDebugInput = function(slot0)
	if IsUnityEditor then
		if Input.GetKeyDown(KeyCode.A) then
			slot0.leftOffse = -0.06
		end

		if Input.GetKeyUp(KeyCode.A) then
			slot0.leftOffse = 0
		end

		if Input.GetKeyDown(KeyCode.D) then
			slot0.rightOffse = 0.06
		end

		if Input.GetKeyUp(KeyCode.D) then
			slot0.rightOffse = 0
		end

		if Input.GetKeyDown(KeyCode.Space) then
			slot0.controller:PlayerJump()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
		end
	end
end

slot0.OnCreateMap = function(slot0, slot1, slot2)
	slot0.map = TowerClimbingMap.New(slot0, slot1)

	slot0.map:Init(slot2)
end

slot0.ResetParams = function(slot0)
	slot0.leftOffse = 0
	slot0.rightOffse = 0
	slot0.hrzOffse = 0
end

slot0.OnEndGame = function(slot0, slot1, slot2, slot3)
	slot0:ResetParams()
	removeOnButton(slot0.jumpBtn)
	slot0:ShowResultPanel(slot1, slot2, slot3)
end

slot0.OnExitGame = function(slot0)
	setActive(slot0.overView, true)
	setActive(slot0.gameView, false)

	if slot0.map then
		slot0.map:Dispose()
	end
end

slot0.ShowQuitPanel = function(slot0_1)
	slot0_1:ActivePanel(slot0_1.quitPanel, true)
	onButton(slot0_1, slot0_1.quitPanelCconfirmBtn, function ()
		slot0_1:ActivePanel(slot0_1.quitPanel, false)
		slot0_1.controller:EndGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.quitPanelCancelBtn, function ()
		slot0_1:ActivePanel(slot0_1.quitPanel, false)
	end, SFX_PANEL)
end

slot0.ShowResultPanel = function(slot0_1, slot1, slot2, slot3)
	slot0_1:ActivePanel(slot0_1.resultPanel, true)

	slot0_1.resultPanelScoreTxt.text = slot1

	if slot0_1.highScores and slot3 <= #slot0_1.highScores then
		slot0_1.resultPanelHScoreTxt.text = slot0_1.highScores[slot3]
	else
		slot0_1.resultPanelHScoreTxt.text = slot2
	end

	onButton(slot0_1, slot0_1.resultPanelEndBtn, function ()
		slot0_1:ActivePanel(slot0_1.resultPanel, false)
		slot0_1.controller:ExitGame()
	end, SFX_PANEL)
end

slot0.SetHighScore = function(slot0, slot1)
	slot0.highScores = slot1
end

slot0.setRoomTip = function(slot0, slot1)
	slot0.roomTip = slot1
end

slot0.ActivePanel = function(slot0, slot1, slot2)
	if slot2 then
		pg.UIMgr.GetInstance():BlurPanel(slot1)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot1, slot0._tf)
	end

	setActive(slot1, slot2)
end

slot0.onBackPressed = function(slot0)
	if slot0.inDownCnt then
		return true
	end

	if slot0.controller.IsStarting then
		slot0:ShowQuitPanel()

		return true
	end

	if isActive(slot0.resultPanel) then
		slot0:ActivePanel(slot0.resultPanel, false)
		slot0.controller:ExitGame()

		return true
	end

	return false
end

slot0.Dispose = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot2_0(slot0.jumpBtn)
	slot0:ClearSlip(slot0.moveBtn)
	pg.DelegateInfo.Dispose(slot0)

	if slot0.map then
		slot0.map:Dispose()
	end
end

return slot0
