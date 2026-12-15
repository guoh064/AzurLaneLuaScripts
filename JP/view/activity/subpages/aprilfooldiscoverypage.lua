local slot0_0, slot1_0
slot0_0 = class("AprilFoolDiscoveryPage", import("view.base.BaseActivityPage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.bgName = nil
	slot0.itemList = slot0._tf:Find("AD/list")
	slot0.items = CustomIndexLayer.Clone2Full(slot0.itemList, 9)
	slot0.selectIndex = 0
	slot0.btnHelp = slot0.bg:Find("help_btn")
	slot0.btnBattle = slot0.bg:Find("battle_btn")
	slot0.btnIncomplete = slot0.bg:Find("incomplete_btn")
	slot0.tip = slot0.bg:Find("tip")
	slot0.slider = slot0.bg:Find("slider")
	slot0.leftTime = slot0.slider:Find("time")
	slot0.loader = AutoLoader.New()
end

slot0_0.OnDataSetting = function(slot0)
	if slot0.activity.data1 == 0 and slot0.activity.data3 == 1 then
		slot0.activity.data3 = 0

		pg.m02:sendNotification(GAME.PUZZLE_PIECE_OP, {
			cmd = 1,
			actId = slot0.activity.id
		})

		return true
	end

	for slot4, slot5 in ipairs(slot0.activity.data1_list) do
		if not table.contains(slot0.activity.data2_list, slot5) then
			pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
				id = slot5,
				actId = slot0.activity.id
			})

			return true
		end
	end
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2_1
	slot1 = pg.activity_event_picturepuzzle[slot0_1.activity.id]

	assert(slot1, "Can't Find activity_event_picturepuzzle 's ID : " .. slot0_1.activity.id)

	slot0_1.puzzleConfig = slot1
	slot0_1.keyList = Clone(slot1.pickup_picturepuzzle)

	table.insertto(slot0_1.keyList, slot1.drop_picturepuzzle)
	assert(#slot0_1.keyList == #slot0_1.items, string.format("keyList has {0}, but items has 9", #slot0_1.keyList))
	table.sort(slot0_1.keyList)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.bulin_help.tip
		})
	end, SFX_PANEL)

	slot2_1 = slot0_1.activity.id

	onButton(slot0_1, slot0_1.btnBattle, function ()
		if #slot0_1.activity.data2_list < #slot0_1.keyList then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))

			return
		end

		slot0_1:emit(ActivityMediator.ON_SIMULATION_COMBAT, {
			warnMsg = "bulin_tip_other3",
			stageId = slot0_1.puzzleConfig.chapter
		}, function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0:getActivityById(slot2_1)

			if slot1.data1 == 1 then
				return
			end

			slot1.data3 = 1

			slot0:updateActivity(slot1)
		end)
	end, SFX_PANEL)
	pg.SystemGuideMgr.GetInstance():PlayByGuideId(slot0_1.activity:getConfig("config_client").guideName)
end

slot1_0 = {
	"lock",
	"hint",
	"unlock"
}

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot2, slot3, slot4, slot5
	slot0_0.super.OnUpdateFlush(slot0_1)

	slot2 = #slot0_1.activity.data2_list == #slot0_1.keyList
	slot3 = slot0_1.activity.data1 > 0 and "activity_bg_aprilfool_final" or "activity_bg_aprilfool_discovery"

	if slot3 ~= slot0_1.bgName then
		setImageSprite(slot0_1.bg, LoadSprite("ui/activityuipage/AprilFoolDiscoveryPage_atlas", slot3))

		slot0_1.bg:GetComponent(typeof(Image)).enabled = true
		slot0_1.bgName = slot3
	end

	slot4 = slot0_1.activity.data2_list
	slot5 = slot0_1.activity.data3_list

	for slot9_1, slot10 in ipairs(slot0_1.items) do
		local slot11_1, slot12_1
		slot11_1 = slot0_1.keyList[slot9_1]
		slot12_1 = table.contains(slot4, slot11_1) and 3 or table.contains(slot5, slot11_1) and 2 or 1

		onButton(slot0_1, slot10, function ()
			local slot0
			if slot12_1 >= 3 then
				return
			end

			if slot12_1 == 2 then
				slot0_1.selectIndex = slot9_1

				slot0_1:UpdateSelection()

				return
			elseif slot12_1 == 1 then
				if pg.TimeMgr.GetInstance():GetServerTime() < slot0_1.activity.data2 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("bulin_tip_other2"))

					return
				end

				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("bulin_tip_other1"),
					onYes = function ()
						pg.m02:sendNotification(GAME.PUZZLE_PIECE_OP, {
							cmd = 3,
							actId = slot0_1.activity.id,
							id = slot11_1
						})

						slot0_1.selectIndex = slot9_1
					end
				})
			end
		end)
		slot0_1.loader:GetSprite("UI/ActivityUIPage/AprilFoolDiscoveryPage_atlas", slot1_0[slot12_1], slot10:Find("state"))
		setActive(slot10:Find("character"), slot12_1 == 3)
	end

	setActive(slot0_1.btnBattle, slot2)
	setActive(slot0_1.btnIncomplete, not slot2)
	slot0_1:UpdateSelection()
end

slot0_0.UpdateSelection = function(slot0)
	setText(slot0.tip, table.contains(slot0.activity.data3_list, slot0.keyList[slot0.selectIndex]) and i18n("bulin_tip" .. slot0.selectIndex) or "")
	slot0:CreateCDTimer()
end

slot0_0.CreateCDTimer = function(slot0_1)
	if slot0_1.CDTimer then
		return
	end

	if #slot0_1.activity.data2_list == #slot0_1.keyList or slot0_1.activity.data2 <= pg.TimeMgr.GetInstance():GetServerTime() then
		setActive(slot0_1.slider, false)
		slot0_1:RemoveCDTimer()

		return
	end

	setActive(slot0_1.slider, true)

	slot0_1.CDTimer = Timer.New(function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.activity.data2
		slot1 = pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 <= slot1 then
			setActive(slot0_1.slider, false)
			slot0_1:RemoveCDTimer()

			return
		end

		slot2 = slot0 - slot1

		setText(slot0_1.leftTime, string.format("%d:%02d", math.floor(slot2 / 60), slot2 % 60))
		setSlider(slot0_1.slider, 0, 1, slot2 / slot0_1.puzzleConfig.cd)
	end, 1, -1)

	slot0_1.CDTimer:Start()
	slot0_1.CDTimer.func()
end

slot0_0.RemoveCDTimer = function(slot0)
	if slot0.CDTimer then
		slot0.CDTimer:Stop()

		slot0.CDTimer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0.loader:Clear()
	slot0:RemoveCDTimer()
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
