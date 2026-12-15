local slot0_0
slot0_0 = class("SecretShipyardScene", import("..base.BaseUI"))
slot0_0.optionsPath = {
	"main/top/btn_home"
}
slot0_0.ACT_ID = 5625
slot0_0.GAME_ID = 59
slot0_0.ANIMATIONS = {
	"Phase_00",
	"Phase_01",
	"Phase_02",
	"Phase_03",
	"Phase_04",
	"Phase_05",
	"Phase_06",
	"Phase_07"
}
slot0_0.EFFECT_DELAY = 2
slot0_0.ANIMATION_DELAY = 1
slot0_0.STORY_DELAY = 3

slot0_0.getUIName = function(slot0)
	return "SecretShipyardUI"
end

slot0_0.init = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityById(slot0_0.ACT_ID)
	slot0.count = 0
	slot0.bgId = 1
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_data")
	slot0.main = slot0._tf:Find("main")
	slot0.bottom = slot0.main:Find("bottom")
	slot0.gameButton = slot0.bottom:Find("btn_go_game")
	slot0.gameButtonLock = slot0.gameButton:Find("btn_go_game_lock")
	slot0.items = slot0.bottom:Find("items")
	slot0.item = slot0.bottom:Find("item")
	slot0.dayText = slot0.bottom:Find("day/nday")
	slot0.description = slot0.bottom:Find("description/Text")
	slot0.top = slot0.main:Find("top")
	slot0.buttonBack = slot0.top:Find("btn_back")
	slot0.buttonHelp = slot0.top:Find("btn_help")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.bg = slot0._tf:Find("bg")
	slot0.animator = slot0.bg:Find("anim"):GetComponent(typeof(Animator))
	slot0.effect = slot0.bg:Find("effect")
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.buttonBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.buttonHelp, function ()
		local slot0, slot1
		slot0 = i18n("shipyard_phase_1" or "shipyard_phase_2")
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gameButton, function ()
		if not slot0_1:checkTaskFinish() or not slot0_1:checkMinigame() then
			return
		end

		slot0_1:emit(SecretShipyardMediator.GO_MINI_GAME, slot0_0.GAME_ID)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gameButtonLock, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n(slot0_1:checkTaskFinish() and "shipyard_button_1" or "shipyard_button_2"))
	end, SFX_PANEL)
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot1, slot2)
		end
	end)
	setText(slot0_1.description, i18n("shipyard_introduce"))
	setActive(slot0_1.effect, false)
	setActive(slot0_1.buttonHelp, slot0_1:checkMinigame())

	slot0_1.count = slot0_1.activity.data3
	slot0_1.bgId = slot0_1:CheckBgId()

	slot0_1.animator:Play(slot0_0.ANIMATIONS[slot0_1.bgId])
	slot0_1:OnUpdateFlush()

	slot1 = slot0_1.activity:getConfig("config_client").firstStory

	if slot1 then
		playStory(slot1)
	end

	slot0_1:PlayStory()
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot7, slot9, slot10, slot13, slot14, slot15, slot16, slot6_1, slot8_1
	slot4 = slot2:Find("item")
	slot5 = slot0_1.taskGroup[slot0_1.count][slot1 + 1]
	slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
	slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)

	assert(slot6_1, "without this task by id: " .. slot5)

	slot7 = slot6_1:getConfig("award_display")[1]
	slot8_1 = {
		type = slot7[1],
		id = slot7[2],
		count = slot7[3]
	}

	updateDrop(slot4, slot8_1)
	onButton(slot0_1, slot4, function ()
		warning("click")
		slot0_1:emit(BaseUI.ON_DROP, slot8_1)
	end, SFX_PANEL)

	slot9 = slot6_1:getProgress()
	slot10 = slot6_1:getConfig("target_num")

	setText(slot2:Find("description"), slot6_1:getConfig("desc"))
	setText(slot2:Find("progress_text"), slot9 .. ("/" .. slot10))
	setSlider(slot2:Find("progress"), 0, slot10, slot9)

	slot13 = slot2:Find("go_btn")
	slot14 = slot2:Find("get_btn")
	slot15 = slot2:Find("got_btn")
	slot16 = slot6_1:getTaskStatus()

	setActive(slot13, slot16 == 0)
	setActive(slot14, slot16 == 1)
	setActive(slot15, slot16 == 2)
	onButton(slot0_1, slot13, function ()
		slot0_1:emit(SecretShipyardMediator.TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot14, function ()
		slot0_1:emit(SecretShipyardMediator.SUBMIT_TASK, slot6_1.id)
	end, SFX_PANEL)
	setActive(slot2:Find("mask"), slot0_1.taskProxy:getFinishTaskById(slot5) ~= nil)
end

slot0_0.updateTaskLayers = function(slot0)
	updateActivityTaskStatus(slot0.activity)

	slot0.activity = getProxy(ActivityProxy):getActivityById(slot0_0.ACT_ID)

	slot0:OnUpdateFlush()
end

slot0_0.CheckBgId = function(slot0)
	local slot1
	slot1 = slot0.activity.data3

	if slot0.taskProxy:getFinishTaskById(slot0.taskGroup[slot0.count][1]) ~= nil and slot0.taskProxy:getFinishTaskById(slot0.taskGroup[slot0.count][2]) ~= nil then
		slot1 = slot1 + 1
	end

	return slot1
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0.count = slot0.activity.data3

	if slot0.bgId ~= slot0:CheckBgId() then
		slot0.bgId = slot0:CheckBgId()

		slot0:ChangeBackground()
	end

	if slot0.dayText then
		setText(slot0.dayText, tostring(slot0.count))
	end

	setActive(slot0.gameButtonLock, not slot0:checkTaskFinish() or not slot0:checkMinigame())
	setActive(slot0.gameButton, slot0:checkTaskFinish() or slot0:checkMinigame())
	slot0.uilist:align(#slot0.taskGroup[slot0.count])
end

slot0_0.ChangeBackground = function(slot0_1)
	LeanTween.cancel(go(slot0_1._tf))
	setActive(slot0_1.effect, true)
	LeanTween.delayedCall(go(slot0_1._tf), slot0_0.ANIMATION_DELAY, System.Action(function ()
		slot0_1.animator:Play(slot0_0.ANIMATIONS[slot0_1.bgId])
	end))
	LeanTween.delayedCall(go(slot0_1._tf), slot0_0.EFFECT_DELAY, System.Action(function ()
		setActive(slot0_1.effect, false)
	end))
	LeanTween.delayedCall(go(slot0_1._tf), slot0_0.STORY_DELAY, System.Action(function ()
		slot0_1:PlayStory()
	end))
end

slot0_0.PlayStory = function(slot0)
	local slot1
	slot1 = slot0.activity:getConfig("config_client").story

	if checkExist(slot1, {
		slot0.bgId - 1
	}, {
		1
	}) then
		playStory(slot1[slot0.bgId - 1][1])
	end
end

slot0_0.checkTaskFinish = function(slot0)
	if slot0.count < #slot0.taskGroup then
		return false
	end

	for slot4, slot5 in ipairs(slot0.taskGroup[slot0.count]) do
		if not slot0.taskProxy:getFinishTaskById(slot5) then
			return false
		end
	end

	return true
end

slot0_0.checkMinigame = function(slot0)
	local slot2
	slot2 = pg.TimeMgr.GetInstance():inTime(pg.mini_game[slot0_0.GAME_ID].simple_config_data.show_time)

	return pg.mini_game[slot0_0.GAME_ID] ~= nil and slot2
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0._tf))
end

return slot0_0
