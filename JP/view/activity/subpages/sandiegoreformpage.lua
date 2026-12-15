slot0 = class("SandiegoReformPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.progress = slot0.bg:Find("progress/left")
	slot0.gameBtn = slot0.bg:Find("start")
	slot0.helpBtn = slot0.bg:Find("mic")
	slot0.getSign = slot0.bg:Find("get")
	slot0.days = slot0.bg:Find("days")
	slot0.nums = slot0.bg:Find("count")
end

slot0.OnDataSetting = function(slot0)
	local slot1
	slot1 = slot0.activity:getConfig("config_client")[1][1]

	if slot1 ~= nil then
		pg.NewStoryMgr.GetInstance():Play(slot1)
	end
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot3, slot4, slot5
	slot1 = slot0_1.activity

	setText(slot0_1.nums, _.reduce(_.slice(slot1:getConfig("config_client")[3], 1, slot1.data2), 0, function (slot0, slot1)
		return slot0 + slot1
	end))
	setActive(slot0_1.getSign, slot1.data1 == 1)

	slot3 = slot1:getConfig("config_data")[4]
	slot0_1.progress.sizeDelta = Vector2.New(10 + 90 * math.max(slot1.data2 - 1, 0), slot0_1.progress.sizeDelta.y)
	slot4 = Color.New(1, 0.83, 0.15)
	slot5 = Color.New(0.59, 0.62, 0.69)

	for slot9 = 1, 7 do
		setTextColor(slot0_1.days:Find(slot9), slot9 <= slot1.data2 and slot4 or slot5)
	end

	onButton(slot0_1, slot0_1.gameBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.LINK_LINK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("link_link_help_tip")
		})
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
end

slot0.OnDestroy = function(slot0)
end

return slot0
