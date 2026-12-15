local slot0_0, slot1_0
slot0_0 = class("AprilFoolDiscovery2026Page", import("view.activity.CorePage.CoreActivityAprilFoolDiscoveryPage"))
slot1_0 = "magicbuli"

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.items = CustomIndexLayer.Clone2Full(slot0._tf:Find("AD/List"), 9)
	slot0.selectIndex = 0
	slot0.btnHelp = slot0.bg:Find("help_btn")
	slot0.btnBattle = slot0.bg:Find("battle_btn")
	slot0.battle_btn = slot0.bg:Find("battle_btn_1")
	slot0.btnIncomplete = slot0.bg:Find("incomplete_btn")
	slot0.tip = slot0.bg:Find("tip")
	slot0.tip_bg = slot0.bg:Find("tipbg")
	slot0.slider = slot0.bg:Find("slider")
	slot0.leftTime = slot0.slider:Find("time")
	slot0.sliderbg = slot0.bg:Find("sliderbg")
	slot0.loader = AutoLoader.New()

	for slot5 = 1, #slot1_0 do
		slot0.loader:GetSprite("UI/AprilFoolDiscovery2026Page_atlas", string.sub(slot1_0, slot5, slot5), slot0.items[slot5]:Find("Character"), true)
	end

	slot0._funcsLink = {}

	setText(slot0.slider:Find("timetext"), i18n("aprilfool_2026_cd"))
end

slot0_0.AddFunc = function(slot0, slot1)
	table.insert(slot0._funcsLink, slot1)

	if #slot0._funcsLink > 1 then
		return
	end

	slot0:PlayFuncsLink()
end

slot0_0.PlayFuncsLink = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = false
	slot2_1 = nil

	slot2_1 = function(...)
		local slot0
		if slot1_1 then
			table.remove(slot0_1._funcsLink, 1)
		end

		slot1_1 = true
		slot0 = slot0_1._funcsLink[1]

		if slot0 then
			slot0(slot2_1, ...)
		end
	end

	slot2_1()
end

slot0_0.OnDataSetting = function(slot0_1)
	return slot0_0.super.OnDataSetting(slot0_1) or (function ()
		if slot0_1.activity.data1 == 1 and slot0_1.activity.data3 == 1 then
			slot0_1.activity.data3 = 0

			pg.m02:sendNotification(GAME.PUZZLE_PIECE_OP, {
				cmd = 4,
				actId = slot0_1.activity.id
			})

			return true
		end
	end)()
end

slot0_0.CreateCDTimer = function(slot0_1)
	if slot0_1.CDTimer then
		return
	end

	if #slot0_1.activity.data2_list == #slot0_1.keyList or slot0_1.activity.data2 <= pg.TimeMgr.GetInstance():GetServerTime() then
		setActive(slot0_1.slider, false)
		setActive(slot0_1.sliderbg, false)
		slot0_1:RemoveCDTimer()

		return
	end

	setActive(slot0_1.slider, true)
	setActive(slot0_1.sliderbg, true)

	slot0_1.CDTimer = Timer.New(function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.activity.data2
		slot1 = pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 <= slot1 then
			setActive(slot0_1.slider, false)
			setActive(slot0_1.sliderbg, false)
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

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot1 = pg.activity_event_picturepuzzle[slot0_1.activity.id]

	assert(slot1, "Can't Find activity_event_picturepuzzle 's ID : " .. slot0_1.activity.id)

	slot0_1.puzzleConfig = slot1
	slot0_1.keyList = Clone(slot1.pickup_picturepuzzle)

	table.insertto(slot0_1.keyList, slot1.drop_picturepuzzle)
	assert(#slot0_1.keyList == #slot0_1.items, string.format("keyList has {0}, but items has {1}", #slot0_1.keyList, #slot0_1.items))
	table.sort(slot0_1.keyList)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.purplebulin_help_2026.tip
		})
	end, SFX_PANEL)

	slot2_1 = slot0_1.activity.id

	onButton(slot0_1, slot0_1.btnBattle, function ()
		local slot0_2
		if #slot0_1.activity.data2_list < #slot0_1.keyList then
			pg.TipsMgr.GetInstance():ShowTips(i18n("caibulin_lock_tip"))

			return
		end

		slot0_2 = slot0_1.puzzleConfig.chapter

		slot0_1:emit(ActivityMediator.ON_SIMULATION_COMBAT, {
			warnMsg = "bulin_tip_other3",
			stageId = slot0_2
		}, function ()
			local slot0, slot1
			if not pg.NewStoryMgr.GetInstance():IsPlayed(tostring(slot0_2), true) then
				pg.m02:sendNotification(GAME.STORY_UPDATE, {
					storyId = tostring(slot0_2)
				})
			end

			slot0 = getProxy(ActivityProxy)
			slot1 = slot0:getActivityById(slot2_1)

			if slot1.data1 == 1 then
				return
			end

			slot1.data3 = 1

			slot0:updateActivity(slot1)
		end)
	end, SFX_PANEL)

	slot3_1 = slot0_1.activity:getConfig("config_client").guideName

	slot0_1:AddFunc(function (slot0)
		pg.NewStoryMgr.GetInstance():Play(slot3_1[1], slot0)
	end)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0_1.activity.data1 >= 1
	slot2 = #slot0_1.activity.data2_list == #slot0_1.keyList
	slot3 = slot0_1.activity.data2_list
	slot4 = slot0_1.activity.data3_list

	for slot8_1, slot9_1 in ipairs(slot0_1.items) do
		local slot10_1, slot11_1
		slot10_1 = slot0_1.keyList[slot8_1]
		slot11_1 = table.contains(slot3, slot10_1) and 3 or table.contains(slot4, slot10_1) and 2 or 1

		onButton(slot0_1, slot9_1, function ()
			local slot0
			if slot11_1 >= 3 then
				return
			end

			if slot11_1 == 2 then
				slot0_1.selectIndex = slot8_1

				slot0_1:UpdateSelection()

				return quickPlayAnimation(slot9_1:Find("Unlock"), "im_AprilFoolDiscovery2026Page_Unlock")
			elseif slot11_1 == 1 then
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
							id = slot10_1
						})

						slot0_1.selectIndex = slot8_1
					end
				})
			end
		end)
		setActive(slot9_1:Find("Character"), slot11_1 == 3)

		if slot11_1 == 3 then
			quickPlayAnimation(slot9_1, "anim_AprilFoolDiscovery2026Page_open")
		end

		setActive(slot9_1:Find("Selected"), slot11_1 == 2)

		if slot11_1 == 2 then
			setActive(slot9_1:Find("Unlock"), true)
		end

		setActive(slot9_1:Find("Locked"), slot11_1 == 1)
	end

	SetActive(slot0_1.battle_btn, not slot2)
	SetActive(slot0_1.btnBattle, slot2)
	slot0_1:UpdateSelection()

	slot5 = pg.activity_event_picturepuzzle[slot0_1.activity.id]

	if #table.mergeArray(slot0_1.activity.data1_list, slot0_1.activity.data2_list, true) >= #slot5.pickup_picturepuzzle + #slot5.drop_picturepuzzle then
		local slot7_1
		slot7_1 = slot0_1.activity
		slot7_1 = slot7_1:getConfig("config_client").comStory

		slot0_1:AddFunc(function (slot0)
			pg.NewStoryMgr.GetInstance():Play(slot7_1, slot0)
		end)
	end
end

slot0_0.UpdateSelection = function(slot0)
	local slot2
	slot2 = table.contains(slot0.activity.data3_list, slot0.keyList[slot0.selectIndex])

	SetActive(slot0.tip, slot2 and i18n("SuperBulin2_tip" .. slot0.selectIndex) or false)
	SetActive(slot0.tip_bg, slot2 and i18n("SuperBulin2_tip" .. slot0.selectIndex) or false)
	setText(slot0.tip, slot2 and i18n("SuperBulin2_tip" .. slot0.selectIndex) or "")
	slot0:CreateCDTimer()
end

return slot0_0
