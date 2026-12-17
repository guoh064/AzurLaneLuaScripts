local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("FireworkFactoryView", import("..BaseMiniGameView"))
slot1_0 = Mathf

slot0_0.getUIName = function(slot0)
	return "FireworkFactoryUI"
end

slot0_0.preload = function(slot0, slot1)
	slot0._loader:StoreBundle("ui/fireworkfactoryui_atlas", slot1)
end

slot2_0 = 50
slot3_0 = {
	{
		color = "FFD26FFF",
		name = "na"
	},
	{
		color = "DE89ECFF",
		name = "k"
	},
	{
		color = "8F77DFFF",
		name = "rb"
	},
	{
		color = "70ad9f",
		name = "zn"
	},
	{
		color = "FF7069FF",
		name = "ca"
	},
	{
		color = "7faf6e",
		name = "cu"
	}
}
slot4_0 = {
	"s",
	"a",
	"b",
	"c"
}

slot0_0.TransformColor = function(slot0)
	return Color.New(tonumber(string.sub(slot0, 1, 2), 16) / 255, tonumber(string.sub(slot0, 3, 4), 16) / 255, tonumber(string.sub(slot0, 5, 6), 16) / 255)
end

slot0_0.init = function(slot0_1)
	local slot4
	slot0_1.top = slot0_1._tf:Find("top")
	slot0_1.plate = slot0_1._tf:Find("plate")
	slot0_1.storage = slot0_1._tf:Find("storage")
	slot0_1.dispenseView = slot0_1._tf:Find("top/dispenseView")

	setActive(slot0_1.dispenseView, false)

	slot0_1.resultWindow = slot0_1._tf:Find("top/resultwindow")

	setActive(slot0_1.resultWindow, false)

	slot0_1.btn_back = slot0_1.top:Find("noAdaptPanel/back")
	slot0_1.btn_help = slot0_1.top:Find("noAdaptPanel/title/help")
	slot0_1.timesText = slot0_1.top:Find("times/text")
	slot0_1.ballPlate = slot0_1.plate:Find("ball_plate")
	slot0_1.plateRings = {}

	for slot4 = 1, 3 do
		table.insert(slot0_1.plateRings, slot0_1.ballPlate:GetChild(slot4))
	end

	slot0_1.btn_load = slot0_1.plate:Find("btn_load")
	slot0_1.ballSelectPanel = slot0_1.plate:Find("panel/layout")
	slot0_1.ballSelects = CustomIndexLayer.Clone2Full(slot0_1.ballSelectPanel, 3)
	slot0_1.ballSelectStatus = {
		0,
		0,
		0
	}
	slot0_1.lastSelectedBall = nil
	slot0_1.ballStoragePanel = slot0_1.storage:Find("house/layout")
	slot0_1.ballStorages = CustomIndexLayer.Clone2Full(slot0_1.ballStoragePanel, 6)
	slot0_1.screen_mask = slot0_1._tf:Find("mask")
	slot0_1.btn_next = slot0_1._tf:Find("Button")
	slot0_1.btn_next_text = slot0_1.btn_next:Find("Image")
	slot0_1.desc_dispense = slot0_1.dispenseView:Find("intro/Scroll View/Viewport/text")

	setText(slot0_1.desc_dispense, i18n("help_firework_produce"))

	slot0_1.btn_dispenseBG = slot0_1.dispenseView:Find("bg")
	slot0_1.btn_hammer = slot0_1.dispenseView:Find("container/Button")
	slot0_1.btn_hammer_text = slot0_1.btn_hammer:Find("text")
	slot0_1.slider_powder = slot0_1.dispenseView:Find("container/Slider/Fill Area"):GetComponent(typeof(Slider))
	slot4 = Slider
	slot0_1.slider_progress = slot0_1.dispenseView:Find("progress/Slider"):GetComponent(typeof(slot4))
	slot0_1.slider_progress_bg = slot0_1.dispenseView:Find("progress/Slider/Background/progressdi")
	slot0_1.slider_bubble = slot0_1.dispenseView:Find("container/Slider/Fill Area/Fill/handler/bubble")
	slot0_1.slider_bubble_text = slot0_1.slider_bubble:Find("text")
	slot0_1.progress_width = slot0_1.dispenseView:Find("progress/Slider/Handle Slide Area").rect.width
	slot0_1.progress_sub_mark_1 = slot0_1.dispenseView:Find("progress/Slider/Handle Slide Area/submark1")
	slot0_1.progress_sub_mark_2 = slot0_1.dispenseView:Find("progress/Slider/Handle Slide Area/submark2")
	slot0_1.progress_dis = {}

	for slot4 = 0, slot0_1.slider_progress_bg.childCount - 1 do
		table.insert(slot0_1.progress_dis, slot0_1.slider_progress_bg:GetChild(slot4))
	end

	slot0_1.result_digits = {}

	slot0_1._loader:GetPrefab("ui/light01", "", true, function (slot0)
		tf(slot0):SetParent(slot0_1.dispenseView, false)
		slot0:SetActive(false)

		slot0_1.effect_light = slot0
	end)

	slot0_1.result_bg = slot0_1.resultWindow:Find("bg")
	slot0_1.result_desc = slot0_1.resultWindow:Find("window/Text")

	setText(slot0_1.result_desc, i18n("result_firework_produce"))

	slot0_1.btn_result_confirm = slot0_1.resultWindow:Find("window/button")
	slot0_1.result_pingjia = slot0_1.resultWindow:Find("window/pingjia"):GetComponent("Image")
	slot0_1.flagStart = false
	slot0_1.flagDispense = false
	slot0_1.progressDispense = 0
end

slot0_0.SetSprite = function(slot0, slot1, slot2)
	slot0:SetImageSprite(slot1:GetComponent("Image"), slot2)
end

slot0_0.SetImageSprite = function(slot0, slot1_1, slot2)
	local slot3, slot4, slot7
	slot3 = tf(slot1_1)
	slot4 = slot0._loader

	slot4:RemoveInst(slot3)

	slot4 = slot0._loader
	slot7 = slot0._loader

	slot4:RegisterInst(slot3, slot7:GetAsset("ui/fireworkfactoryui_atlas", slot2, typeof(Sprite), false, function (slot0)
		slot1_1.sprite = slot0
	end))
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot3, slot5, slot4_1
	onButton(slot0_1, slot0_1.btn_back, function ()
		local slot0
		if slot0_1.flagDispense then
			slot0_1:ExitDispenseView()
		elseif slot0_1:CheckpowderDispensed() and slot0_1.flagStart then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("tips_firework_exit"),
				onYes = function ()
					slot0_1:emit(slot0_0.ON_BACK_PRESSED)
				end
			})
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end)
	onButton(slot0_1, slot0_1.btn_dispenseBG, function ()
		slot0_1:ExitDispenseView()
	end)
	onButton(slot0_1, slot0_1.btn_help, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_xinnian2022_firework.tip
		})
	end)
	onButton(slot0_1, slot0_1.btn_next, function ()
		if not slot0_1.flagStart then
			slot0_1.flagStart = true

			slot0_1:UpdateNextBtn()
		elseif slot0_1:CheckballLoaded() then
			slot0_1:EnterDispenseView()
		end
	end)
	onButton(slot0_1, slot0_1.btn_hammer, function ()
		local slot0
		slot0 = slot0_1.progressDispense

		if slot0 == 0 then
			slot0_1:ResetHammerAnim()
			slot0_1:FindNextPowderProgress()
			slot0_1:UpdateContainer()
		elseif slot0 == 1 then
			slot0_1.result_digits[1] = slot0_1.slider_powder.value * 100

			slot0_1:FindandStopProgress()
			slot0_1:UpdateContainer()
		elseif slot0 == 2 then
			slot0_1.result_digits[2] = slot0_1.slider_powder.value * 100

			slot0_1:FindandStopProgress()
			slot0_1:UpdateContainer()
		elseif slot0 == 3 then
			slot0_1.result_digits[3] = slot0_1.slider_powder.value * 100

			slot0_1:FindandStopProgress()
			slot0_1:UpdateContainer()
		end
	end)
	onButton(slot0_1, slot0_1.btn_result_confirm, function ()
		slot0_1:ShowResult()
	end)

	slot4_1 = function()
		slot0_1:ShowResult()
	end

	onButton(slot0_1, slot0_1.result_bg, slot4_1)

	for slot4_1 = 1, #slot0_1.ballStorages do
		slot5 = slot0_1.ballStorages[slot4_1]

		slot0_1:UpdateBall(slot5, slot4_1)
		onButton(slot0_1, slot5:Find("mask"), function ()
			if not slot0_1.lastSelectedBall or slot0_1.lastSelectedBall <= 0 then
				return
			end

			slot0_1.ballSelectStatus[slot0_1.lastSelectedBall] = slot4_1

			slot0_1:UpdateRing(slot0_1.lastSelectedBall, slot4_1)
			slot0_1:UpdateBall(slot0_1.ballSelects[slot0_1.lastSelectedBall]:Find("ball"), slot4_1)
			slot0_1:UdpateSelectedBall(slot0_1.lastSelectedBall + 1)
			slot0_1:UpdateNextBtn()
		end)
	end

	for slot4_1 = 1, #slot0_1.ballSelects do
		slot5 = slot0_1.ballSelects[slot4_1]

		slot0_1:UpdateBall(slot5:Find("ball"), 0)
		slot0_1:UpdateRing(slot4_1, 0)
		onButton(slot0_1, slot5:Find("mask"), function ()
			slot0_1.ballSelectStatus[slot4_1] = 0

			slot0_1:UpdateBall(slot0_1.ballSelects[slot4_1]:Find("ball"), 0)
			slot0_1:UpdateRing(slot4_1, 0)
			slot0_1:UdpateSelectedBall(slot4_1)
			slot0_1:UpdateNextBtn()
		end)
	end

	slot0_1:ResetView()
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.top)

	slot2 = slot0_1:GetMGData():GetSimpleValue("score_reference")
	slot3 = {
		0
	}

	for slot7, slot8 in ipairs(slot2) do
		slot3[#slot2 - slot7 + 2] = slot8[1]
		slot3[#slot2 + slot7 + 1] = slot8[2]
	end

	slot3[#slot3] = 300

	for slot7 = 1, #slot3 - 1 do
		slot0_1.progress_dis[slot7].anchorMin = Vector2(slot3[slot7] / 300, 0)
		slot0_1.progress_dis[slot7].anchorMax = Vector2(slot3[slot7 + 1] / 300, 1)
		slot0_1.progress_dis[slot7].sizeDelta = Vector2.zero
	end
end

slot0_0.UpdateNextBtn = function(slot0)
	local slot3
	if not slot0.flagStart then
		slot1 = "dispense_ready"
		slot3 = slot0:GetMGData():GetRuntimeData("elements")

		if slot3 and #slot3 > 3 and slot3[4] == SummerFeastScene.GetCurrentDay() then
			slot1 = "dispense_retry"
		end

		slot0:SetSprite(slot0.btn_next_text, slot1)
	else
		slot0:SetSprite(slot0.btn_next_text, "dispense_confirm")
	end

	setActive(slot0.screen_mask, not slot0.flagStart)
	setButtonEnabled(slot0.btn_next, not slot0.flagStart or slot0:CheckballLoaded())
end

slot0_0.UpdateDispenseBtn = function(slot0)
	local slot1
	slot1 = slot0:CheckpowderDispensed()

	slot0:SetImageSprite(slot0.btn_load_img, slot1 and "btn_loadcompleted" or "btn_load")
	slot0:SetSprite(slot0.btn_load_text, slot1 and "load_completed" or "load_ready")
	setButtonEnabled(slot0.btn_load, not slot1)
end

slot5_0 = {
	"start",
	"first_time",
	"second_time",
	"third_time",
	"finish_time"
}

slot0_0.FindandStopProgress = function(slot0_1)
	local slot2, slot6, slot7, slot1_1, slot3_1, slot4_1, slot5_1
	slot0_1:StopHammerAnim()
	setButtonEnabled(slot0_1.btn_hammer, false)
	setButtonEnabled(slot0_1.btn_dispenseBG, false)
	setText(slot0_1.slider_bubble_text, math.ceil(slot0_1.result_digits[#slot0_1.result_digits]) .. "%")
	setActive(slot0_1.slider_bubble, true)
	setActive(slot0_1.effect_light, true)

	slot0_1.progressDispense = #slot0_1.result_digits >= 3 and 4 or 0
	slot1_1 = 0

	for slot5_1 = 1, 3 do
		slot6 = slot0_1.result_digits[slot5_1]

		if slot6 then
			slot1_1 = slot1_1 + slot6
		end
	end

	slot2 = 0

	for slot6 = 1, #slot0_1.result_digits - 1 do
		slot7 = slot0_1.result_digits[slot6]

		if slot7 then
			slot2 = slot2 + slot7

			if slot6 == 1 then
				setActive(slot0_1.progress_sub_mark_1, true)

				slot0_1.progress_sub_mark_1.anchoredPosition = Vector2(slot0_1.progress_width * slot2 / 300, 27)
			elseif slot6 == 2 then
				setActive(slot0_1.progress_sub_mark_2, true)

				slot0_1.progress_sub_mark_2.anchoredPosition = Vector2(slot0_1.progress_width * slot2 / 300, 27)
			end
		end
	end

	slot3_1 = slot0_1.slider_bubble.transform.position
	slot4_1 = slot0_1.slider_progress.transform.position
	slot5_1 = slot0_1.slider_progress.value
	slot6 = LeanTween.value(slot0_1.slider_progress.gameObject, 0, 1, 1.5)
	slot6 = slot6:setEase(LeanTweenType.linear)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.slider_progress.value = slot1_0.Lerp(slot5_1, slot1_1 / 300, slot0)

		if slot0_1.effect_light then
			slot0_1.effect_light.transform.position = Vector3.Lerp(slot3_1, slot4_1, slot0 * 3) - Vector3(0, 0, 2)

			if slot0 * 3 > 1 then
				setActive(slot0_1.effect_light, false)
			end
		end
	end))
	slot0_1.progressAnim = slot6:setOnComplete(System.Action(function ()
		setButtonEnabled(slot0_1.btn_hammer, true)
		setButtonEnabled(slot0_1.btn_dispenseBG, true)

		if slot0_1.progressDispense > 3 then
			slot0_1:FindNextPowderProgress()
		end
	end))
end

slot0_0.FindNextPowderProgress = function(slot0)
	slot0.progressDispense = #slot0.result_digits + 1

	if slot0.progressDispense > 3 then
		slot0:StopHammerAnim()
		setButtonEnabled(slot0.btn_hammer, false)
		slot0:ShowResultWindow()
	end
end

slot0_0.ShowResultWindow = function(slot0)
	local slot2, slot3, slot4
	if #slot0.result_digits < 3 then
		return
	end

	setActive(slot0.resultWindow, true)

	slot2 = slot0:GetMGData():GetSimpleValue("score_reference")
	slot3 = 0

	for slot7 = 1, 3 do
		slot3 = slot3 + slot0.result_digits[slot7]
	end

	slot4 = 4

	for slot8, slot9 in ipairs(slot2) do
		if slot9[1] <= slot3 and slot3 <= slot9[2] then
			slot4 = slot8

			break
		end
	end

	if slot4 <= 0 then
		return
	end

	slot0:SetImageSprite(slot0.result_pingjia, slot4_0[slot4])
end

slot0_0.ShowResult = function(slot0)
	if slot0:GetMGHubData().count <= 0 then
		slot0:AfterResult()
	else
		slot0:GetReward()
	end

	setActive(slot0.resultWindow, false)
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetMGHubData()
	slot3 = slot2.ultimate == 0 and slot2:getConfig("reward_need") <= slot2.usedtime

	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE and slot3 then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot2.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	elseif slot1.cmd == MiniGameOPCommand.CMD_ULTIMATE then
		slot0:AfterResult()
	else
		slot0:AfterResult()
	end
end

slot0_0.AfterResult = function(slot0_1)
	local slot2
	slot2 = Clone(slot0_1.ballSelectStatus)

	table.insert(slot2, SummerFeastScene.GetCurrentDay())
	slot0_1:StoreDataToServer(slot2)
	onNextTick(function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
end

slot0_0.reset = function(slot0)
	slot0:ExitDispenseView()

	slot0.flagStart = false
	slot0.flagDispense = false
	slot0.progressDispense = 0
	slot0.result_digits = {}

	slot0:ResetView()
	slot0:UpdateNextBtn()
end

slot0_0.GetReward = function(slot0)
	local slot3, slot4
	if #slot0.result_digits < 3 then
		return
	end

	slot2 = slot0:GetMGData():GetSimpleValue("score_reference")
	slot3 = 0

	for slot7 = 1, 3 do
		slot3 = slot3 + slot0.result_digits[slot7]
	end

	slot4 = 4

	for slot8, slot9 in ipairs(slot2) do
		if slot9[1] <= slot3 and slot3 <= slot9[2] then
			slot4 = slot8

			break
		end
	end

	if slot4 <= 0 then
		return
	end

	slot0:SendSuccess(slot4)
end

slot0_0.ResetHammerAnim = function(slot0_1)
	if slot0_1.hammerAnim then
		slot0_1:StopHammerAnim()
	end

	setActive(slot0_1.slider_bubble, false)

	slot0_1.hammerAnim = LeanTween.value(slot0_1.slider_powder.gameObject, 0, 1, (slot0_1:GetMGData():GetSimpleValue("roundTime") or slot2_0) / 100 * 2):setEase(LeanTweenType.linear):setLoopPingPong():setOnUpdate(System.Action_float(function (slot0)
		slot0_1.slider_powder.value = slot0
	end))
end

slot0_0.StopHammerAnim = function(slot0)
	if not slot0.hammerAnim then
		return
	end

	LeanTween.cancel(slot0.hammerAnim.uniqueId)

	slot0.hammerAnim = nil
end

slot0_0.UpdateContainer = function(slot0)
	local slot1, slot2, slot7
	slot0:SetSprite(slot0.btn_hammer_text, slot5_0[slot0.progressDispense + 1])

	slot1 = 0
	slot2 = true

	for slot6 = 1, 3 do
		slot7 = slot0.result_digits[slot6]
		slot2 = slot2 and slot7 ~= nil

		if slot7 then
			slot1 = slot1 + slot7
		end
	end

	slot0.slider_progress.value = slot1 / 300
end

slot0_0.StopProgressAnim = function(slot0)
	if not slot0.progressAnim then
		return
	end

	LeanTween.cancel(slot0.progressAnim.uniqueId)

	slot0.progressAnim = nil
end

slot0_0.CheckballLoaded = function(slot0)
	return _.all(slot0.ballSelectStatus, function (slot0)
		return slot0 > 0
	end)
end

slot0_0.CheckpowderDispensed = function(slot0)
	return #slot0.result_digits >= 3
end

slot0_0.UpdateBall = function(slot0, slot1, slot2)
	setActive(slot1, slot2 > 0)

	if slot2 <= 0 then
		return
	end

	slot1:GetComponent("Image").color = slot0.TransformColor(slot3_0[slot2].color)

	slot0:SetSprite(slot1:Find("symbol"), slot3_0[slot2].name)
end

slot0_0.UpdateRing = function(slot0, slot1, slot2)
	local slot3
	if slot1 <= 0 or slot1 > 3 then
		return
	end

	slot3 = slot0.plateRings[slot1]

	setActive(slot3, slot2 > 0)

	if slot2 <= 0 then
		return
	end

	slot3:GetComponent("Image").color = slot0.TransformColor(slot3_0[slot2].color)
end

slot0_0.ResetView = function(slot0)
	local slot3, slot8
	_.each(slot0.plateRings, function (slot0)
		setActive(slot0, false)
	end)
	_.each(slot0.ballSelects, function (slot0)
		setActive(slot0:Find("ball"), false)
		setActive(slot0:Find("selected"), false)
	end)
	setText(slot0.timesText, slot0:GetMGHubData().count)

	slot3 = slot0:GetMGData():GetRuntimeData("elements")

	if slot3 and #slot3 > 3 and slot3[4] == SummerFeastScene.GetCurrentDay() then
		for slot7 = 1, 3 do
			slot8 = slot3[slot7]
			slot0.ballSelectStatus[slot7] = slot8

			if slot8 > 0 then
				slot0:UpdateRing(slot7, slot8)
				slot0:UpdateBall(slot0.ballSelects[slot7]:Find("ball"), slot8)
			end
		end
	end

	slot0:UdpateSelectedBall(1)
	slot0:UpdateNextBtn()
	setActive(slot0.slider_bubble, false)
	setActive(slot0.progress_sub_mark_1, false)
	setActive(slot0.progress_sub_mark_2, false)
end

slot0_0.UdpateSelectedBall = function(slot0, slot1)
	if slot1 <= 0 or slot1 > 3 then
		return
	end

	if slot0.lastSelectedBall then
		if slot0.lastSelectedBall == slot1 then
			return
		end

		setActive(slot0.ballSelects[slot0.lastSelectedBall]:Find("selected"), false)
	end

	setActive(slot0.ballSelects[slot1]:Find("selected"), true)

	slot0.lastSelectedBall = slot1
end

slot0_0.EnterDispenseView = function(slot0)
	setActive(slot0.dispenseView, true)

	slot0.flagDispense = true
	slot0.progressDispense = #slot0.result_digits >= 3 and 4 or 0

	slot0:UpdateContainer()

	slot0.slider_powder.value = 0
end

slot0_0.ExitDispenseView = function(slot0)
	if not slot0.flagDispense then
		return
	end

	slot0:UpdateNextBtn()
	slot0:StopHammerAnim()
	slot0:StopProgressAnim()

	slot0.progressDispense = 0

	setActive(slot0.dispenseView, false)
	setButtonEnabled(slot0.btn_hammer, true)
	setText(slot0.timesText, slot0:GetMGHubData().count)
	setActive(slot0.slider_bubble, false)

	if slot0.effect_light then
		setActive(slot0.effect_light, false)
	end

	slot0.flagDispense = false
end

slot0_0.willExit = function(slot0)
	slot0:ExitDispenseView()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.top, slot0._tf)

	if slot0.OPTimer then
		slot0.OPTimer:Stop()

		slot0.OPTimer = nil
	end
end

return slot0_0
