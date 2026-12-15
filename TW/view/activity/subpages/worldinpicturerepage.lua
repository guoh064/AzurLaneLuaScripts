local slot0_0
slot0_0 = class("WorldInPictureRePage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.item = slot0.bg:Find("items/item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.help = slot0._tf:Find("AD/help")
	slot0.start = slot0._tf:Find("AD/start")
	slot0.dayTF = slot0.bg:Find("Text")
	slot0.tip = slot0._tf:Find("AD/tip")
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	onButton(slot0, slot0.help, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.worldinpicture_task_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0, slot0.start, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLDINPICTURE)
	end, SFX_PANEL)

	slot0.miniGameAct = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE)
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot7, slot9, slot10, slot11, slot12, slot13, slot14, slot6_1, slot8_1
	slot4 = slot2:Find("item")
	slot5 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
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
		slot0_1:emit(BaseUI.ON_DROP, slot8_1)
	end, SFX_PANEL)

	slot9 = slot6_1:getProgress()
	slot10 = slot6_1:getConfig("target_num")

	setText(slot2:Find("description"), slot6_1:getConfig("desc"))
	setSlider(slot2:Find("progress"), 0, slot10, slot9)

	slot11 = slot2:Find("go_btn")
	slot12 = slot2:Find("get_btn")
	slot13 = slot2:Find("got_btn")
	slot14 = slot6_1:getTaskStatus()

	setActive(slot11, slot14 == 0)
	setActive(slot12, slot14 == 1)
	setActive(slot13, slot14 == 2)
	onButton(slot0_1, slot11, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot12, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_1)
	end, SFX_PANEL)
	setText(slot2:Find("progressText"), "<color=#789143>" .. slot9 .. "</color><color=#a3876f>/" .. slot10 .. "</color>")
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot2 = slot0

	slot0_0.super.OnUpdateFlush(slot2)

	slot1 = slot0.miniGameAct

	setActive(slot0.tip, slot1 and not slot1:isEnd() and slot1:readyToAchieve())
end

return slot0_0
