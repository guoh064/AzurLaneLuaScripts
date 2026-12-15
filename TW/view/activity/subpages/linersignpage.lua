slot0 = class("LinerSignPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.lockNamed = PLATFORM_CODE == PLATFORM_CH and LOCK_NAMED
	slot0.bg = slot0._tf:Find("AD")
	slot0.signTF = slot0.bg:Find("sign")
	slot0.items = slot0.signTF:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.items:Find("tpl"))
	slot0.signBtn = slot0.signTF:Find("get")
	slot0.signGreyBtn = slot0.signTF:Find("get_grey")
	slot0.countText = slot0.signTF:Find("count_bg/count")
	slot0.namedTF = slot0.bg:Find("named")
	slot0.nameInput = slot0.namedTF:Find("input/nickname")
	slot0.sureBtn = slot0.namedTF:Find("sure")
	slot0.linerTF = slot0.bg:Find("liner")
	slot0.linerInput = slot0.linerTF:Find("name/input")
	slot0.linerBtn = slot0.linerTF:Find("go")

	setText(slot0.linerBtn:Find("lock/Text"), i18n("liner_sign_unlock_tip"))

	slot0.nameInput:GetComponent(typeof(InputField)).interactable = not slot0.lockNamed

	setActive(slot0.namedTF:Find("input/pan"), not slot0.lockNamed)

	slot0.linerInput:GetComponent(typeof(InputField)).interactable = not slot0.lockNamed

	setActive(slot0.linerTF:Find("name/edit"), not slot0.lockNamed)
end

slot0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = underscore.flatten(slot0.activity:getConfig("config_data"))
	slot0.taskConfig = pg.task_data_template
	slot0.preStory = slot0.activity:getConfig("config_client").preStory

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		if slot0 == UIItemList.EventInit then
			local slot6_2
			slot3 = slot1 + 1
			slot6_2 = Drop.Create(slot0_1.taskConfig[slot0_1.taskGroup[slot3]].award_display[1])

			updateDrop(slot2:Find("item_mask/item"), slot6_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)
			GetImageSpriteFromAtlasAsync("ui/activityuipage/linersignpage_atlas", "D" .. slot3, slot2:Find("day"), true)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot4 = slot0_1.taskGroup[slot3]
			slot5 = slot0_1.taskProxy:getTaskById(slot4)
			slot5 = slot5 or slot0_1.taskProxy:getFinishTaskById(slot4)

			setActive(slot2:Find("cur"), slot3 == slot0_1.nday)
			setActive(slot2:Find("got"), slot3 < slot0_1.nday or slot5 and slot5:getTaskStatus() == 2)
		end
	end)
	onButton(slot0_1, slot0_1.signBtn, function ()
		if not slot0_1.remainCnt or slot0_1.remainCnt <= 0 then
			return
		end

		seriesAsync({
			function (slot0)
				local slot1
				slot1 = slot0_1.activity:getConfig("config_client").story

				if checkExist(slot1, {
					slot0_1.nday
				}, {
					1
				}) then
					pg.NewStoryMgr.GetInstance():Play(slot1[slot0_1.nday][1], slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				if slot0_1.curTaskVO:getTaskStatus() == 1 then
					slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.curTaskVO, slot0)
				else
					slot0()
				end
			end
		})
	end, SFX_PANEL)

	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot0_1.defaultName = slot1:GetName()

	setInputText(slot0_1.nameInput, slot0_1.defaultName)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.nameInput)

		if slot0 == "" then
			return
		end

		if slot0 ~= slot0_1.defaultName and not nameValidityCheck(slot0, 4, 14, {
			"spece_illegal_tip",
			"login_newPlayerScene_name_tooShort",
			"login_newPlayerScene_name_tooLong",
			"login_newPlayerScene_invalideName"
		}) then
			return
		end

		slot0_1:emit(ActivityMediator.STORE_DATE, {
			actId = ActivityConst.LINER_NAMED_ID,
			strValue = slot0,
			callback = function ()
				slot0_1:OnUpdateFlush()
			end
		})
	end, SFX_PANEL)
	onInputEndEdit(slot0_1, slot0_1.linerInput, function (slot0)
		if not slot0_1:IsNamed() then
			return
		end

		if slot0 ~= slot0_1.defaultName and not nameValidityCheck(slot0, 4, 14, {
			"spece_illegal_tip",
			"login_newPlayerScene_name_tooShort",
			"login_newPlayerScene_name_tooLong",
			"login_newPlayerScene_invalideName"
		}) then
			setInputText(slot0_1.linerInput, slot0_1.lastName)

			return
		else
			slot0_1:emit(ActivityMediator.STORE_DATE, {
				actId = ActivityConst.LINER_NAMED_ID,
				strValue = slot0,
				callback = function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("liner_name_modify"))
					slot0_1:OnUpdateFlush()
				end
			})
		end
	end)
	onButton(slot0_1, slot0_1.linerBtn, function ()
		if slot0_1:IsLockLiner() then
			return
		end

		seriesAsync({
			function (slot0)
				if slot0_1.preStory and slot0_1.preStory ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot0_1.preStory) then
					pg.NewStoryMgr.GetInstance():Play(slot0_1.preStory, slot0)
				else
					slot0()
				end
			end
		}, function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.LINER)
		end)
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot4
	slot0.nday = slot0.activity.data3
	slot1 = slot0:IsFinishSign()

	setActive(slot0.signTF, not slot1)

	slot4 = slot1 and not slot0:IsNamed()

	setActive(slot0.namedTF, slot4)
	setActive(slot0.linerTF, slot1 and slot0:IsNamed())
	setActive(slot0.linerBtn:Find("lock"), slot0:IsLockLiner())

	if not slot1 then
		slot2 = slot0.taskGroup[slot0.nday]
		slot0.curTaskVO = slot0.taskProxy:getTaskById(slot2) or slot0.taskProxy:getFinishTaskById(slot2)
		slot0.remainCnt = math.min(slot0.activity:getDayIndex(), #slot0.taskGroup) - slot0.nday

		if slot0.curTaskVO:getTaskStatus() == 1 then
			slot0.remainCnt = slot0.remainCnt + 1
		end

		setActive(slot0.signBtn, slot0.remainCnt > 0)
		setActive(slot0.signGreyBtn, slot0.remainCnt <= 0)
		setText(slot0.countText, i18n("liner_sign_cnt_tip") .. slot0.remainCnt)
		slot0.uilist:align(#slot0.taskGroup)
	else
		slot0.lastName = getProxy(ActivityProxy):getActivityById(ActivityConst.LINER_NAMED_ID):getStrData1()

		setInputText(slot0.linerInput, slot0.lastName)
	end
end

slot0.IsFinishSign = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.taskGroup[#slot0.taskGroup]
	slot2 = slot0.taskProxy
	slot3 = slot2
	slot2 = slot2.getTaskById(slot3, slot1)

	if not slot2 then
		slot2 = slot0.taskProxy
		slot3 = slot2
		slot2 = slot2.getFinishTaskById(slot3, slot1)
	end

	return slot2 and slot2:getTaskStatus() == 2
end

slot0.IsNamed = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1
	slot1 = slot1.getActivityById(slot2, ActivityConst.LINER_NAMED_ID)

	return slot1 and not slot1:isEnd() and slot1:getStrData1() ~= ""
end

slot0.IsLockLiner = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.LINER_ID)

	return not slot1 or slot1:isEnd()
end

return slot0
