local slot0_0, slot1_0, slot2_0
slot0_0 = class("ZhenhaiMuseumPage", import(".TemplatePage.SkinTemplatePage"))
slot1_0 = 7
slot2_0 = nil

slot0_0.initSkin = function(slot0_1)
	local slot4_1
	slot0_1.showItemNum = slot0_1.activity.data3 < slot1_0 and slot0_1.activity.data3 or slot1_0
	slot0_1.skinTf = findTF(slot0_1._tf, "AD/skinPage")

	setActive(slot0_1.skinTf, false)

	slot0_1.descClose = findTF(slot0_1._tf, "AD/skinPage/descClose")

	setText(slot0_1.descClose, i18n("island_act_tips1"))

	slot0_1.skinIndex = 0

	slot0_1:pageUpdate()

	slot0_1.bottom = findTF(slot0_1.skinTf, "bottom")

	onButton(slot0_1, slot0_1.bottom, function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 0.5 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.playHandle then
			slot0_1.playHandle()

			slot0_1.playHandle = nil
		end

		slot0_1:displayWindow(false)
	end)
	onButton(slot0_1, findTF(slot0_1.skinTf, "left"), function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 0.5 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.skinIndex > 0 then
			local slot0_2
			slot0_2 = slot0_1.skinIndex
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
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 0.5 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.skinIndex < slot0_1.showItemNum then
			local slot0_2
			slot0_2 = slot0_1.skinIndex
			slot0_1.skinIndex = slot0_1.skinIndex + 1

			slot0_1:updateSkinUI()
			setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), true)
			slot0_1:StartTimer(function ()
				setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), false)
			end)
			findTF(slot0_1.skinTf, "skins/skin" .. slot0_1.skinIndex):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_right")
		end
	end

	onButton(slot0_1, findTF(slot0_1.skinTf, "right"), slot4_1)

	for slot4_1 = 0, slot1_0 do
		onButton(slot0_1, findTF(slot0_1.skinTf, "page/" .. slot4_1), function ()
			if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 0.5 then
				return
			end

			slot2_0 = Time.realtimeSinceStartup

			if slot0_1.skinIndex ~= slot4_1 then
				local slot0_2
				slot0_2 = slot0_1.skinIndex

				if slot0_1.skinIndex < slot4_1 then
					slot0_1.skinIndex = slot0_1.skinIndex + 1

					slot0_1:updateSkinUI()
					setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), true)
					slot0_1:StartTimer(function ()
						setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), false)
					end)
					findTF(slot0_1.skinTf, "skins/skin" .. slot0_1.skinIndex):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_right")
				else
					slot0_1.skinIndex = slot0_1.skinIndex - 1

					slot0_1:updateSkinUI()
					setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), true)
					slot0_1:StartTimer(function ()
						setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot0_2), false)
					end)
					findTF(slot0_1.skinTf, "skins/skin" .. slot0_2):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_left")
				end
			end
		end)
		setActive(findTF(slot0_1.skinTf, "page/" .. slot4_1), slot4_1 <= slot0_1.showItemNum)
	end

	setActive(slot0_1.skinTf, false)
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5_1
	slot0_0.super.UpdateTask(slot0_1, slot1, slot2)

	slot4 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot5_1 = slot0_1.taskProxy:getTaskById(slot4)
	slot5_1 = slot5_1 or slot0_1.taskProxy:getFinishTaskById(slot4)

	onButton(slot0_1, slot2:Find("get_btn"), function ()
		if slot0_1.nday <= slot1_0 then
			slot0_1.skinIndex = slot0_1.nday

			slot0_1.playHandle = function()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot5_1)
			end

			slot0_1:displayWindow(true)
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

slot0_0.pageUpdate = function(slot0)
	for slot4 = 0, slot1_0 do
		setActive(findTF(slot0.skinTf, "page/" .. slot4), slot4 <= slot0.showItemNum)
		setActive(findTF(slot0.skinTf, "page/" .. slot4 .. "/selected"), slot0.skinIndex == slot4)
		setActive(findTF(slot0.skinTf, "skins/skin" .. slot4), slot0.skinIndex == slot4)

		findTF(slot0.skinTf, "skins/skin" .. slot4):GetComponent(typeof(Image)).fillAmount = 1
	end
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)

	slot0.skinIndex = slot1_0 < slot0.activity.data3 and 0 or slot0.activity.data3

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
		setActive(findTF(slot0.skinTf, "left"), false)
		setActive(findTF(slot0.skinTf, "right"), false)
		setActive(findTF(slot0.skinTf, "page"), false)
	else
		setActive(findTF(slot0.skinTf, "left"), slot0.skinIndex > 0)
		setActive(findTF(slot0.skinTf, "right"), slot0.skinIndex < slot0.showItemNum)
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
		slot0_1.skinTf:GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_in")
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.skinTf, {
			staticBlur = true
		})

		slot2 = slot0_1.taskGroup[slot0_1.nday][1]
		slot3 = slot0_1.taskProxy:getTaskById(slot2)
		slot3 = slot3 or slot0_1.taskProxy:getFinishTaskById(slot2)
		slot0_1.showItemNum = slot0_1.activity.data3 < slot1_0 and slot0_1.activity.data3 or slot1_0

		if slot3:getTaskStatus() ~= 2 then
			slot0_1.showItemNum = slot0_1.showItemNum - 1
		end

		slot0_1:updateSkinUI()

		if slot0_1.playHandle then
			local slot5_1
			slot5_1 = slot0_1.nday - 1

			setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot5_1), true)
			slot0_1:StartTimer(function ()
				setActive(findTF(slot0_1.skinTf, "skins/skin" .. slot5_1), false)
			end)
			findTF(slot0_1.skinTf, "skins/skin" .. slot0_1.skinIndex):GetComponent(typeof(Animation)):Play("anim_zhenhaimuseum_skin_right")
		end
	else
		slot2 = pg.UIMgr.GetInstance()

		slot2:UnOverlayPanel(slot0_1.skinTf)

		slot2 = slot0_1.skinTf
		slot2 = slot2:GetComponent(typeof(Animation))

		slot2:Play("anim_zhenhaimuseum_out")
		slot0_1:StartTimer(function ()
			setActive(slot0_1.skinTf, false)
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
	return "#435271", "#5D7B97"
end

return slot0_0
