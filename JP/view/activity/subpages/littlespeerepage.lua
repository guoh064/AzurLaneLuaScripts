local slot0_0
slot0_0 = class("LittleSpeeRePage", import(".TemplatePage.PtTemplatePage"))
slot0_0.FILL_ANI_TIME = 0.5
slot0_0.IMAGE_ANI_TIME = 0.5
slot0_0.IMAGE_MAX_SCALE = Vector3(2, 2, 2)
slot0_0.TEXT_ANI_TIME = 0.3
slot0_0.TEXT_MAX_SCALE = Vector3(3, 3, 3)

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.heartTpl = slot0.bg:Find("HeartTpl")
	slot0.heartContainer = slot0.bg:Find("HeartContainer")
	slot0.helpBtn = slot0.bg:Find("help_btn")
	slot0.getFinalBtn = slot0.bg:Find("get_final_btn")
	slot0.gotFinalBtn = slot0.bg:Find("got_final_btn")
	slot0.performBtn = slot0.bg:Find("perform_btn")
	slot0.performImage = slot0.performBtn:Find("image")
	slot0.performText = slot0.performBtn:Find("text")
	slot0.performReBtn = slot0.bg:Find("perform_re_btn")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_0.super.OnFirstFlush(slot0_1)

	slot1 = slot0_1.activity
	slot0_1.storyName = slot1:getConfig("config_client").performStory
	slot1 = slot0_1.activity
	slot0_1.activateStoryName = slot1:getConfig("config_client").activateStory
	slot0_1.heartUIItemList = UIItemList.New(slot0_1.heartContainer, slot0_1.heartTpl)
	slot1 = slot0_1.heartUIItemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot2.name = slot3
			slot5 = slot2:Find("Full")

			setFillAmount(slot5, 1)
			setActive(slot5, slot3 <= slot0_1.ptData:GetLevel())
		end
	end)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.littleSpee_npc.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.LEVEL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:OnGetBtnClick()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getFinalBtn, function ()
		slot0_1:OnGetBtnClick()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.performBtn, function ()
		local slot0
		slot0 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot0_1.storyName)

		assert(slot0 and slot0 ~= 0, "Missing Story Stage ID: " .. (slot0_1.storyName or "NIL"))
		slot0_1:emit(ActivityMediator.GO_PERFORM_COMBAT, {
			stageId = slot0
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.performReBtn, function ()
		local slot0
		slot0 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot0_1.storyName)

		assert(slot0 and slot0 ~= 0, "Missing Story Stage ID: " .. (slot0_1.storyName or "NIL"))
		slot0_1:emit(ActivityMediator.GO_PERFORM_COMBAT, {
			memory = true,
			stageId = slot0
		})
	end, SFX_PANEL)
	setActive(slot0_1.performReBtn, false)
	setActive(slot0_1.performBtn, false)
	setActive(slot0_1.getFinalBtn, false)

	slot0_1.inGetProcess = false
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot8
	slot0_0.super.OnUpdateFlush(slot0_1)

	slot1, slot2 = slot0_1.ptData:GetLevelProgress()

	slot0_1.heartUIItemList:align(slot2)

	if slot1 == slot2 then
		setActive(slot0_1.getBtn, false)
		setActive(slot0_1.gotBtn, false)

		slot3 = slot0_1.ptData:CanGetAward()
		slot4 = slot0_1.ptData:CanGetNextAward()
		slot5 = pg.NewStoryMgr.GetInstance():IsPlayed(slot0_1.storyName)

		setActive(slot0_1.performBtn, not slot5 and slot3)

		slot8 = slot5

		setActive(slot0_1.performReBtn, slot8)

		slot8 = slot5 and slot3

		setActive(slot0_1.getFinalBtn, slot8)
		setActive(slot0_1.gotFinalBtn, slot5 and not slot4)

		if not slot5 and slot3 then
			pg.NewStoryMgr.GetInstance():Play(slot0_1.activateStoryName)
			setActive(slot0_1.performBtn, true)
			setLocalScale(slot0_1.performImage, Vector3.one)
			slot0_1:managedTween(LeanTween.scale, nil, slot0_1.performImage, slot0_0.IMAGE_MAX_SCALE, slot0_0.IMAGE_ANI_TIME)
			slot0_1:managedTween(LeanTween.alphaCanvas, nil, GetOrAddComponent(slot0_1.performImage, typeof(CanvasGroup)), 1, slot0_0.IMAGE_ANI_TIME / 2):setFrom(0)
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_1:managedTween(LeanTween.alphaCanvas, nil, GetOrAddComponent(slot0_1.performImage, typeof(CanvasGroup)), 0, slot0_0.IMAGE_ANI_TIME / 2)
			end, slot0_0.IMAGE_ANI_TIME / 2, nil)
			setLocalScale(slot0_1.performText, slot0_0.TEXT_MAX_SCALE)
			slot0_1:managedTween(LeanTween.scale, nil, slot0_1.performText, Vector3.one, slot0_0.TEXT_ANI_TIME)
			slot0_1:managedTween(LeanTween.alphaCanvas, nil, GetOrAddComponent(slot0_1.performText, typeof(CanvasGroup)), 1, slot0_0.TEXT_ANI_TIME):setFrom(0)
		else
			setActive(slot0_1.performBtn, false)
		end
	end
end

slot0_0.OnGetBtnClick = function(slot0_1)
	local slot1, slot2, slot4, slot7, slot8_1
	if slot0_1.inGetProcess then
		return
	end

	slot0_1.inGetProcess = true
	slot1 = {}
	slot2 = slot0_1.ptData:GetAward()
	slot4 = getProxy(PlayerProxy):getRawData()
	slot7, slot8_1 = Task.StaticJudgeOverflow(slot4.gold, slot4.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
		{
			slot2.type,
			slot2.id,
			slot2.count
		}
	})

	if slot7 then
		table.insert(slot1, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("award_max_warning"),
				items = slot8_1,
				onYes = slot0
			})
		end)

		slot0_1.inGetProcess = false
	end

	table.insert(slot1, function (slot0_2)
		local slot1, slot3, slot2_2
		slot1 = slot0_1.ptData
		slot2_2 = slot0_1.heartContainer
		slot2_2 = slot2_2:Find(slot1:GetLevelProgress() .. "/Full")

		setFillAmount(slot2_2, 0)
		setActive(slot2_2, true)

		slot3 = slot0_1
		slot3 = slot3:managedTween(LeanTween.value, nil, go(slot2_2), 0, 1, slot0_0.FILL_ANI_TIME)
		slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
			setFillAmount(slot2_2, slot0)
		end))

		slot3:setOnComplete(System.Action(function ()
			slot0_2()
		end))
	end)
	seriesAsync(slot1, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.ptData:GetResProgress()

		slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot1
		})

		slot0_1.inGetProcess = false
	end)
end

return slot0_0
