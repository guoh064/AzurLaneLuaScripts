local slot0_0
slot0_0 = class("PiratePage", import("view.base.BaseActivityPage"))
slot0_0.PROGRESS_TEXT = "%d/7"
slot0_0.DIALOG_DELAY = 15

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.progress = slot0.bg:Find("progress")
	slot0.progressText = slot0.progress:Find("Text")
	slot0.complete = slot0.bg:Find("complete")
	slot0.goBtn = slot0.bg:Find("go_btn")
	slot0.red = slot0.goBtn:Find("red")
	slot0.dialogTf = slot0.bg:Find("dialog")
	slot0.dialogText = slot0.dialogTf:Find("Text")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.count = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_data")
	slot0.totoalCount = #slot0.taskGroup
	slot0.dialog_progress = slot0.activity:getConfig("config_client").shipyard_phase_1
	slot0.dialog_complete = slot0.activity:getConfig("config_client").shipyard_phase_2

	return updateActivityTaskStatus(slot0.activity)
end

slot0_0.OnShowFlush = function(slot0_1)
	setActive(slot0_1.dialogTf, true)
	setImageAlpha(slot0_1.dialogTf, 1)
	setText(slot0_1.dialogText, not slot0_1.activity:canPermanentFinish() and slot0_1.dialog_progress[math.random(#slot0_1.dialog_progress)] or slot0_1.dialog_complete[math.random(#slot0_1.dialog_complete)])
	LeanTween.alpha(slot0_1.dialogTf, 0, 0.5):setDelay(slot0_0.DIALOG_DELAY):setOnComplete(System.Action(function ()
		SetActive(slot0_1.dialogTf, false)
	end))
end

slot0_0.OnHideFlush = function(slot0)
	LeanTween.cancel(slot0.dialogTf)
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_1.count = slot0_1.activity.data3

	setActive(slot0_1.red, slot0_1:CheckRed())
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SECRET_SHIPYARD)
	end, SFX_PANEL)
end

slot0_0.CheckRed = function(slot0)
	local slot2
	slot1 = false

	if slot0.activity:readyToAchieve() then
		slot1 = true
	end

	slot2 = slot0.activity:getNDay()

	if slot2 < 8 and PlayerPrefs.GetInt("PiratePage" .. slot2, 0) == 0 then
		PlayerPrefs.SetInt("PiratePage" .. slot2, 1)

		slot1 = true
	end

	return slot1
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0.count = slot0.activity.data3

	if slot0.progress then
		setText(slot0.progressText, string.format(slot0_0.PROGRESS_TEXT, slot0.count))
		setActive(slot0.progress, not slot0.activity:canPermanentFinish())
		setActive(slot0.complete, slot0.activity:canPermanentFinish())
	end
end

return slot0_0
