local slot0, slot1_0, slot2_0
slot0 = class("RedPocketShipPage", import("...base.BaseActivityPage"))
slot1_0 = 7
slot2_0 = {
	[0] = 705.6,
	807.608,
	897.5893,
	987.5705,
	1077.552,
	1167.533,
	1257.514,
	1387.6
}

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.tip = slot0._tf:Find("tip")
	slot0.btn = slot0._tf:Find("btn")
	slot0.mainAward = slot0._tf:Find("main_award")
	slot0.subAward = slot0._tf:Find("sub_award")
	slot0.itemIcon = slot0._tf:Find("icon")
	slot0.slider = slot0._tf:Find("slider")
	slot0.uilist = UIItemList.New(slot0.subAward, slot0.subAward:Find("1"))
end

slot0.OnFirstFlush = function(slot0_1)
	local slot3, slot5, slot1_1, slot2_1, slot4_1
	slot1_1 = slot0_1.activity

	onButton(slot0_1, slot0_1.tip, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.metalgearsub_help_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btn, function ()
		slot0_1:emit(ActivityMediator.GO_SUBMARINE_RUN, slot1_1:getConfig("config_client").stage_ids[math.min(slot0_1.progess + 1, slot0_1.maxday)])
	end, SFX_PANEL)

	slot2_1 = Drop.Create(slot1_1:getConfig("config_client")[2])

	onButton(slot0_1, slot0_1.mainAward, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end, SFX_PANEL)

	slot3 = slot1_1:getConfig("config_client")[1]
	slot4_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	onButton(slot0_1, slot0_1.itemIcon, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)

	slot5 = slot0_1.uilist

	slot5:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			if LeanTween.isTweening(slot2) then
				LeanTween.cancel(slot2)
			end

			if slot1 < slot0_1.progess then
				setImageAlpha(slot2, 1)
			else
				LeanTween.alpha(slot2, 1, 1):setFrom(0.4):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()
			end
		elseif slot0 == UIItemList.EventExcess and LeanTween.isTweening(slot2) then
			LeanTween.cancel(slot2)
		end
	end)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot1 = slot0.activity
	slot2 = pg.TimeMgr.GetInstance()
	slot0.progess = math.min(slot1.data2, slot1_0)
	slot0.maxday = math.min(slot2:DiffDay(slot1.data1, slot2:GetServerTime()) + 1, slot1_0)

	slot0.uilist:align(math.min(slot0.maxday, slot1_0 - 1))
	setSlider(slot0.slider, slot2_0[0], slot2_0[slot1_0], slot2_0[slot0.progess])
	setActive(findTF(slot0.mainAward, "dis"), not slot1.data4 or slot1.data4 == 0)
	setActive(findTF(slot0.mainAward, "dis/lock"), slot0.maxday < slot1_0)
	setActive(findTF(slot0.mainAward, "get"), slot1.data4 > 0)

	if slot1.data4 == 0 and slot1_0 <= slot0.progess then
		slot0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 3,
			activity_id = slot1.id
		})
	elseif defaultValue(slot1.data2_list[1], 0) > 0 or defaultValue(slot1.data2_list[2], 0) > 0 then
		slot0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 2,
			activity_id = slot1.id
		})
	end
end

slot0.OnDestroy = function(slot0)
	clearImageSprite(slot0.bg)
end

return slot0
