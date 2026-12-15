local slot0_0, slot1_0, slot2_0
slot0_0 = class("OtherworldMapScene", import("view.activity.BossSingle.BossSingleSceneTemplate"))
slot1_0 = "otherworld_scroll_value_x"
slot2_0 = "otherworld_mode"
slot0_0.MODE_STORY = 1
slot0_0.MODE_BATTLE = 2
slot0_0.NAME2INDEX = {
	xifangjudian = 1,
	dongfangjudian = 3,
	julongchaoxue = 5,
	zhongbujudian = 2,
	mowangcheng = 4
}
slot0_0.TYPE2NAME = {
	[BossSingleEnemyData.TYPE.EAST] = "xifangjudian",
	[BossSingleEnemyData.TYPE.NORMAL] = "zhongbujudian",
	[BossSingleEnemyData.TYPE.HARD] = "dongfangjudian",
	[BossSingleEnemyData.TYPE.SP] = "mowangcheng",
	[BossSingleEnemyData.TYPE.EX] = "julongchaoxue"
}
slot0_0.MAP_AREA_CNT = 5
slot0_0.MAP_AREA_START = 2
slot0_0.FLOAT_LEFT_MIN_Y = -100
slot0_0.FLOAT_ARROW_LIMIT_Y = {
	-50,
	50
}
slot0_0.STORY_TPL_HALF_WIDTH = 235
slot0_0.TERMINAL_DELAY_TIME = 0.5
slot0_0.MAP_ANIM_TIME = 0.8
slot0_0.DEFAULT_SCROLL_VALUE = 0.36

slot0_0.getUIName = function(slot0)
	return "OtherworldMapUI"
end

slot0_0.SetEventAct = function(slot0, slot1)
	slot0.eventAct = slot1
end

slot0_0.init = function(slot0)
	local slot1
	slot0_0.super.init(slot0)

	slot0.mapTF = slot0._tf:Find("map")
	slot0.bgTF = slot0.mapTF:Find("bg")
	slot0.mapContent = slot0.mapTF:Find("content")
	slot0.storiesTF = slot0.mapContent:Find("stories")
	slot0.storyTpl = slot0.storiesTF:Find("story_node")

	setActive(slot0.storyTpl, false)

	slot0.strongholdsTF = slot0.mapContent:Find("strongholds")
	slot0.locationsTF = slot0.mapContent:Find("locations")
	slot0.uiTF = slot0._tf:Find("ui")
	slot0.focusTF = slot0.uiTF:Find("focus")

	setActive(slot0.focusTF:Find("tpl"), false)

	slot0.topUI = slot0.uiTF:Find("top")
	slot0.ptIconTF = slot0.topUI:Find("res_panel/icon")
	slot0.ptValueTF = slot0.topUI:Find("res_panel/Text")
	slot0.leftUI = slot0.uiTF:Find("left")
	slot0.battleBtn = slot0.leftUI:Find("battle_btn")
	slot0.storyBtn = slot0.leftUI:Find("story_btn")
	slot0.leftArrow = slot0.leftUI:Find("arrow")
	slot0.rightArrow = slot0.uiTF:Find("right/arrow")
	slot1 = getProxy(PlayerProxy)
	slot0.playerId = slot1:getRawData().id
	slot0.battleHideLocations = {
		slot0.locationsTF:Find("2/xifangjudian"),
		slot0.locationsTF:Find("3/zhongbujudian"),
		slot0.locationsTF:Find("4/dongfangjudian"),
		slot0.locationsTF:Find("5/julongchaoxue"),
		slot0.locationsTF:Find("5/mowangcheng"),
		slot0.locationsTF:Find("wangdu")
	}
	slot0.clickMask = slot0.uiTF:Find("click_mask")

	setActive(slot0.clickMask, false)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot0_0.super.didEnter(slot0_1)
	slot0_1:SetNativeSizes()
	onButton(slot0_1, slot0_1.topUI:Find("return_btn"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topUI:Find("home_btn"), function ()
		slot0_1:quickExitFunc()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.topUI:Find("help_btn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.otherworld_map_help.tip
		})
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:PlaySwithAnim(function ()
			slot0_1:ShowBattleMode()
		end)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.storyBtn, function ()
		if not slot0_1.eventAct then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:PlaySwithAnim(function ()
			slot0_1:ShowStoryMode()
		end)
	end, SFX_CANCEL)

	slot3 = slot0_1.leftUI

	onButton(slot0_1, slot3:Find("terminal_btn"), function ()
		slot0_1:OpenTerminal()
	end, SFX_CANCEL)
	onScroll(slot0_1, slot0_1.mapTF, function (slot0)
		setActive(slot0_1.leftArrow, slot0.x > 0.1)
		setActive(slot0_1.rightArrow, slot0.x < 0.85)

		slot0_1.scrollValueX = slot0.x

		slot0_1:onDragFunction()
	end)
	GetImageSpriteFromAtlasAsync(Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot0_1.contextData.resId
	}):getIcon(), "", slot0_1.ptIconTF)
	slot0_1:InitStrongholds()
	slot0_1:InitStoryNodes()

	slot0_1.bgScale = slot0_1._tf.rect.height / 1440

	setLocalScale(slot0_1.mapTF, {
		x = slot0_1.bgScale,
		y = slot0_1.bgScale,
		z = slot0_1.bgScale
	})

	slot1, slot2, slot3 = getSizeRate()
	slot0_1.delta = Vector2(slot2 - 100, slot3 - 100) / 2
	slot0_1.extendLimit = Vector2(slot0_1.mapTF.rect.width * slot0_1.bgScale - slot0_1._tf.rect.width, slot0_1.mapTF.rect.height * slot0_1.bgScale - slot0_1._tf.rect.height) / 2

	if not slot0_1.contextData.mode then
		slot4 = PlayerPrefs.GetInt(slot2_0 .. slot0_1.playerId, 0)

		if slot4 == 0 then
			slot0_1.contextData.mode = slot0_0.MODE_BATTLE
		else
			slot0_1.contextData.mode = slot4
		end
	end

	slot4 = slot0_1.eventAct
	slot4 = slot4 and slot0_1.eventAct:getConfig("config_client").open_story

	if slot4 and slot4 ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot4) or not pg.NewStoryMgr.GetInstance():IsPlayed("NG0044") then
		slot0_1.contextData.mode = slot0_0.MODE_BATTLE
	end

	if slot0_1.contextData.mode == slot0_0.MODE_BATTLE then
		slot0_1:ShowBattleMode()
	elseif slot0_1.eventAct then
		slot0_1:ShowStoryMode()
	else
		slot0_1:ShowBattleMode()
	end

	slot0_1:UpdateView()
	seriesAsync({
		function (slot0)
			local slot1
			slot1 = PlayerPrefs.GetFloat(slot1_0 .. slot0_1.playerId, 0)

			if not PlayerPrefs.HasKey(slot1_0 .. slot0_1.playerId) then
				slot1 = slot0_0.DEFAULT_SCROLL_VALUE
			end

			scrollTo(slot0_1.mapTF, slot1, 0)
			slot0()
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1.eventAct
			slot1 = slot1 and slot0_1.eventAct:getConfig("config_client").open_story

			if slot1 and slot1 ~= "" then
				pg.NewStoryMgr.GetInstance():Play(slot1, slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0044", nil, slot0)
		end,
		function (slot0)
			if slot0_1.contextData.openTerminal then
				slot0_1:OpenTerminal({
					page = slot0_1.contextData.terminalPage,
					onExit = slot0
				})

				slot0_1.contextData.openTerminal = nil
				slot0_1.contextData.terminalPage = nil
			else
				slot0()
			end
		end
	}, function ()
		local slot0
		if slot0_1.eventAct and slot0_1.contextData.eventTriggerId then
			slot0 = slot0_1

			slot0:managedTween(LeanTween.delayedCall, function ()
				slot0_1:emit(OtherworldMapMediator.ON_EVENT_TRIGGER, {
					actId = slot0_1.eventAct.id,
					eventId = slot0_1.contextData.eventTriggerId
				})

				slot0_1.contextData.eventTriggerId = nil
			end, 0.02, nil)
		end
	end)
end

slot0_0.SetNativeSizes = function(slot0)
	eachChild(slot0.bgTF, function (slot0)
		eachChild(slot0, function (slot0)
			local slot1
			slot1 = slot0:GetComponent(typeof(Image))

			if slot1 then
				slot1:SetNativeSize()
			end
		end)
	end)
	eachChild(slot0.locationsTF, function (slot0)
		local slot1
		if slot0.childCount > 0 then
			eachChild(slot0, function (slot0)
				local slot1
				slot1 = slot0:GetComponent(typeof(Image))

				if slot1 then
					slot1:SetNativeSize()
				end
			end)
		else
			slot1 = slot0:GetComponent(typeof(Image))

			if slot1 then
				slot1:SetNativeSize()
			end
		end
	end)
	eachChild(slot0.strongholdsTF, function (slot0)
		local slot1, slot2
		slot2 = slot0
		slot1 = slot0.Find(slot2, "name/Image")
		slot2 = slot1 and slot1:GetComponent(typeof(Image))

		if slot2 then
			slot2:SetNativeSize()
		end
	end)
end

slot0_0.BindStronghold = function(slot0, slot1, slot2)
	onButton(slot0, slot0.strongholdsTF:Find(slot1 .. "/icon"), slot2, SFX_PANEL)
	onButton(slot0, slot0.strongholdsTF:Find(slot1 .. "/name"), slot2, SFX_PANEL)
end

slot0_0.InitStrongholds = function(slot0_1, slot1, slot2)
	local slot6
	slot6 = function()
		pg.SceneAnimMgr.GetInstance():OtherWorldCoverGoScene(SCENE.OTHERWORLD_BACKHILL)
	end

	slot0_1:BindStronghold("wangdu", slot6)

	for slot6, slot7_1 in pairs(slot0_0.NAME2INDEX) do
		slot0_1:BindStronghold(slot6, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1.contextData.bossActivity:CheckEntranceByIdx(slot7_1)

			if slot0 then
				slot0_1:ShowNormalFleet(slot7_1)
			else
				pg.TipsMgr.GetInstance():ShowTips(slot1)
			end
		end)
	end
end

slot0_0.InitStoryNodes = function(slot0_1)
	local slot1, slot3
	slot0_1.eventIds = {}
	slot0_1.nodeItemList = UIItemList.New(slot0_1.storiesTF, slot0_1.storyTpl)
	slot1 = slot0_1.nodeItemList

	slot1:make(function (slot0, slot1, slot2)
		local slot5, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot4_2 = slot0_1.eventIds[slot1 + 1]
			slot5 = slot0_1.eventAct:GetEventById(slot4_2)
			slot2.name = slot5.id

			slot2:GetComponent(typeof(Animation)):Stop()

			if not slot0_1.playInAnimId or slot0_1.playInAnimId ~= slot5.id then
				setLocalScale(slot2, Vector3.one)

				GetOrAddComponent(slot2, typeof(CanvasGroup)).alpha = 1
			end

			slot6, slot7 = unpack(slot5:GetPos())

			setAnchoredPosition(slot2, {
				x = slot6,
				y = slot7
			})
			setImageSprite(slot2:Find("type"), GetSpriteFromAtlas("ui/otherworldmapui_atlas", slot5:GetIconName()))
			setText(slot2:Find("title"), slot5:GetName())
			onButton(slot0_1, slot2, function ()
				if slot0_1.eventAct:CheckTrigger(slot4_2) then
					slot0_1:TriggerEvent(slot4_2)
				end
			end, SFX_CONFIRM)
		end
	end)

	slot3 = slot0_1.focusTF
	slot0_1.floatItemList = UIItemList.New(slot0_1.focusTF, slot3:Find("tpl"))
	slot1 = slot0_1.floatItemList

	slot1:make(function (slot0, slot1_2, slot2)
		local slot3, slot4
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.eventIds[slot1_2]
			slot4 = slot0_1.eventAct
			slot4 = slot4:GetEventById(slot3)
			slot2.name = slot3

			setImageSprite(slot2:Find("type"), GetSpriteFromAtlas("ui/otherworldmapui_atlas", slot4:GetIconName()))
			onButton(slot0_1, slot2, function ()
				slot0_1:FocusNode(slot0_1.eventIds[slot1_2])
			end, SFX_PANEL)
		end
	end)
end

slot0_0.onDragFunction = function(slot0)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18
	if not slot0_0.screenPoints then
		slot0_0.screenPoints = {
			Vector2(-slot0.delta.x, slot0.delta.y),
			Vector2(slot0.delta.x, slot0.delta.y),
			Vector2(slot0.delta.x, -slot0.delta.y),
			Vector2(-slot0.delta.x, -slot0.delta.y)
		}
	end

	for slot4, slot5 in ipairs(slot0.eventIds) do
		slot6 = slot0.nodeItemList.container:Find(tostring(slot5))

		if slot6 then
			slot7 = slot0._tf:InverseTransformPoint(slot6.position)
			slot8 = nil

			for slot12, slot13 in ipairs(slot0_0.screenPoints) do
				slot14 = slot0_0.screenPoints[slot12 % 4 + 1]
				slot15 = Vector2(slot7.x, slot7.y)

				if slot13.x < 0 then
					slot15.x = slot15.x + slot0_0.STORY_TPL_HALF_WIDTH
				end

				if slot13.x > 0 then
					slot15.x = slot15.x - slot0_0.STORY_TPL_HALF_WIDTH
				end

				slot16, slot17, slot18 = LineLine(Vector2.zero, slot15, slot13, slot14)

				if slot16 then
					slot8 = slot15 * slot17

					break
				end
			end

			slot9 = slot0.floatItemList.container:Find(tostring(slot5))
			slot10 = slot9:GetComponent(typeof(CanvasGroup))
			slot10.interactable = tobool(slot8)
			slot10.blocksRaycasts = tobool(slot8)
			slot10.alpha = tobool(slot8) and 1 or 0

			if slot8 then
				slot11 = slot8 * (1 - 50 / slot8:Magnitude())

				if slot11.x < 0 and slot11.y < slot0_0.FLOAT_LEFT_MIN_Y then
					slot11.y = slot0_0.FLOAT_LEFT_MIN_Y
				end

				if slot0_0.FLOAT_ARROW_LIMIT_Y[1] <= slot11.y and slot11.y <= slot0_0.FLOAT_ARROW_LIMIT_Y[2] then
					if slot11.x < 0 then
						setActive(slot0.leftArrow, false)
					end

					if slot11.x > 0 then
						setActive(slot0.rightArrow, false)
					end
				end

				setAnchoredPosition(slot9, slot11)

				slot14 = slot9:Find("arrow")

				setLocalEulerAngles(slot14, {
					z = math.rad2Deg * math.atan2(slot8.y, slot8.x)
				})
			end
		end
	end

	if slot0.contextData.mode == slot0_0.MODE_BATTLE then
		slot1 = nil
		slot6 = "wangdu"
		slot2 = slot0._tf:InverseTransformPoint(slot0.strongholdsTF:Find(slot6).position)
		slot2.x = slot2.x + 150

		for slot6, slot7 in ipairs(slot0_0.screenPoints) do
			slot9, slot10, slot11 = LineLine(Vector2.zero, slot2, slot7, slot0_0.screenPoints[slot6 % 4 + 1])

			if slot9 then
				slot1 = slot2 * slot10

				break
			end
		end

		setActive(slot0.leftArrow:Find("tip"), slot0.isShowWangduTip and slot1)

		slot3 = nil
		slot4 = slot0._tf:InverseTransformPoint(slot0.strongholdsTF:Find("mowangcheng").position)
		slot4.x = slot4.x + 100

		for slot8, slot9 in ipairs(slot0_0.screenPoints) do
			slot11, slot12, slot13 = LineLine(Vector2.zero, slot4, slot9, slot0_0.screenPoints[slot8 % 4 + 1])

			if slot11 then
				slot3 = slot4 * slot12

				break
			end
		end

		setActive(slot0.rightArrow:Find("tip"), slot0.isShowSpTip and slot3)
	end
end

slot0_0.FocusNode = function(slot0_1, slot1, slot2_1)
	local slot5, slot4_1
	slot4_1 = slot0_1.nodeItemList.container:Find(slot1).anchoredPosition * -1
	slot4_1.x = math.clamp(slot4_1.x, -slot0_1.extendLimit.x, slot0_1.extendLimit.x)
	slot4_1.y = math.clamp(slot4_1.y, -slot0_1.extendLimit.y, slot0_1.extendLimit.y)

	if slot0_1.twFocusId then
		LeanTween.cancel(slot0_1.twFocusId)

		slot0_1.twFocusId = nil
	end

	slot5 = {}

	table.insert(slot5, function (slot0)
		local slot1, slot2
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), false)

		slot1 = (slot0_1.mapTF.anchoredPosition - slot4_1).magnitude
		slot2 = slot1 > 0 and slot1 / (40 * math.sqrt(slot1))
		slot0_1.twFocusId = LeanTween.move(slot0_1.mapTF, Vector3(slot4_1.x, slot4_1.y), slot2 or 0):setEase(LeanTweenType.easeInOutSine):setOnUpdate(System.Action_float(function (slot0)
			slot0_1:onDragFunction()
		end)):setOnComplete(System.Action(slot0)).uniqueId
	end)
	seriesAsync(slot5, function ()
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), true)

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.FocusPoint = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot1_1.x = math.clamp(slot1_1.x, -slot0_1.extendLimit.x, slot0_1.extendLimit.x)
	slot1_1.y = math.clamp(slot1_1.y, -slot0_1.extendLimit.y, slot0_1.extendLimit.y)

	if slot0_1.twFocusId then
		LeanTween.cancel(slot0_1.twFocusId)

		slot0_1.twFocusId = nil
	end

	slot3 = {}

	table.insert(slot3, function (slot0)
		local slot1, slot2
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), false)

		slot1 = (slot0_1.mapTF.anchoredPosition - slot1_1).magnitude
		slot2 = slot1 > 0 and slot1 / (40 * math.sqrt(slot1))
		slot0_1.twFocusId = LeanTween.move(slot0_1.mapTF, Vector3(slot1_1.x, slot1_1.y), slot2 or 0):setEase(LeanTweenType.easeInOutSine):setOnUpdate(System.Action_float(function (slot0)
			slot0_1:onDragFunction()
		end)):setOnComplete(System.Action(slot0)).uniqueId
	end)
	seriesAsync(slot3, function ()
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), true)

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.TriggerEvent = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot3_1
	slot3_1 = slot0_1.eventAct
	slot3_1 = slot3_1:GetEventById(slot1_1)
	slot5 = slot3_1:GetStoryType()

	switch(slot5, {
		[SingleEvent.STORY_TYPE.STORY] = function ()
			seriesAsync({
				function (slot0)
					local slot1
					slot1 = slot3_1:GetStory()

					if slot1 and slot1 ~= "" then
						pg.NewStoryMgr.GetInstance():Play(slot1, slot0, true)
					end
				end
			}, function ()
				slot0_1:emit(OtherworldMapMediator.ON_EVENT_TRIGGER, {
					actId = slot0_1.eventAct.id,
					eventId = slot1_1
				})
			end)
		end,
		[SingleEvent.STORY_TYPE.BATTLE] = function ()
			seriesAsync({
				function (slot0)
					local slot1
					slot1 = tonumber(slot3_1:GetStory())

					if slot1 and slot1 > 0 then
						slot0_1:emit(OtherworldMapMediator.ON_PERFORM_COMBAT, slot1)
					end

					slot0_1.contextData.eventTriggerId = slot1_1
				end
			}, function ()
				existCall(slot2_1)
			end)
		end
	}, function ()
		pg.TipsMgr.GetInstance():ShowTips("trigger unkonw story_type: " .. slot3_1:GetStoryType())
	end)
end

slot0_0.UpdateToggleTip = function(slot0_1)
	local slot1, slot3
	if not slot0_1.eventAct then
		setActive(slot0_1.storyBtn:Find("new"), false)
		setActive(slot0_1.battleBtn:Find("new"), false)

		return
	end

	slot1 = slot0_1.eventAct:GetAllEventIds()
	slot3 = underscore.any(slot1, function (slot0)
		local slot1, slot2
		slot1 = slot0_1.eventAct
		slot2 = slot1
		slot1 = slot1.GetEventById(slot2, slot0)

		return slot1 and slot0_1.eventAct:CheckTrigger(slot1.id) and slot1:GetMode() == SingleEvent.MODE_TYPE.BATTLE
	end)

	setActive(slot0_1.storyBtn:Find("new"), underscore.any(slot1, function (slot0)
		local slot1, slot2
		slot1 = slot0_1.eventAct
		slot2 = slot1
		slot1 = slot1.GetEventById(slot2, slot0)

		return slot1 and slot0_1.eventAct:CheckTrigger(slot1.id) and slot1:GetMode() == SingleEvent.MODE_TYPE.STORY
	end))
	setActive(slot0_1.battleBtn:Find("new"), slot3)
end

slot0_0.UpdateMapArea = function(slot0)
	local slot1, slot2, slot7, slot9, slot10
	if not slot0.eventAct then
		return
	end

	slot1 = slot0.contextData.mode == slot0_0.MODE_STORY
	slot2 = slot0.eventAct:GetUnlockMapAreas()

	for slot6 = slot0_0.MAP_AREA_START, slot0_0.MAP_AREA_CNT do
		slot7 = table.contains(slot2, slot6)

		setActive(slot0.locationsTF:Find(tostring(slot6)), not slot1 or not slot7)

		slot9 = slot0.bgTF
		slot10 = slot9

		setActive(slot9.Find(slot10, tostring(slot6)), slot7 and slot1)
	end
end

slot0_0.PlayMapAnim = function(slot0, slot1, slot2_1)
	local slot3, slot6, slot4_1, slot5_1
	slot3 = slot0.eventAct:GetEventById(slot1):GetMapOptions()
	slot4_1 = slot0.bgTF:Find(slot3)
	slot5_1 = slot0.locationsTF:Find(slot3)

	if slot4_1 and slot5_1 then
		setActive(slot4_1, true)

		GetOrAddComponent(slot4_1, typeof(CanvasGroup)).alpha = 0
		slot6 = slot0:managedTween(LeanTween.value, nil, go(slot4_1), 0, 1, slot0_0.MAP_ANIM_TIME)
		slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
			GetOrAddComponent(slot4_1, typeof(CanvasGroup)).alpha = slot0
		end))

		slot6:setOnComplete(System.Action(function ()
			slot2_1()
		end))

		GetOrAddComponent(slot5_1, typeof(CanvasGroup)).alpha = 1
		slot6 = slot0:managedTween(LeanTween.value, nil, go(slot4_1), 1, 0, slot0_0.MAP_ANIM_TIME)
		slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
			GetOrAddComponent(slot5_1, typeof(CanvasGroup)).alpha = slot0
		end))

		slot6:setOnComplete(System.Action(function ()
			setActive(slot5_1, false)
		end))
	else
		slot2_1()
	end
end

slot0_0.UpdateWangduBtn = function(slot0)
	slot0.isShowWangduTip = OtherworldBackHillScene.IsShowTip()

	setActive(slot0.strongholdsTF:Find("wangdu/name/tip"), slot0.isShowWangduTip)
	setActive(slot0.leftArrow:Find("tip"), slot0.isShowWangduTip and slot0.contextData.mode == slot0_0.MODE_BATTLE)
end

slot0_0.UpdateEntrances = function(slot0)
	local slot1, slot8, slot9, slot10, slot12, slot13, slot14, slot16, slot17
	slot1 = slot0.contextData.bossActivity

	if not slot0.lastUnlockEntrances then
		slot0.lastUnlockEntrances = {}

		for slot5, slot6 in pairs(slot1:GetEnemyDatas()) do
			slot0.lastUnlockEntrances[slot6.id] = slot1:IsUnlockByEnemyId(slot6.id)
		end
	end

	for slot5, slot6 in pairs(slot1:GetEnemyDatas()) do
		local slot7_1, slot11_1
		slot7_1 = slot1:IsUnlockByEnemyId(slot6.id)
		slot8 = slot0.lastUnlockEntrances[slot6.id] or false
		slot9 = slot6:GetType()
		slot10 = slot0.strongholdsTF:Find(slot0_0.TYPE2NAME[slot9])
		slot11_1 = slot10:Find("lock")

		if slot7_1 and not slot8 then
			slot12 = slot10:GetComponent(typeof(DftAniEvent))

			if slot12 then
				slot12:SetEndEvent(function (slot0)
					if slot11_1 then
						setActive(slot11_1, not slot7_1)
					end
				end)
			end

			slot13 = slot10:GetComponent(typeof(Animation))

			if slot13 and slot13.clip then
				slot13:Play()
			end
		elseif slot11_1 then
			setActive(slot11_1, not slot7_1)
		end

		if slot9 == BossSingleEnemyData.TYPE.SP then
			slot14 = slot10

			setActive(slot10.Find(slot14, "count"), slot7_1 and slot6:InTime())

			slot12, slot13 = slot1:GetCounts(slot6.id)

			setText(slot10:Find("count/Text"), i18n("levelScene_chapter_count_tip") .. slot12 .. "/" .. slot13)

			slot14 = slot7_1 and slot12 > 0 and slot6:InTime()

			setActive(slot10:Find("name/tip"), slot14)

			slot16 = slot0.rightArrow
			slot17 = slot16

			setActive(slot16.Find(slot17, "tip"), slot14 and slot0.contextData.mode == slot0_0.MODE_BATTLE)
		end

		setActive(slot10:Find("exp"), false)

		slot0.lastUnlockEntrances[slot6.id] = slot7_1
	end
end

slot0_0.OpenTerminal = function(slot0, slot1)
	slot0:emit(OtherworldMapMediator.GO_SUBLAYER, Context.New({
		mediator = OtherworldTerminalMediator,
		viewComponent = OtherworldTerminalLayer,
		data = slot1
	}))
end

slot0_0.UpdateEvents = function(slot0_1, slot1_1)
	local slot3, slot7, slot8, slot2_1, slot4_1
	if not slot0_1.eventAct then
		return
	end

	if slot0_1.contextData.mode == slot0_0.MODE_STORY then
		slot2_1 = SingleEvent.MODE_TYPE.STORY

		if not slot2_1 then
			slot2_1 = SingleEvent.MODE_TYPE.BATTLE
		end
	end

	slot4_1 = slot0_1.eventAct
	slot0_1.eventIds = underscore.select(slot4_1:GetAllEventIds(), function (slot0)
		local slot1, slot2
		slot1 = slot0_1.eventAct
		slot2 = slot1
		slot1 = slot1.GetEventById(slot2, slot0)

		return slot1 and slot0_1.eventAct:CheckTrigger(slot1.id) and slot1:GetMode() == slot2_1
	end)
	slot3 = {}

	if slot1_1 then
		local slot5_1
		slot4_1 = slot0_1.nodeItemList.container:Find(tostring(slot1_1)).anchoredPosition * -1
		slot5_1 = slot0_1.contextData.mode == slot0_0.MODE_STORY and #slot0_1.eventIds > 0

		if #slot0_1.eventAct:GetEventById(slot1_1):GetOptions() > 0 then
			table.insert(slot3, function (slot0)
				slot0_1:OpenTerminal({
					upgrade = true,
					onExit = slot0
				})
			end)
		end

		if slot5_1 then
			local slot9_1
			slot8 = slot0_1.eventAct
			slot8 = slot8:GetEventById(slot0_1.eventIds[1])
			slot7, slot8 = unpack(slot8:GetPos())
			slot9_1 = Vector2(slot7, slot8) * -1

			table.insert(slot3, function (slot0)
				slot0_1:FocusPoint({
					x = (slot4_1.x + slot9_1.x) / 2,
					y = (slot4_1.y + slot9_1.y) / 2
				}, slot0)
			end)
		end

		table.insert(slot3, function (slot0_2)
			local slot1, slot2, slot3_2
			slot1 = slot0_1.nodeItemList.container:Find(tostring(slot1_1))
			slot2 = slot1:GetComponent(typeof(Animation))
			slot3_2 = slot1:GetComponent(typeof(DftAniEvent))

			slot3_2:SetEndEvent(function ()
				slot0_2()
				slot3_2:SetEndEvent(nil)
			end)
			slot2:Play("story_node_out")
		end)
		table.insert(slot3, function (slot0_2)
			if slot5_1 then
				slot0_1.playInAnimId = slot0_1.eventIds[1]
			end

			slot0_1.nodeItemList:align(#slot0_1.eventIds)
			slot0_1.floatItemList:align(#slot0_1.eventIds)
			slot0_1:UpdateToggleTip()
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 0.02, nil)
		end)

		if slot0_1.eventAct:IsShowMapAnim(slot1_1) then
			table.insert(slot3, function (slot0)
				slot0_1:PlayMapAnim(slot1_1, slot0)
			end)
		end

		if slot5_1 then
			table.insert(slot3, function (slot0_2)
				local slot1, slot2, slot3_2
				slot1 = slot0_1.nodeItemList.container:Find(tostring(slot0_1.eventIds[1]))
				slot2 = slot1:GetComponent(typeof(Animation))
				slot3_2 = slot1:GetComponent(typeof(DftAniEvent))

				slot3_2:SetEndEvent(function ()
					slot0_2()
					slot3_2:SetEndEvent(nil)

					slot0_1.playInAnimId = nil
				end)

				GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 0

				slot2:Play("story_node_in")
			end)
		end
	else
		table.insert(slot3, function (slot0)
			slot0_1.nodeItemList:align(#slot0_1.eventIds)

			if not slot0_1.first then
				eachChild(slot0_1.nodeItemList.container, function (slot0_3)
					if isActive(slot0_3) then
						onNextTick(function ()
							slot0_3:GetComponent(typeof(Animation)):Play("story_node_in")
						end)
					end
				end)

				slot0_1.first = true
			end

			slot0_1.floatItemList:align(#slot0_1.eventIds)
			slot0_1:UpdateToggleTip()
			slot0()
		end)
	end

	setActive(slot0_1.clickMask, true)
	seriesAsync(slot3, function ()
		slot0_1:onDragFunction()
		setActive(slot0_1.clickMask, false)
	end)
end

slot0_0.UpdateRes = function(slot0)
	setText(slot0.ptValueTF, getProxy(PlayerProxy):getData():getResource(slot0.contextData.resId))
end

slot0_0.UpdateTerminalTip = function(slot0)
	setActive(slot0.leftUI:Find("terminal_btn/tip"), TerminalAdventurePage.IsTip())
end

slot0_0.ShowBattleMode = function(slot0)
	local slot1, slot2, slot4, slot5
	slot0.contextData.mode = slot0_0.MODE_BATTLE

	setActive(slot0.battleBtn, false)
	setActive(slot0.storyBtn, true)
	setActive(slot0.strongholdsTF, true)

	for slot4, slot5 in ipairs(slot0.battleHideLocations) do
		setActive(slot5, false)
	end

	slot0:UpdateEvents()
	slot0:UpdateMapArea()

	slot1 = slot0.contextData.bossActivity
	slot2 = slot1:GetEnemyDataByType(BossSingleEnemyData.TYPE.SP)

	if not slot1:IsUnlockByEnemyId(slot2.id) or not slot2:InTime() then
		slot0.isShowSpTip = false
	else
		slot4, slot5 = slot1:GetCounts(slot2.id)
		slot0.isShowSpTip = slot4 > 0
	end

	setActive(slot0.rightArrow:Find("tip"), slot0.isShowSpTip)
	setActive(slot0.leftArrow:Find("tip"), slot0.isShowWangduTip)
	PlayerPrefs.SetInt(slot2_0 .. slot0.playerId, slot0.contextData.mode)
	PlayerPrefs.Save()
end

slot0_0.ShowStoryMode = function(slot0)
	slot0.contextData.mode = slot0_0.MODE_STORY

	setActive(slot0.battleBtn, true)
	setActive(slot0.storyBtn, false)
	setActive(slot0.strongholdsTF, false)

	for slot4, slot5 in ipairs(slot0.battleHideLocations) do
		setActive(slot5, true)
	end

	slot0:UpdateEvents()
	slot0:UpdateMapArea()
	setActive(slot0.rightArrow:Find("tip"), false)
	setActive(slot0.leftArrow:Find("tip"), false)
	PlayerPrefs.SetInt(slot2_0 .. slot0.playerId, slot0.contextData.mode)
	PlayerPrefs.Save()
end

slot0_0.PlaySwithAnim = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0_2)
			local slot1
			if not slot0_1.swithAnimTF then
				slot1 = PoolMgr.GetInstance()

				slot1:GetUI("OtherworldCoverUI", true, function (slot0)
					slot0_1.swithAnimTF = slot0.transform

					setParent(slot0_1.swithAnimTF, slot0_1._tf, false)
					setActive(slot0_1.swithAnimTF, false)
					slot0_2()
				end)
			else
				slot0_2()
			end
		end,
		function (slot0)
			local slot1
			setActive(slot0_1.swithAnimTF, true)

			slot1 = slot0_1.swithAnimTF:Find("yuncaizhuanchang"):GetComponent(typeof(SpineAnimUI))

			slot1:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					setActive(slot0_1.swithAnimTF, false)
				elseif slot0 == "action" and slot1_1 then
					slot1_1()
				end
			end)
			slot1:SetAction("action", 0)
		end
	}, function ()
	end)
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdateWangduBtn()
	slot0:UpdateRes()
	slot0:UpdateEntrances()
	slot0:UpdateEvents()
	slot0:UpdateMapArea()
	slot0:UpdateTerminalTip()
	slot0:UpdateToggleTip()
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
	slot0:cleanManagedTween()
	PlayerPrefs.SetFloat(slot1_0 .. slot0.playerId, slot0.scrollValueX or 0)
	PlayerPrefs.Save()
end

slot0_0.IsShowTip = function()
	return TerminalAdventurePage.IsTip() or (function ()
		local slot0, slot1
		slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.OTHER_WORLD_TERMINAL_BATTLE_ID)

		if not slot0 or slot0:isEnd() then
			return false
		end

		slot1 = slot0:GetEnemyDataByType(BossSingleEnemyData.TYPE.SP)

		if not slot0:IsUnlockByEnemyId(slot1.id) or not slot1:InTime() then
			return false
		end

		slot3, slot4 = slot0:GetCounts(slot1.id)

		return slot3 > 0
	end)()
end

slot0_0.personalRandomData = nil

return slot0_0
