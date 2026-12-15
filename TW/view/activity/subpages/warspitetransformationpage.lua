slot0 = class("WarspiteTransformationPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.btn = slot0.bg:Find("battle_btn")
	slot0.tip = slot0.bg:Find("help")
	slot0.mainAward = slot0.bg:Find("award")
	slot0.subAwards = CustomIndexLayer.Clone2Full(slot0.bg:Find("list"), 7)
	slot0.step = slot0.bg:Find("receivetimes")
	slot0.score = slot0.bg:Find("highscore")
end

slot0.OnDataSetting = function(slot0)
	local slot1
	slot1 = slot0.activity

	if slot1.data4 == 0 and slot1.data2 >= 7 then
		slot0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 3,
			activity_id = slot1.id
		})

		return true
	elseif defaultValue(slot1.data2_list[1], 0) > 0 or defaultValue(slot1.data2_list[2], 0) > 0 then
		slot0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 2,
			activity_id = slot1.id
		})

		return true
	end
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot2, slot7, slot9, slot3_1
	slot1 = slot0_1.activity
	slot2 = slot1:getConfig("config_client")[2]
	slot3_1 = {
		type = slot2[1],
		id = slot2[2],
		count = slot2[3]
	}

	slot7 = function()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end

	onButton(slot0_1, slot0_1.mainAward, slot7, SFX_PANEL)

	for slot7 = 1, 7 do
		local slot10_1
		slot9 = slot1:getConfig("config_client")[1]
		slot10_1 = {
			type = slot9[1],
			id = slot9[2],
			count = slot9[3]
		}

		onButton(slot0_1, slot0_1.subAwards[slot7], function ()
			slot0_1:emit(BaseUI.ON_DROP, slot10_1)
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.tip, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.goldship_help_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btn, function ()
		slot0_1:emit(ActivityMediator.GO_DODGEM)
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot8
	slot1 = slot0.activity
	slot2 = pg.TimeMgr.GetInstance()
	slot3 = slot2:DiffDay(slot1.data1, slot2:GetServerTime()) + 1

	setActive(findTF(slot0.mainAward, "get"), slot1.data4 > 0)

	for slot7 = 1, 7 do
		slot8 = slot0.subAwards[slot7]

		setActive(findTF(slot8, "get"), slot7 <= slot1.data2)
		setActive(findTF(slot8, "lock"), slot3 < slot7)
	end

	setText(slot0.step, slot1.data2)
	setText(slot0.score, slot1.data1_list[1])
end

return slot0
