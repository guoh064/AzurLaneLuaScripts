local slot0_0
slot0_0 = class("MallSettleBox", import("view.base.BaseSubView"))
slot0_0.SILDER_TIME = 2
slot0_0.DIALOGUE_PROGRESS = 0.5
slot0_0.DIALOGUE_INTERVAL_TIME = 0.5
slot0_0.STAFF_CHANGE_INTERVAL = 0.2
slot0_0.STAFF_BODY_CNT = 4
slot0_0.STAFF_CLOTHES_CNT = 6
slot0_0.STAFF_FACE_CNT = 5

slot0_0.getUIName = function(slot0)
	return "MallSettleBox"
end

slot0_0.OnLoaded = function(slot0)
	setText(slot0.uiSummaryText, i18n("mall_summary_btn"))
	setText(slot0._tf:Find("window/tip"), i18n("word_click_to_close"))
	setActive(slot0.uiDialogueTpl, false)
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSummaryBtn, function ()
		slot0_1:emit(MallMediator.OPEN_SUMMARY_BOX)
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	local slot3
	slot0_0.super.Show(slot0_1)

	slot3 = pg.UIMgr.GetInstance()

	slot3:BlurPanel(slot0_1._tf)

	slot0_1.onHide = slot2
	slot0_1.level = slot1

	slot0_1:ShowAnim()
	setSlider(slot0_1.uiSliderTF, 0, 1, 0)

	slot0_1.isShowEvaluate = false
	slot3 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.uiSliderTF), 0, 1, slot0_0.SILDER_TIME)

	slot3:setOnUpdate(System.Action_float(function (slot0)
		if not slot0_1.isShowEvaluate and slot0_0.DIALOGUE_PROGRESS < slot0 then
			slot0_1.isShowEvaluate = true

			slot0_1:ChangeToEvaluate()
		end

		setSlider(slot0_1.uiSliderTF, 0, 1, slot0)
	end))
end

slot0_0.ShowAnim = function(slot0)
	setText(slot0.uiTitleText, i18n("mall_open_title"))
	setActive(slot0.uiAnimTF, true)
	setActive(slot0.uiDialogueTF, false)
	setActive(slot0.uiSummaryBtn, false)
	slot0:StartTimer()
end

slot0_0.ShowRandomShowStaff = function(slot0)
	local slot2, slot3
	slot2 = math.random(1, slot0_0.STAFF_CLOTHES_CNT)
	slot3 = math.random(1, slot0_0.STAFF_FACE_CNT)

	GetImageSpriteFromAtlasAsync("ui/mallstafftpl_atlas", "body" .. math.random(1, slot0_0.STAFF_BODY_CNT), slot0.uiStaffTF:Find("body"))
	GetImageSpriteFromAtlasAsync("ui/mallstafftpl_atlas", "clothes" .. slot2, slot0.uiStaffTF:Find("clothes"))
	GetImageSpriteFromAtlasAsync("ui/mallstafftpl_atlas", "face" .. slot3, slot0.uiStaffTF:Find("face"))
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1:StopTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:ShowRandomShowStaff()
	end, slot0_0.STAFF_CHANGE_INTERVAL, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.ChangeToEvaluate = function(slot0_1)
	local slot1, slot2, slot3, slot4_1, slot5_1
	if slot0_1.isInDialogue then
		return
	end

	slot0_1:StopTimer()
	setText(slot0_1.uiTitleText, i18n("mall_evaluate_title"))
	setActive(slot0_1.uiAnimTF, false)
	removeAllChildren(slot0_1.uiDialogueContentTF)
	setActive(slot0_1.uiDialogueTF, true)

	slot1 = {}
	slot2 = MallLevel.GetShowInfos(slot0_1.level)
	slot3 = pg.ship_skin_template[slot2.skinId]
	slot4_1 = slot3.name
	slot5_1 = "squareicon/" .. slot3.prefab

	for slot9, slot10_1 in ipairs(slot2.wordList) do
		table.insert(slot1, function (slot0_2)
			local slot1, slot2
			slot1 = cloneTplTo(slot0_1.uiDialogueTpl, slot0_1.uiDialogueContentTF)

			setText(slot1:Find("name/Text"), slot4_1)
			setText(slot1:Find("word/Text"), slot10_1)
			GetImageSpriteFromAtlasAsync(slot5_1, "", slot1:Find("icon"), true)
			scrollToBottom(slot0_1.uiDialogueTF)

			slot2 = slot0_1

			slot2:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, slot0_0.DIALOGUE_INTERVAL_TIME, nil)
		end)
	end

	slot0_1.isInDialogue = true

	seriesAsync(slot1, function ()
		slot0_1.isInDialogue = false

		setActive(slot0_1.uiSummaryBtn, true)
	end)
end

slot0_0.Hide = function(slot0)
	if slot0.timer then
		slot0:ChangeToEvaluate()

		return
	end

	if slot0.isInDialogue then
		return
	end

	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0:StopTimer()
	slot0:cleanManagedTween()
	existCall(slot0.onHide)

	slot0.onHide = nil
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
