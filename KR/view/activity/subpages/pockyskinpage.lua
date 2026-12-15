slot0 = class("PockySkinPage", import("view.base.BaseActivityPage"))

slot0.GetCurrentDay = function()
	return pg.TimeMgr.GetInstance():STimeDescS(pg.TimeMgr.GetInstance():GetServerTime(), "*t").yday
end

slot0.OnInit = function(slot0_1)
	slot0_1.bg = slot0_1._tf:Find("AD")
	slot0_1.leftStage = slot0_1.bg:Find("left")
	slot0_1.rightStage = slot0_1.bg:Find("right")
	slot0_1.taskDesc = slot0_1.leftStage:Find("task")
	slot0_1.signDesc = slot0_1.leftStage:Find("signin")
	slot0_1.spine = nil
	slot0_1.spineLRQ = GetSpineRequestPackage.New("beierfasite_4", function (slot0)
		SetParent(slot0, slot0_1.leftStage:Find("ship"))

		slot0_1.spine = slot0
		slot0_1.spine.transform.localScale = Vector3.one

		slot0_1:SetAction("stand")

		slot0_1.spineLRQ = nil
	end):Start()
	slot0_1.startDay = PlayerPrefs.GetInt("PockySkinSignDay" .. (getProxy(PlayerProxy):getRawData().id or "-1"), 0)
	slot0_1.usmLRQ = nil
end

slot0.OnDataSetting = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(ActivityProxy)
	slot2 = slot0.activity:getConfig("config_client").linkids
	slot3 = false
	slot0.ActSignIn = slot0.activity
	slot0.taskProxy = getProxy(TaskProxy)

	if slot0.ActSignIn then
		slot0.nday = 0
		slot0.taskGroup = slot0.ActSignIn:getConfig("config_data")
		slot3 = slot3 or updateActivityTaskStatus(slot0.ActSignIn)
	end

	slot0.ActPT = slot1:getActivityById(slot2[1])

	if slot0.ActPT then
		if slot0.ptData then
			slot0.ptData:Update(slot0.ActPT)
		else
			slot0.ptData = ActivityPtData.New(slot0.ActPT)
		end
	end

	slot0.ActTaskList = slot1:getActivityById(slot2[2])

	if slot0.ActTaskList then
		slot0.nday2 = 0
		slot0.taskGroup2 = slot0.ActTaskList:getConfig("config_data")
		slot3 = slot3 or updateActivityTaskStatus(slot0.ActTaskList)
	end

	slot0.ActFinal = slot1:getActivityById(slot2[3])

	if slot0.ActFinal then
		slot0.nday3 = 0
		slot0.taskGroup3 = slot0.ActFinal:getConfig("config_data")
		slot3 = slot3 or updateActivityTaskStatus(slot0.ActFinal)
	end

	return slot3
end

slot0.OnFirstFlush = function(slot0_1)
	local slot3
	slot3 = slot0_1.rightStage

	onButton(slot0_1, slot3:Find("display_btn"), function ()
		slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtAwardWindow, {
			type = slot0_1.ptData.type,
			dropList = slot0_1.ptData.dropList,
			targets = slot0_1.ptData.targets,
			level = slot0_1.ptData.level,
			count = slot0_1.ptData.count,
			resDrop = slot0_1.ptData:GetRes()
		})
	end, SFX_PANEL)

	slot3 = slot0_1.rightStage

	onButton(slot0_1, slot3:Find("battle_btn"), function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)

	slot3 = slot0_1.rightStage

	onButton(slot0_1, slot3:Find("get_btn"), function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.ptData:GetResProgress()

		slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot1
		})
	end, SFX_PANEL)

	slot3 = slot0_1.bg

	onButton(slot0_1, slot3:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.pocky_help.tip
		})
	end, SFX_PANEL)
end

slot0.SetAction = function(slot0, slot1)
	local slot2
	if not slot0.spine then
		return
	end

	slot2 = slot0.spine:GetComponent("SpineAnimUI")

	if slot2 then
		slot2:SetAction(slot1, 0)
	end
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot2, slot3
	slot0_1:UpdateTaskList()
	slot0_1:UpdatePTList()

	slot2 = "ui"
	slot3 = slot0_1.startDay < slot0_1.GetCurrentDay() and "juu_factory_rest" or "juu_factory"

	if slot0_1.usmLRQ and slot0_1.usmLRQ.name ~= slot3 then
		slot0_1.usmLRQ:Stop()

		slot0_1.usmLRQ = nil
	end

	if slot0_1.usmName ~= slot3 then
		slot0_1.usmLRQ = LoadPrefabRequestPackage.New(slot2 .. "/" .. slot3, slot3, function (slot0)
			if not IsNil(slot0_1.usm) then
				Destroy(slot0_1.usm)
			end

			slot0_1.usm = slot0

			setParent(slot0, slot0_1.bg:Find("usm"))
		end):Start()
		slot0_1.usmName = slot3
	end
end

slot0.UpdateTaskList = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot22, slot23, slot25, slot26, slot27, slot21_1, slot24_1
	slot0_1.nday = slot0_1.ActSignIn.data3 or 0
	slot0_1.nday2 = slot0_1.ActTaskList.data3 or 0
	slot0_1.nday3 = slot0_1.ActFinal.data3 or 0
	slot1 = slot0_1.ActSignIn:getConfig("config_client").story

	if checkExist(slot1, {
		slot0_1.nday
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot1[slot0_1.nday][1])
	end

	slot2 = slot0_1.leftStage:Find("go_btn")
	slot3 = slot0_1.leftStage:Find("get_btn")
	slot4 = slot0_1.leftStage:Find("sign_btn")
	slot5 = slot0_1.leftStage:Find("got_btn")
	slot6 = slot0_1.leftStage:Find("award")
	slot7 = slot0_1.leftStage:Find("slider")
	slot8 = getProxy(TaskProxy)
	slot9 = slot0_1.taskGroup[slot0_1.nday][1]
	slot12 = slot8:getTaskVO(slot9)
	slot13 = slot8:getTaskVO(slot0_1.taskGroup2[slot0_1.nday2][1])
	slot14 = slot8:getTaskVO(slot0_1.taskGroup3[slot0_1.nday3][1])
	slot15 = slot12:getTaskStatus()
	slot16 = slot13:getTaskStatus()
	slot17 = slot14:getTaskStatus()

	if not slot0_1.startTaskid then
		slot0_1.startTaskid = slot9
		slot0_1.startStatus = slot15
	end

	slot18 = false

	if slot0_1.startTaskid ~= slot9 then
		slot0_1.startTaskid = slot9
		slot0_1.startStatus = slot15
		slot18 = true
	elseif slot0_1.startStatus ~= slot15 then
		slot0_1.startStatus = slot15
		slot18 = true
	end

	slot19 = slot0_1.GetCurrentDay()

	if slot18 and slot0_1.startDay < slot19 then
		slot0_1.startDay = slot19

		PlayerPrefs.SetInt("PockySkinSignDay" .. (getProxy(PlayerProxy):getRawData().id or "-1"), slot0_1.startDay)
	end

	if slot17 == 2 then
		setActive(slot6, false)
		setActive(slot7, false)
		setActive(slot0_1.taskDesc, false)
		setActive(slot0_1.signDesc, true)

		slot21_1 = slot0_1.signDesc

		setText(slot21_1:Find("title"), i18n("pocky_jiujiu"))

		slot21_1 = slot0_1.signDesc

		setText(slot21_1:Find("desc"), i18n("pocky_jiujiu_desc"))
		setActive(slot2, false)
		setActive(slot4, true)
		setActive(slot3, false)
		setActive(slot5, false)
		onButton(slot0_1, slot4, function ()
			local slot0
			slot0 = slot0_1.GetCurrentDay()

			if slot0_1.startDay < slot0 then
				slot0_1.startDay = slot0

				PlayerPrefs.SetInt("PockySkinSignDay" .. (getProxy(PlayerProxy):getRawData().id or "-1"), slot0_1.startDay)
				slot0_1:OnUpdateFlush()
			end
		end, SFX_PANEL)
		removeOnButton(slot5)

		return
	end

	slot20, slot21_1, slot22 = nil

	if slot0_1.ptData.level >= #slot0_1.ptData.targets and slot0_1.nday >= #slot0_1.taskGroup and slot15 == 2 and slot0_1.nday2 >= #slot0_1.taskGroup2 and slot16 == 2 then
		setActive(slot4, false)

		slot20 = slot3
		slot21_1 = slot14
	elseif slot0_1.nday <= slot0_1.nday2 and slot15 ~= 2 then
		setActive(slot3, false)

		slot20 = slot4
		slot21_1 = slot12
	else
		setActive(slot4, false)

		slot20 = slot3
		slot21_1 = slot13
	end

	slot23 = slot21_1:getConfig("award_display")[1]
	slot24_1 = {
		type = slot23[1],
		id = slot23[2],
		count = slot23[3]
	}

	setActive(slot6, true)
	updateDrop(slot6, slot24_1)
	onButton(slot0_1, slot6, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot24_1)
	end, SFX_PANEL)
	setActive(slot7, true)
	setActive(slot0_1.taskDesc, true)
	setActive(slot0_1.signDesc, false)

	slot25 = slot21_1:getProgress()
	slot26 = slot21_1:getConfig("target_num")

	setText(slot0_1.taskDesc:Find("title"), slot21_1:getConfig("name"))
	setText(slot0_1.taskDesc:Find("desc"), slot21_1:getConfig("desc"))
	setSlider(slot7, 0, slot26, slot25)

	slot27 = slot21_1:getTaskStatus()

	setActive(slot2, slot27 == 0)
	setActive(slot20, slot27 == 1)
	setActive(slot5, slot27 == 2)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot21_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot20, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot21_1)
	end, SFX_PANEL)
end

slot0.UpdatePTList = function(slot0)
	local slot1, slot2, slot9, slot10, slot14
	if not slot0.ptData then
		return
	end

	slot1 = slot0.ptData:getTargetLevel()
	slot2 = slot0.ActPT:getConfig("config_client").story

	if checkExist(slot2, {
		slot1
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot2[slot1][1])
	end

	slot3, slot4 = slot0.ptData:GetResProgress()
	slot5 = slot0.ptData:GetTotalResRequire()

	setSlider(slot0.rightStage:Find("slider"), 0, 1, math.min(slot3, slot4) / slot5)
	setSlider(slot0.rightStage:Find("slider_total"), 0, 1, slot0.ptData:GetUnlockedMaxResRequire() / slot5)

	slot9 = slot0.ptData:CanGetAward()
	slot10 = slot0.ptData:CanGetNextAward()
	slot13 = slot0.rightStage
	slot14 = slot13

	setActive(slot13.Find(slot14, "battle_btn"), slot0.ptData:CanGetMorePt() and not slot9 and slot10)
	setActive(slot0.rightStage:Find("get_btn"), slot9)
	setActive(slot0.rightStage:Find("got_btn"), not slot10)
end

slot0.OnDestroy = function(slot0)
	if slot0.spineLRQ then
		slot0.spineLRQ:Stop()

		slot0.spineLRQ = nil
	end

	if slot0.spine then
		slot0.spine.transform.localScale = Vector3.one

		pg.PoolMgr.GetInstance():ReturnSpineChar("beierfasite_4", slot0.spine)

		slot0.spine = nil
	end
end

return slot0
