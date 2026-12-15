local slot0_0
slot0_0 = class("PlantNaximofuPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.clickTime = nil
end

slot0_0.initSkin = function(slot0_1)
	local slot5, slot4_1
	slot0_1.showItemNum = slot0_1.activity.data3 < slot0_1.itmeNum and slot0_1.activity.data3 or slot0_1.itmeNum
	slot0_1.skinTf = findTF(slot0_1._tf, "AD/skinPage")

	setActive(slot0_1.skinTf, false)

	slot0_1.descClose = findTF(slot0_1._tf, "AD/skinPage/descClose")

	setText(slot0_1.descClose, i18n("island_act_tips1"))

	slot0_1.skinIndex = 1

	slot0_1:pageUpdate()

	slot0_1.bottom = findTF(slot0_1.skinTf, "bottom")

	onButton(slot0_1, slot0_1.bottom, function ()
		if slot0_1.clickTime and Time.realtimeSinceStartup - slot0_1.clickTime < 0.5 then
			return
		end

		slot0_1.clickTime = Time.realtimeSinceStartup

		slot0_1:displayWindow(false)

		if slot0_1.playHandle then
			slot0_1.playHandle()

			slot0_1.playHandle = nil
		end
	end)
	onButton(slot0_1, findTF(slot0_1.skinTf, "leftGo/left"), function ()
		if slot0_1.clickTime and Time.realtimeSinceStartup - slot0_1.clickTime < 0.5 then
			return
		end

		slot0_1.clickTime = Time.realtimeSinceStartup

		if slot0_1.skinIndex > 1 then
			local slot0_2
			slot0_2 = slot0_1.displayDayList[slot0_1.skinIndex]
			slot0_1.skinIndex = slot0_1.skinIndex - 1

			slot0_1:updateSkinUI()
			setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), true)
			slot0_1:StartTimer(function ()
				setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), false)
			end)
			findTF(slot0_1.skinTf, "skins/skin" .. slot0_2):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_left")
		end
	end)

	slot4_1 = function()
		if slot0_1.clickTime and Time.realtimeSinceStartup - slot0_1.clickTime < 0.5 then
			return
		end

		slot0_1.clickTime = Time.realtimeSinceStartup

		if slot0_1.displayDayList[slot0_1.skinIndex] < slot0_1.showItemNum then
			local slot0_2
			slot0_2 = slot0_1.displayDayList[slot0_1.skinIndex]
			slot0_1.skinIndex = slot0_1.skinIndex + 1

			slot0_1:updateSkinUI()
			setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), true)
			slot0_1:StartTimer(function ()
				setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), false)
			end)
			findTF(slot0_1.skinTf, "skins/skin" .. slot0_1.displayDayList[slot0_1.skinIndex]):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_right")
		end
	end

	onButton(slot0_1, findTF(slot0_1.skinTf, "rightGo/right"), slot4_1)

	for slot4_1 = 1, #slot0_1.displayDayList do
		slot5 = slot0_1.displayDayList[slot4_1]

		onButton(slot0_1, findTF(slot0_1.skinTf, "page/" .. slot5), function ()
			if slot0_1.clickTime and Time.realtimeSinceStartup - slot0_1.clickTime < 0.5 then
				return
			end

			slot0_1.clickTime = Time.realtimeSinceStartup

			if slot0_1.skinIndex ~= slot4_1 then
				local slot1_2
				slot1_2 = slot0_1.displayDayList[slot0_1.skinIndex]

				if slot0_1.skinIndex < slot4_1 then
					slot0_1.skinIndex = slot0_1.skinIndex + 1

					slot0_1:updateSkinUI()
					setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot1_2), true)
					slot0_1:StartTimer(function ()
						setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot1_2), false)
					end)
					findTF(slot0_1.skinTf, "skins/skin" .. slot0_1.displayDayList[slot0_1.skinIndex]):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_right")
				elseif slot0_1.skinIndex > 1 then
					slot0_1.skinIndex = slot0_1.skinIndex - 1

					slot0_1:updateSkinUI()
					setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot1_2), true)
					slot0_1:StartTimer(function ()
						setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot1_2), false)
					end)
					findTF(slot0_1.skinTf, "skins/skin" .. slot1_2):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_left")
				end
			end
		end)
		setActive(findTF(slot0_1.skinTf, "page/" .. slot5), slot5 <= slot0_1.showItemNum)
	end
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5_1
	slot0_0.super.UpdateTask(slot0_1, slot1, slot2)

	slot4 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot5_1 = slot0_1.taskProxy:getTaskById(slot4)
	slot5_1 = slot5_1 or slot0_1.taskProxy:getFinishTaskById(slot4)

	onButton(slot0_1, slot2:Find("get_btn"), function ()
		if slot0_1.nday <= slot0_1.itmeNum then
			slot0_1.playHandle = function()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot5_1)
			end

			if slot0_1:GetDayIndex(slot0_1.displayDayList, slot0_1.nday) then
				slot0_1.skinIndex = slot0_1:GetNextDayIndex(slot0_1.displayDayList, slot0_1.nday)

				slot0_1:displayWindow(true)
			else
				slot0_1.playHandle()

				slot0_1.playHandle = nil
			end
		else
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot5_1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("got_btn"), function ()
		slot0_1:displayWindow(true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bg:Find("review_btn"), function ()
		slot0_1:displayWindow(true)
	end, SFX_PANEL)
end

slot0_0.GetDayIndex = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot1) do
		if slot7 == slot2 then
			return slot6
		end
	end
end

slot0_0.GetNextDayIndex = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot1) do
		if slot2 <= slot7 then
			return slot6
		end
	end

	return 1
end

slot0_0.GetLastDay = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot1) do
		if slot7 == slot2 then
			return slot0.displayDayList[slot6 - 1]
		end
	end

	return 0
end

slot0_0.pageUpdate = function(slot0)
	for slot4, slot5 in ipairs(slot0.displayDayList) do
		setActive(findTF(slot0.skinTf, "page/" .. slot5), slot5 <= slot0.showItemNum)
		setActive(findTF(slot0.skinTf, "page/" .. slot5 .. "/selected"), slot0.skinIndex == slot4)
		setActive(findTF(slot0.skinTf, "skins/skin" .. slot5), slot0.skinIndex == slot4)

		findTF(slot0.skinTf, "skins/skin" .. slot5):GetComponent(typeof(Image)).fillAmount = 1
	end
end

slot0_0.OnFirstFlush = function(slot0)
	slot0.displayDayList = slot0.activity:getConfig("config_client").displayDay or {
		0,
		1,
		2,
		3,
		4,
		5,
		6,
		7
	}
	slot0.itmeNum = #slot0.activity:getConfig("config_data")

	slot0_0.super.OnFirstFlush(slot0)

	slot0.skinIndex = slot0:GetNextDayIndex(slot0.displayDayList, slot0.itmeNum < slot0.activity.data3 and 0 or slot0.activity.data3)

	slot0:initSkin()
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1
	slot0.nday = slot0.activity.data3
	slot1 = slot0.activity:getConfig("config_client").story

	if checkExist(slot1, {
		1
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot1[1][1])
	end

	slot0.uilist:align(#slot0.taskGroup[slot0.nday])
end

slot0_0.updateSkinUI = function(slot0)
	if slot0.playHandle then
		setActive(findTF(slot0.skinTf, "leftGo"), false)
		setActive(findTF(slot0.skinTf, "rightGo"), false)
		setActive(findTF(slot0.skinTf, "page"), false)
	else
		if slot0.skinIndex > 1 then
			findTF(slot0.skinTf, "leftGo/left"):GetComponent(typeof(CanvasGroup)).alpha = 1
		else
			findTF(slot0.skinTf, "leftGo/left"):GetComponent(typeof(CanvasGroup)).alpha = 0.2
		end

		if slot0.displayDayList[slot0.skinIndex] < slot0.showItemNum then
			findTF(slot0.skinTf, "rightGo/right"):GetComponent(typeof(CanvasGroup)).alpha = 1
		else
			findTF(slot0.skinTf, "rightGo/right"):GetComponent(typeof(CanvasGroup)).alpha = 0.2
		end

		setActive(findTF(slot0.skinTf, "page"), true)
	end

	slot0:pageUpdate()
end

slot0_0.displayWindow = function(slot0_1, slot1)
	local slot2, slot3
	if slot0_1.blurFlag == slot1 then
		return
	end

	if slot1 then
		setActive(slot0_1.skinTf, true)
		slot0_1.skinTf:GetComponent(typeof(Animation)):Play("anim_plantNaximofu_in")
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.skinTf, {
			staticBlur = true
		})

		slot2 = slot0_1.taskGroup[slot0_1.nday][1]
		slot3 = slot0_1.taskProxy:getTaskById(slot2)
		slot3 = slot3 or slot0_1.taskProxy:getFinishTaskById(slot2)
		slot0_1.showItemNum = slot0_1.activity.data3 < slot0_1.itmeNum and slot0_1.activity.data3 or slot0_1.itmeNum

		if slot3:getTaskStatus() ~= 2 then
			slot0_1.showItemNum = slot0_1.showItemNum - 1
		end

		slot0_1:updateSkinUI()

		if slot0_1.playHandle then
			local slot5_1
			slot5_1 = slot0_1:GetLastDay(slot0_1.displayDayList, slot0_1.nday)

			setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot5_1), true)
			slot0_1:StartTimer(function ()
				setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot5_1), false)
			end)
			findTF(slot0_1.skinTf, "skins/skin" .. slot0_1.displayDayList[slot0_1.skinIndex]):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_right")
		end
	else
		slot2 = pg.UIMgr.GetInstance()

		slot2:UnOverlayPanel(slot0_1.skinTf)

		slot2 = slot0_1.skinTf
		slot2 = slot2:GetComponent(typeof(Animation))

		slot2:Play("anim_plantNaximofu_out")
		slot0_1:StartTimer(function ()
			setActive(slot0_1.skinTf, false)
			SetParent(slot0_1.skinTf, slot0_1._tf)
		end)
	end

	slot0_1.blurFlag = slot1
end

slot0_0.StartTimer = function(slot0, slot1)
	slot0:RemoveTimer()

	slot0.timer = Timer.New(slot1, 0.5, 1)

	slot0.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0:displayWindow(false)
	slot0:RemoveTimer()
end

slot0_0.GetProgressColor = function(slot0)
	return "#34480CFF", "#34480C66"
end

return slot0_0
