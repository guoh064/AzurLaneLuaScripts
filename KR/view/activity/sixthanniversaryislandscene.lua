local slot0_0
slot0_0 = class("SixthAnniversaryIslandScene", import("..base.BaseUI"))
slot0_0.optionsPath = {
	"top/btn_home"
}
slot0_0.SHOP = "SixthAnniversaryIslandScene.SHOP"

slot0_0.getUIName = function(slot0)
	return "SixthAnniversaryIslandUI"
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.setNodeIds = function(slot0, slot1)
	slot0.ids = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	setText(slot0.rtResPanel:Find("tpl/Text"), slot0.player:getResById(350) or 0)
end

slot0_0.setResDrop = function(slot0, slot1, slot2)
	slot0.resDrop = slot1
	slot0.resDailyNumber = slot2

	setText(slot0.rtResPanel:Find("tpl_2/Text"), slot1.count or 0)
end

slot0_0.init = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot1_1
	slot1_1 = slot0_1._tf
	slot0_1.rtTop = slot1_1:Find("top")
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:OverlayPanel(slot0_1.rtTop)

	slot0_1.effectObjs = {}
	slot0_1.proxy = getProxy(SixthAnniversaryIslandProxy)
	slot1_1 = pg.TimeMgr.GetInstance()
	slot2 = slot0_1._tf
	slot2 = slot2:Find("map/content")
	slot0_1.nodeItemList = UIItemList.New(slot2, slot2:Find("node"))
	slot3 = slot0_1.nodeItemList

	slot3:make(function (slot0, slot1, slot2_2)
		local slot4, slot5, slot6
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot7_2
			slot3_2 = slot0_1.ids[slot1]
			slot4 = slot0_1.proxy:GetNode(slot3_2)
			slot2_2.name = slot4.id
			slot5, slot6 = unpack(slot4:getConfig("address"))

			setAnchoredPosition(slot2_2, {
				x = slot5,
				y = slot6
			})

			slot7_2 = slot4:getConfig("type")

			eachChild(slot2_2:Find("main/type"), function (slot0)
				setActive(slot0, slot0.name == tostring(slot7_2))
			end)
			setLocalScale(slot2_2, Vector3(0, 0, 1))
			setActive(slot2_2:Find("name"), slot4:getConfig("icon_name") ~= "")
			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1.selectId = slot3_2
					slot0_1.contextData.lastNodeId = slot3_2
				end
			end)
			setActive(slot2_2:Find("click"), true)
			onButton(slot0_1, slot2_2:Find("click"), function ()
				local slot0
				slot0 = slot0_1.proxy:GetNode(slot3_2)

				triggerToggle(slot2_2, slot0:CanToggleOn())

				if slot0:CanTrigger() then
					slot0_1.isAutoPlayStory = false

					slot0_1:triggerNode(slot3_2)
				elseif slot0:IsRefresh() and slot0:IsCompleted() then
					local slot1_3, slot2_3, slot3_3
					slot1_3 = slot1_1:GetNextTime(0, 0, 0) - slot1_1:GetServerTime()
					slot2_3 = 3
					slot3_3 = nil
					slot3_3 = Timer.New(function ()
						if slot0_1.exited then
							slot3_3:Stop()

							slot3_3 = nil
						end

						if slot2_3 == 0 then
							setActive(slot2_2:Find("main/time"), false)
						else
							setText(slot2_2:Find("main/time/Text"), i18n("islandnode_tips1") .. slot1_1:DescCDTime(slot1_3))

							slot1_3 = slot1_3 - 1
							slot2_3 = slot2_3 - 1
						end
					end, 1, 3)

					slot3_3.func()
					slot3_3:Start()
					setActive(slot2_2:Find("main/time"), true)
				end
			end, SFX_CONFIRM)
			slot0_1:refreshNode(slot3_2)
		end
	end)

	slot3 = slot0_1.rtTop
	slot3 = slot3:Find("panel/content/mask/scroll_rect")
	slot0_1.panelItemList = UIItemList.New(slot3, slot3:Find("tpl"))
	slot4 = slot0_1.panelItemList

	slot4:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.proxy
			slot3_2 = slot3_2:GetNode(slot0_1.dailyIds[slot1])
			slot2.name = slot3_2.id

			GetImageSpriteFromAtlasAsync("ui/sixthanniversaryislandui_atlas", slot3_2:getConfig("icon"), slot2:Find("Image"))
			setActive(slot2:Find("mask"), not slot3_2:RedDotHint())
			onButton(slot0_1, slot2, function ()
				slot0_1:focus(slot3_2.id, LeanTweenType.easeInOutSine)
			end, SFX_PANEL)
		end
	end)

	slot5 = slot0_1.rtTop

	triggerToggle(slot5:Find("panel/toggle"), false)

	slot4 = slot0_1._tf
	slot4 = slot4:Find("top/focus")
	slot0_1.floatItemList = UIItemList.New(slot4, slot4:Find("main_mark"))
	slot5 = slot0_1.floatItemList

	slot5:make(function (slot0, slot1_2, slot2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			slot2.name = slot0_1.mainIds[slot1_2]

			onButton(slot0_1, slot2, function ()
				slot0_1:focus(slot0_1.mainIds[slot1_2], LeanTweenType.easeInOutSine)
			end, SFX_PANEL)
		end
	end)

	slot5 = slot0_1.rtTop
	slot0_1.rtResPanel = slot5:Find("res")
	slot5 = slot0_1._tf
	slot0_1.rtMap = slot5:Find("map")
	slot5 = slot0_1.rtMap
	slot5 = slot5:GetComponent(typeof(ScrollRect)).onValueChanged

	slot5:AddListener(function ()
		slot0_1:onDragFunction()
	end)

	slot5, slot6, slot7 = getSizeRate()
	slot0_1.delta = Vector2(slot6 - 100, slot7 - 100) / 2
	slot0_1.extendLimit = Vector2(slot0_1.rtMap.rect.width - slot0_1._tf.rect.width, slot0_1.rtMap.rect.height - slot0_1._tf.rect.height) / 2
	slot0_1.displayDic = {}
	slot10 = slot0_1.rtTop

	onButton(slot0_1, slot10:Find("btn_back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot9 = slot0_1.rtTop

	setActive(slot9:Find("btn_now"), false)

	slot10 = slot0_1.rtTop

	onButton(slot0_1, slot10:Find("btns/btn_shop"), function ()
		slot0_1:emit(SixthAnniversaryIslandMediator.GO_SHOP)
	end, SFX_PANEL)

	slot10 = slot0_1.rtTop

	onButton(slot0_1, slot10:Find("btns/btn_note"), function ()
		slot0_1:emit(SixthAnniversaryIslandMediator.OPEN_NOTE)
	end, SFX_PANEL)

	slot10 = slot0_1.rtTop

	onButton(slot0_1, slot10:Find("btns/btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("island_help")
		})
	end, SFX_PANEL)

	slot10 = slot0_1.rtResPanel

	onButton(slot0_1, slot10:Find("tpl"), function ()
		slot0_1:emit(SixthAnniversaryIslandMediator.OPEN_RES, {
			id = 350,
			type = 1
		}, "")
	end, SFX_PANEL)

	slot10 = slot0_1.rtResPanel

	onButton(slot0_1, slot10:Find("tpl_2"), function ()
		slot0_1:emit(SixthAnniversaryIslandMediator.OPEN_RES, Clone(slot0_1.resDrop), i18n("island_game_limit_help", slot0_1.resDailyNumber))
	end, SFX_PANEL)
end

slot0_0.onDragFunction = function(slot0)
	local slot7, slot8, slot9, slot10, slot11, slot13, slot15, slot16, slot17
	if not slot0_0.screenPoints then
		slot0_0.screenPoints = {
			Vector2(-slot0.delta.x, slot0.delta.y),
			Vector2(slot0.delta.x, slot0.delta.y),
			Vector2(slot0.delta.x, -slot0.delta.y),
			Vector2(-slot0.delta.x, -slot0.delta.y)
		}
	end

	for slot4, slot5 in ipairs(slot0.mainIds) do
		slot7 = slot0._tf:InverseTransformPoint(slot0.nodeItemList.container:Find(slot5).position)
		slot8 = nil

		for slot12, slot13 in ipairs(slot0_0.screenPoints) do
			slot15, slot16, slot17 = LineLine(Vector2.zero, Vector2(slot7.x, slot7.y), slot13, slot0_0.screenPoints[slot12 % 4 + 1])

			if slot15 then
				slot8 = slot7 * slot16

				break
			end
		end

		slot9 = slot0.floatItemList.container:Find(slot5)
		slot10 = slot9:GetComponent(typeof(CanvasGroup))
		slot10.interactable = tobool(slot8)
		slot10.blocksRaycasts = tobool(slot8)
		slot10.alpha = tobool(slot8) and 1 or 0

		if slot8 then
			setAnchoredPosition(slot9, slot8 * (1 - 50 / slot8:Magnitude()))

			slot11 = math.rad2Deg * math.atan2(slot8.y, slot8.x) - 45
			slot13 = slot9:Find("arrow")

			setLocalEulerAngles(slot13, {
				z = slot11
			})

			slot13 = slot9:Find("arrow_shadow")

			setLocalEulerAngles(slot13, {
				z = slot11
			})
		end
	end
end

slot0_0.focus = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot6, slot5_1
	slot4 = slot0_1.nodeItemList.container:Find(slot1)

	if not slot3 then
		triggerToggle(slot4, slot0_1.proxy:GetNode(slot1):CanToggleOn())
	end

	slot5_1 = slot4.anchoredPosition * -1
	slot5_1.x = math.clamp(slot5_1.x, -slot0_1.extendLimit.x, slot0_1.extendLimit.x)
	slot5_1.y = math.clamp(slot5_1.y, -slot0_1.extendLimit.y, slot0_1.extendLimit.y)

	if slot0_1.twFocusId then
		LeanTween.cancel(slot0_1.twFocusId)

		slot0_1.twFocusId = nil
	end

	if slot2_1 then
		slot6 = {}

		table.insert(slot6, function (slot0)
			local slot1, slot2
			SetCompomentEnabled(slot0_1.rtMap, typeof(ScrollRect), false)

			slot1 = (slot0_1.rtMap.anchoredPosition - slot5_1).magnitude
			slot2 = slot1 > 0 and slot1 / (40 * math.sqrt(slot1))
			slot0_1.twFocusId = LeanTween.move(slot0_1.rtMap, Vector3(slot5_1.x, slot5_1.y), slot2 or 0):setEase(slot2_1):setOnUpdate(System.Action_float(function (slot0)
				slot0_1:onDragFunction()
			end)):setOnComplete(System.Action(slot0)).uniqueId
		end)
		seriesAsync(slot6, function ()
			SetCompomentEnabled(slot0_1.rtMap, typeof(ScrollRect), true)
		end)
	else
		slot0_1.rtMap.anchoredPosition = slot5_1

		slot0_1:onDragFunction()
	end
end

slot0_0.triggerNode = function(slot0, slot1)
	local slot2
	slot2 = getProxy(SixthAnniversaryIslandProxy):GetNode(slot1)

	if slot2:IsNew() then
		slot0:emit(SixthAnniversaryIslandMediator.MARK_NODE_AFTER_NEW, slot1)
	end

	if slot2:IsCompleted() then
		if slot2:getConfig("type") == 5 then
			slot0:emit(SixthAnniversaryIslandMediator.INTO_ENTRANCE, slot2:getConfig("params")[1])
		end
	else
		slot0:triggerEvent(slot2)
	end
end

slot0_0.triggerEvent = function(slot0_1, slot1_1)
	local slot4, slot2_1
	assert(slot1_1.eventId and slot1_1.eventId ~= 0)

	slot2_1 = IslandEvent.New({
		id = slot1_1.eventId
	})
	slot4 = slot2_1:getConfig("type")

	switch(slot4, {
		[3] = function ()
			local slot0, slot1_2
			slot0 = {}
			slot1_2 = slot2_1:getConfig("story")

			if slot1_2 and slot1_2 ~= "" then
				table.insert(slot0, function (slot0)
					if slot0_1.isAutoPlayStory then
						pg.NewStoryMgr.GetInstance():ForceAutoPlay(slot1_2, slot0)
					else
						pg.NewStoryMgr.GetInstance():ForceManualPlay(slot1_2, slot0)
					end
				end)
				table.insert(slot0, function (slot0, slot1, slot2, slot3)
					slot0_1.isAutoPlayStory = slot3

					slot0(slot2)
				end)
			end

			seriesAsync(slot0, function (slot0)
				slot0_1:emit(SixthAnniversaryIslandMediator.OPEN_QTE_GAME, slot2_1:getConfig("params")[1], function (slot0)
					slot0_1:emit(SixthAnniversaryIslandMediator.TRIGGER_NODE_EVENT, slot1_1.id, slot0 or 0)
				end)
			end)
		end
	}, function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = slot2_1:getConfig("story")

		if slot1_2 and slot1_2 ~= "" then
			table.insert(slot0, function (slot0)
				if slot0_1.isAutoPlayStory then
					pg.NewStoryMgr.GetInstance():ForceAutoPlay(slot1_2, slot0, true)
				else
					pg.NewStoryMgr.GetInstance():ForceManualPlay(slot1_2, slot0, true)
				end
			end)
			table.insert(slot0, function (slot0, slot1, slot2, slot3)
				slot0_1.isAutoPlayStory = slot3

				slot0(slot2)
			end)
		end

		seriesAsync(slot0, function (slot0)
			slot0_1:emit(SixthAnniversaryIslandMediator.TRIGGER_NODE_EVENT, slot1_1.id, slot0 or 0)
		end)
	end)
end

slot0_0.afterTriggerEvent = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.proxy:GetNode(slot1)

	if slot2:IsCompleted() then
		underscore.each(slot0_1.ids, function (slot0)
			slot0_1:refreshNode(slot0)
		end)
		slot0_1:refreshDailyPanel()
	else
		slot0_1:refreshNode(slot1)
	end

	if slot2:CanTrigger() then
		triggerToggle(slot0_1.nodeItemList.container:Find(slot1), slot2:CanToggleOn())
		slot0_1:triggerNode(slot1)
	end
end

slot0_0.refreshNode = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot2_1
	slot2_1 = slot0_1.nodeItemList.container:Find(slot1)
	slot3 = getProxy(SixthAnniversaryIslandProxy):GetNode(slot1)
	slot4 = slot3:IsVisual()

	setActive(slot2_1:Find("click"), slot4)

	slot5 = slot4 and slot3:GetScale()
	slot5 = slot5 or 0
	slot5 = Vector3(slot5, slot5, 1)

	if slot2_1.localScale ~= slot5 then
		LeanTween.cancel(slot2_1)
		LeanTween.scale(slot2_1, slot5, 0.3):setEase(LeanTweenType.easeInOutSine)
	end

	if slot4 and not slot0_1.displayDic[slot1] then
		local slot7_1
		slot0_1.displayDic[slot1] = true
		slot6 = slot3:getConfig("icon")

		if slot6 == "" then
			SetCompomentEnabled(slot2_1:Find("main"), typeof(Image), false)
			SetCompomentEnabled(slot2_1:Find("selected_back/light"), typeof(Image), false)
		else
			GetSpriteFromAtlasAsync("ui/sixthanniversaryislandui_atlas", slot6, function (slot0)
				setImageSprite(slot2_1:Find("main"), slot0)
				setImageSprite(slot2_1:Find("main/mask"), slot0)
			end)
			GetImageSpriteFromAtlasAsync("ui/sixthanniversaryislandui_atlas", slot6 .. "_light", slot2_1:Find("selected_back/light"))
		end

		if slot3:getConfig("icon_name") ~= "" then
			GetImageSpriteFromAtlasAsync("ui/sixthanniversaryislandui_atlas", slot3:getConfig("icon_name"), slot2_1:Find("name/Image"), true)
		end

		slot7_1 = slot3:GetEffectName()

		if slot7_1 ~= "" then
			slot8 = pg.PoolMgr.GetInstance()

			slot8:GetUI(slot7_1, true, function (slot0)
				table.insert(slot0_1.effectObjs, {
					name = slot7_1,
					go = slot0
				})
				setParent(slot0, slot2_1:Find("click"), false)
			end)
		end
	end

	setActive(slot2_1:Find("main/type"), slot3:RedDotHint())

	slot6 = slot3:IsRefresh()
	slot6 = slot6 and slot3:IsCompleted()

	setActive(slot2_1:Find("name"), not slot6 and not slot3:IsTreasure())
	setActive(slot2_1:Find("main/mask"), slot6)
	setActive(slot2_1:Find("main/time"), false)
	setActive(slot2_1:Find("main/new"), slot3:IsNew())

	slot7 = GetOrAddComponent(slot2_1:Find("main"), typeof("LOutLine"))

	ReflectionHelp.RefSetField(typeof("LOutLine"), "OutlineWidth", slot7, slot6 and 0 or 3)
	ReflectionHelp.RefCallMethod(typeof("LOutLine"), "_Refresh", slot7)
	triggerToggle(slot2_1, slot0_1.selectId == slot1 and slot3:CanToggleOn())
end

slot0_0.refreshDailyPanel = function(slot0_1)
	slot0_1.dailyIds = underscore.select(slot0_1.ids, function (slot0)
		local slot1
		slot1 = slot0_1.proxy:GetNode(slot0)

		return (slot1:IsRefresh() or slot1:IsFlowerField()) and slot1:IsVisual()
	end)

	slot0_1.panelItemList:align(#slot0_1.dailyIds)

	slot0_1.mainIds = underscore.select(slot0_1.ids, function (slot0)
		local slot1
		slot1 = slot0_1.proxy:GetNode(slot0)

		return slot1:IsMain() and slot1:IsVisual()
	end)

	slot0_1.floatItemList:align(#slot0_1.mainIds)
	slot0_1:onDragFunction()
end

slot0_0.focusList = function(slot0, slot1, slot2, slot3)
	for slot7, slot8 in ipairs(slot1) do
		if slot0.proxy:GetNode(slot8):IsVisual() then
			slot0:focus(slot8, slot2, slot3)

			return true
		end
	end

	return false
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot4, slot2_1
	slot0_1.nodeItemList:align(#slot0_1.ids)
	slot0_1:refreshDailyPanel()
	slot0_1:updateTaskTip()

	slot1 = {}

	if slot0_1.contextData.nodeIds and #slot0_1.contextData.nodeIds > 0 then
		table.insert(slot1, function (slot0)
			if not slot0_1:focusList(slot0_1.contextData.nodeIds) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("islandnode_tips8"))
				slot0()
			end

			slot0_1.contextData.nodeIds = nil
		end)
	elseif slot0_1.contextData.checkMain then
		table.insert(slot1, function (slot0)
			local slot2, slot1_2, slot3_2
			slot1_2 = getProxy(SixthAnniversaryIslandProxy)
			slot2 = underscore.filter(underscore.map(slot0_1.ids, function (slot0)
				return slot1_2:GetNode(slot0)
			end), function (slot0)
				return slot0:IsMain() and not slot0:IsCompleted()
			end)
			slot3_2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2):GetTotalBuildingLevel()

			if #slot2 > 0 and underscore.all(slot2, function (slot0)
				return not slot0:IsUnlock() and slot3_2 < slot0:getConfig("open_need")[1]
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("islandnode_tips9"))
			end

			slot0()
		end)
	end

	slot0_1.contextData.checkMain = nil
	slot2_1 = {
		1001,
		1002,
		1003,
		1004,
		1005
	}

	if slot0_1.contextData.lastNodeId then
		table.insert(slot2_1, 1, slot0_1.contextData.lastNodeId)
	end

	table.insert(slot1, function (slot0)
		if not slot0_1:focusList(slot2_1) then
			slot0()
		end
	end)
	seriesAsync(slot1, function ()
		slot0_1:focusList({
			1050,
			1051,
			1052,
			1053
		}, nil, true)
	end)

	slot4 = pg.NewStoryMgr.GetInstance()

	slot4:Play("HAIDAORICHANG2", function ()
		if slot0_1.contextData.wraps then
			switch(slot0_1.contextData.wraps, {
				[slot0_0.SHOP] = function ()
					slot0_1:emit(SixthAnniversaryIslandMediator.GO_SHOP)
				end
			})

			slot0_1.contextData.wraps = nil
		end
	end)
end

slot0_0.updateTaskTip = function(slot0)
	setActive(slot0.rtTop:Find("btns/btn_note/tip"), getProxy(ActivityTaskProxy):getActTaskTip(ActivityConst.ISLAND_TASK_ID))
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtTop, slot0._tf)
	slot0.rtMap:GetComponent(typeof(ScrollRect)).onValueChanged:RemoveAllListeners()

	slot1 = pg.PoolMgr.GetInstance()

	for slot5, slot6 in ipairs(slot0.effectObjs) do
		slot1:ReturnUI(slot6.name, slot6.go)
	end
end

return slot0_0
