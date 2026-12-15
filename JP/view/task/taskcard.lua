local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("TaskCard")
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3
slot5_0 = 4
slot6_0 = 0.3

slot0_0.Type2Tag = function(slot0)
	if not slot0_0.types then
		slot0_0.types = {
			"subtitle_main",
			"subtitle_brach",
			"subtitle_daily",
			"subtitle_week",
			"subtitle_brach",
			"subtitle_activity",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"subtitle_week",
			nil,
			nil,
			"subtitle_activity",
			[26.0] = "subtitle_activity",
			[36.0] = "subtitle_activity"
		}
	end

	return slot0_0.types[slot0]
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = tf(slot0._go)
	slot0.viewComponent = slot2
	slot0.frame = slot0._tf:Find("frame")
	slot0.descTxt = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.tagTF = slot0._tf:Find("frame/tag"):GetComponent(typeof(Image))
	slot0.rewardPanel = slot0._tf:Find("frame/awards")
	slot0._rewardModel = slot0.rewardPanel:GetChild(0)
	slot0.progressBar = slot0._tf:Find("frame/slider"):GetComponent(typeof(Slider))
	slot0.progressNum = slot0._tf:Find("frame/slider/Text"):GetComponent(typeof(Text))
	slot0.GotoBtn = slot0._tf:Find("frame/go_btn")
	slot0.GetBtn = slot0._tf:Find("frame/get_btn")
	slot0.storyIconFrame = slot0._tf:Find("frame/storyIcon")
	slot0.storyIcon = slot0._tf:Find("frame/storyIcon/icon")
	slot0._modelWidth = slot0.frame.rect.width + 100
	slot0.finishBg = slot0._tf:Find("frame/finish_bg")
	slot0.unfinishBg = slot0._tf:Find("frame/unfinish_bg")
	slot0.tip = slot0._tf:Find("frame/tip")
	slot0.cg = GetOrAddComponent(slot0._tf, "CanvasGroup")
	slot0.height = slot0._tf.rect.height
	slot0.urTag = slot0._tf:Find("frame/urTag")
	slot0.lockBg = slot0._tf:Find("lock_bg")
	slot0.lockTxt = slot0.lockBg:Find("btn/Text"):GetComponent(typeof(Text))
	slot0.sIconOldPosition = Vector2(0, 20)
	slot0.framePos = slot0.frame.localPosition
end

slot0_0.update = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot6, slot8, slot4_1
	assert(isa(slot1_1, Task), "should be an instance of Task")

	slot0_1.taskVO = slot1_1

	if slot1_1.id == 10302 then
		slot0_1._go.name = slot1_1.id
	end

	slot0_1.descTxt.text = slot1_1:getConfig("desc")
	slot0_1.tagTF.sprite = GetSpriteFromAtlas("ui/TaskUI_atlas", slot0_0.Type2Tag(slot1_1:GetRealType()))
	slot2 = slot1_1:getConfig("target_num")

	slot0_1:updateAwards(slot1_1:getConfig("award_display"))

	slot3 = slot1_1:getProgress()

	if slot1_1:isFinish() then
		slot0_1.progressNum.text = "COMPLETE"
	elseif slot1_1:getConfig("sub_type") == 1012 then
		slot0_1.progressNum.text = math.floor(slot3 / 100) .. "/" .. math.floor(slot2 / 100)
	else
		slot0_1.progressNum.text = slot3 .. "/" .. slot2
	end

	slot0_1.progressBar.value = slot3 / slot2

	slot0_1:updateBtnState(slot1_1)

	slot4_1 = slot1_1:getConfig("story_id")
	slot5 = slot1_1:IsUrTask()
	slot8 = slot5

	setActive(slot0_1.urTag, slot8)
	setActive(slot0_1.storyIconFrame, slot4_1 and slot4_1 ~= "" and not slot5)

	if slot4_1 and slot4_1 ~= "" then
		slot6 = slot1_1:getConfig("story_icon")

		LoadSpriteAsync((not slot6 or slot6 == "") and "memoryicon/task_icon_default" or "shipmodels/" .. slot6, function (slot0)
			if slot0 then
				setImageSprite(slot0_1.storyIcon, slot0, true)
				slot0_1:UpdateStoryIconPosition(slot1_1)
			end
		end)
		onButton(slot0_1, slot0_1.storyIconFrame, function ()
			pg.NewStoryMgr.GetInstance():Play(slot4_1, nil, true)
		end, SFX_PANEL)
	else
		removeOnButton(slot0_1.storyIconFrame)
	end

	slot0_1.cg.alpha = 1

	setActive(slot0_1.frame, true)
	setActive(slot0_1._go, true)

	slot0_1.frame.transform.localPosition = slot0_1.framePos
end

slot0_0.UpdateStoryIconPosition = function(slot0, slot1)
	local slot2
	slot2 = slot1:getConfig("story_icon_shift")

	if type(slot2) == "table" and #slot2 >= 2 then
		slot5 = slot0.sIconOldPosition

		setAnchoredPosition(slot0.storyIcon, {
			x = slot5.x + slot2[1],
			y = slot5.y + slot2[2]
		})
	else
		slot5 = slot0.sIconOldPosition

		setAnchoredPosition(slot0.storyIcon, {
			x = slot5.x + 0,
			y = slot5.y + 0
		})
	end
end

slot0_0.updateBtnState = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot1_0

	removeOnButton(slot0_1.GotoBtn)
	removeOnButton(slot0_1.GetBtn)

	if slot1_1:isLock() then
		slot2 = slot5_0
	elseif slot1_1:isFinish() then
		slot2 = slot1_1:isReceive() and slot4_0 or slot3_0

		onButton(slot0_1, slot0_1.GetBtn, function ()
			local slot0_2, slot1_2
			slot0_2 = function()
				if not slot0_1.isClick then
					slot0_1.isClick = true

					slot0_1:DoSubmitAnim(function ()
						slot0_1.isClick = nil

						slot0_1:Submit(slot1_1)
					end)
				end
			end

			slot1_2 = nil
			slot1_2 = coroutine.wrap(function ()
				local slot0, slot1
				if slot1_1:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM or slot1_1:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM or slot1_1:getConfig("sub_type") == TASK_SUB_TYPE_PLAYER_RES then
					slot0 = DROP_TYPE_ITEM

					if slot1_1:getConfig("sub_type") == TASK_SUB_TYPE_PLAYER_RES then
						slot0 = DROP_TYPE_RESOURCE
					end

					pg.MsgboxMgr.GetInstance():ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("sub_item_warning"),
						items = {
							{
								type = slot0,
								id = tonumber(slot1_1:getConfig("target_id")),
								count = slot1_1:getConfig("target_num")
							}
						},
						onYes = function ()
							slot1_2()
						end
					})
					coroutine.yield()
				end

				slot0, slot1 = slot1_1:judgeOverflow()

				if slot0 then
					pg.MsgboxMgr.GetInstance():ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("award_max_warning"),
						items = slot1,
						onYes = function ()
							slot1_2()
						end
					})
					coroutine.yield()
				end

				slot0_2()
			end)

			slot1_2()
		end, SFX_PANEL)
	else
		slot2 = slot2_0

		onButton(slot0_1, slot0_1.GotoBtn, function ()
			slot0_1:Skip(slot1_1)
		end, SFX_PANEL)
	end

	SetActive(slot0_1.GotoBtn, slot2 == slot2_0)
	SetActive(slot0_1.GetBtn, slot2 == slot3_0)
	setActive(slot0_1.finishBg, slot2 == slot3_0 or slot2 == slot4_0)
	setActive(slot0_1.unfinishBg, slot2 ~= slot3_0 and slot2 ~= slot4_0)
	setActive(slot0_1.tip, slot2 == slot3_0 or slot2 == slot4_0)
	setActive(slot0_1.lockBg, slot2 == slot5_0)
	setGray(slot0_1.frame, slot2 == slot5_0, true)

	if slot2 == slot5_0 then
		slot0_1.lockTxt.text = i18n("task_lock", slot1_1:getConfig("level"))
	end
end

slot0_0.Submit = function(slot0, slot1)
	if slot1.isWeekTask then
		slot0.viewComponent:onSubmitForWeek(slot1)
	elseif slot1:isAvatarTask() then
		slot0.viewComponent:onSubmitForAvatar(slot1)
	else
		slot0.viewComponent:onSubmit(slot1)
	end
end

slot0_0.Skip = function(slot0, slot1)
	slot0.viewComponent:onGo(slot1)
end

slot0_0.updateAwards = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot9, slot10
	slot2 = _.slice(slot1, 1, 3)
	slot3 = slot0_1.rewardPanel.childCount

	for slot7 = slot3, #slot2 - 1 do
		cloneTplTo(slot0_1._rewardModel, slot0_1.rewardPanel)
	end

	slot3 = slot0_1.rewardPanel.childCount

	for slot7 = 1, slot3 do
		slot8 = slot0_1.rewardPanel:GetChild(slot7 - 1)
		slot9 = slot7 <= #slot2

		setActive(slot8, slot9)

		if slot9 then
			local slot11_1
			slot10 = slot2[slot7]
			slot11_1 = {
				type = slot10[1],
				id = slot10[2],
				count = slot10[3]
			}

			updateDrop(slot8, slot11_1)
			setActive(findTF(slot8, "got"), Task.OwnSpAward(slot10))
			onButton(slot0_1, slot8, function ()
				slot0_1.viewComponent:emit(TaskMediator.ON_DROP, slot11_1)
			end, SFX_PANEL)
		end
	end
end

slot0_0.DoSubmitAnim = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = slot0_1.frame.localPosition
	slot3 = LeanTween.alphaCanvas(slot0_1.cg, 0, slot6_0)

	slot3:setFrom(1)

	slot3 = LeanTween.value(go(slot0_1.frame), slot2_1.x, slot2_1.x + slot0_1._modelWidth, slot6_0)
	slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.frame.transform.localPosition = Vector3(slot0, slot2_1.y, slot2_1.z)
	end))

	slot3:setOnComplete(System.Action(function ()
		slot0_1.frame.transform.localPosition = slot2_1

		setActive(slot0_1.frame, false)
		slot1_1()
	end))
end

slot0_0.dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0_0
