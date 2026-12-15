local slot0, slot1_0
slot0 = class("ConsumeGemSignInPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.rtLogin = slot1:Find("AD/login")
	slot1 = slot0_1._tf
	slot0_1.shopBtn = slot1:Find("shop")
	slot1 = slot0_1._tf
	slot0_1.getAllBtn = slot1:Find("get_all")
	slot1 = slot0_1._tf
	slot0_1.getAllBtnEnb = slot1:Find("get_all/Text")
	slot1 = slot0_1._tf
	slot0_1.helpBtn = slot1:Find("help")
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.uiTargetList = UIItemList.New(slot2:Find("AD/targets"), slot3:Find("AD/targets/task"))
	slot1 = slot0_1._tf
	slot0_1.sliderTr = slot1:Find("AD/slider/Image")
	slot1 = slot0_1._tf
	slot0_1.ptTxt = slot1:Find("AD/Text")

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ConsumeGem_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.NEW_SHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getAllBtn, function ()
		local slot0, slot1
		slot0 = slot0_1:CollectCanGetAwards()

		if #slot0 <= 0 then
			return
		end

		slot1 = {}

		for slot5, slot6_2 in ipairs(slot0) do
			table.insert(slot1, function (slot0)
				slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.consumeGemAct.id,
					arg1 = slot6_2,
					callback = slot0
				})
			end)
		end

		seriesAsync(slot1)
	end, SFX_PANEL)

	slot0_1.itemWid = 118
end

slot0.CollectCanGetAwards = function(slot0)
	local slot1
	slot1 = {}
	slot2 = slot0.consumeGemAct.data1
	slot3 = slot0.consumeGemAct.data1_list

	for slot7, slot8 in ipairs(slot0.targets) do
		if slot8 <= slot2 and not table.contains(slot3, slot8) then
			table.insert(slot1, slot8)
		end
	end

	return slot1
end

slot0.OnDataSetting = function(slot0)
	slot0.nday = slot0.activity.data3
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_data")
	slot0.consumeGemAct = getProxy(ActivityProxy):getActivityById(slot0.activity:getConfig("config_client").link_act)
	slot0.targets = slot0.consumeGemAct:getDataConfig("target")
	slot0.drops = slot0.consumeGemAct:getDataConfig("drop_client")

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0)
	slot0:FlushSignInAct()
	slot0:FlushTargetPtAct()
	slot0:Hx4Channel()
end

slot0.FlushTargetPtAct = function(slot0_1)
	local slot2_1
	slot0_1.pt = slot0_1.consumeGemAct.data1
	slot0_1.gotList = slot0_1.consumeGemAct.data1_list

	setText(slot0_1.ptTxt, slot0_1.pt)
	setActive(slot0_1.getAllBtnEnb, #slot0_1:CollectCanGetAwards() > 0)

	slot2_1 = 0

	slot0_1.uiTargetList:make(function (slot0, slot1, slot2)
		local slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.targets[slot1 + 1]
			slot4_2 = Drop.Create(slot0_1.drops[slot1 + 1])

			setText(slot2:Find("day/Text"), slot3_2)

			slot5 = table.contains(slot0_1.gotList, slot3_2)

			setActive(slot2:Find("task_1/got"), slot5)

			slot6 = not slot5 and slot3_2 <= slot0_1.pt

			setActive(slot2:Find("get"), slot6)
			setActive(slot2:Find("task_1/lock"), slot0_1.pt < slot3_2)
			setActive(slot2:Find("dot1/Image_1"), slot6)

			if slot5 then
				slot2_1 = slot1 + 1
			end

			onButton(slot0_1, slot2:Find("get"), function ()
				slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.consumeGemAct.id,
					arg1 = slot3_2
				})
			end, SFX_CONFIRM)
			updateDrop(slot2:Find("task_1/IconTpl"), slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uiTargetList:align(#slot0_1.targets)

	slot0_1.sliderTr.sizeDelta = Vector2(slot0_1.itemWid * 0.5 + (slot2_1 - 1) * slot0_1.itemWid, slot0_1.sliderTr.sizeDelta.y)
end

slot0.FlushSignInAct = function(slot0_1)
	local slot1, slot7, slot9
	slot1 = {
		"task",
		"task_1",
		"task_2"
	}

	for slot5, slot6 in ipairs(slot0_1.taskGroup) do
		local slot8_1, slot10_1
		slot7 = slot6[1]
		slot8_1 = slot0_1.taskProxy:getTaskVO(slot7)
		slot8_1 = slot8_1 or Task.New({
			id = slot7
		})
		slot9 = slot0_1.rtLogin:Find(slot1[slot5])

		setText(slot9:Find("day/Text"), "DAY" .. slot5)

		slot10_1 = Drop.Create(slot8_1:getConfig("award_display")[1])

		updateDrop(slot9:Find("IconTpl"), slot10_1)
		onButton(slot0_1, slot9:Find("get"), function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot8_1)
		end, SFX_CONFIRM)
		onButton(slot0_1, slot9, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot10_1)
		end, SFX_PANEL)
	end
end

slot0.OnUpdateFlush = function(slot0)
	slot0:UpdateSignInAct()
	slot0:UpdateTargetPtAct()
end

slot0.UpdateSignInAct = function(slot0)
	local slot1, slot8, slot9, slot10, slot11, slot12, slot14
	slot1 = false
	slot2 = {
		"task",
		"task_1",
		"task_2"
	}

	for slot6, slot7 in ipairs(slot0.taskGroup) do
		slot8 = slot7[1]
		slot9 = slot0.taskProxy:getTaskVO(slot8)
		slot9 = slot9 or Task.New({
			id = slot8
		})
		slot10 = slot0.rtLogin:Find(slot2[slot6])
		slot11 = slot9:isReceive()
		slot14 = slot10

		setActive(slot10.Find(slot14, "got"), slot11 or slot6 < slot0.nday)

		slot12 = not slot1 and not slot11 and slot6 == slot0.nday

		setActive(slot10:Find("get"), slot12)

		slot1 = slot1 or slot12
	end
end

slot0.UpdateTargetPtAct = function(slot0)
	slot0:FlushTargetPtAct()
end

slot1_0 = function(slot0)
	return slot0._tf:Find("AD/rw_mask/rw_1/hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony())
end

slot0.Hx4Channel = function(slot0)
	local slot1
	slot1 = slot1_0(slot0)

	if not IsNil(slot1) then
		setActive(slot1, HXSet.isHx())
	end
end

return slot0
