local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0
pg = pg or {}
pg.GuideMgr2 = singletonClass("GuideMgr2")
slot0_0 = pg.GuideMgr2
slot1_0 = createLog("GuideMgr2", LOG_GUIDE2)
slot0_0.ENABLE_GUIDE = true
slot0_0.MANAGER_STATE = {
	LOADING = 0,
	STOP = 3,
	IDLE = 1,
	BUSY = 2
}
slot2_0 = 0.1
slot3_0 = 0.5
slot4_0 = 1
slot5_0 = 2
slot6_0 = 3
slot7_0 = 4
slot8_0 = 5
slot9_0 = 1
slot10_0 = 2
slot11_0 = 3
slot12_0 = 6
slot13_0 = {
	MODE2 = 2,
	MODE1 = 1
}
slot14_0 = 3
slot15_0 = 0.5
slot16_0 = require("GameCfg.guide.style")
slot17_0 = require("GameCfg.guide.commonEvent")

slot0_0.Init = function(slot0_1, slot1_1)
	print("initializing guide2 manager...")
	PoolMgr.GetInstance():GetUI("GuideUI", true, function (slot0)
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)

		slot0_1.UIOverlay = tf(GameObject.Find("Overlay/UIOverlay"))

		slot0_1._go.transform:SetParent(slot0_1.UIOverlay, false)

		slot0_1.guiderTF = findTF(slot0_1._go, "Guider")
		slot0_1.styleTF1 = findTF(slot0_1.guiderTF, "mode1")
		slot0_1.styleTF2 = findTF(slot0_1.guiderTF, "mode2")

		SetActive(slot0_1.guiderTF, false)

		slot0_1._bg = findTF(slot0_1._go, "BG")
		slot0_1.bgAlpha = slot0_1._bg:GetComponent(typeof(CanvasGroup))
		slot0_1.fingerTF = findTF(slot0_1._go, "finger")

		SetActive(slot0_1.fingerTF, false)

		slot0_1.fingerSprites = {}

		eachChild(findTF(slot0_1._go, "resources"), function (slot0)
			table.insert(slot0_1.fingerSprites, slot0:GetComponent(typeof(Image)).sprite)
		end)

		slot0_1.horizontalSlip = slot0_1._go:GetComponent(typeof(HorizontalSlip))
		slot0_1.managerState = slot0_0.MANAGER_STATE.IDLE

		pg.GuideMgr.GetInstance():Init(slot1_1)
	end)

	slot0_1.managerState = slot0_0.MANAGER_STATE.LOADING
end

slot0_0.updateCurrentGuideStep = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot1_0("current guide index--->" .. slot1)

	if not slot0_0.ENABLE_GUIDE or GUIDE_FINALE <= slot1 then
		slot0:AbortGuide("disable guide")

		return
	end

	slot2 = nil
	slot2 = slot1 == 0 and 1 or require("GameCfg.guide.G" .. slot1).nextId

	slot1_0("load Guider id =======" .. slot2)

	if GUIDE_FINALE <= slot2 then
		slot0:AbortGuide("nextId greater than final", true)

		return
	end

	slot3 = require("GameCfg.guide.G" .. slot2)

	if slot3.condition then
		slot4 = slot0:passGuider(slot3.condition)
		slot5 = true

		if slot3.condition_1 then
			slot5 = slot0:passGuider(slot3.condition_1)
		end

		if not slot4 or not slot5 then
			slot1_0("<color=red>条件不符合。。。。load next id>></color>" .. slot3.nextId)
			slot0:updateCurrentGuideStep(slot3.id)

			return
		end
	end

	slot0.currentGuide = slot3
	slot0.curEvents = Clone(slot0.currentGuide.events)
end

slot0_0.passGuider = function(slot0, slot1)
	local slot2
	slot2 = getProxy(slot1[1])

	if slot2 and not slot0:Match(slot1[3], slot2[slot1[2]](slot2, slot1[5]), slot1[4]) then
		return false
	end

	return true
end

slot18_0 = 807

slot0_0.updateSystemGuideStep = function(slot0, slot1)
	slot1_0("load System Guider id =======" .. slot1)

	slot0.currentGuide = require("GameCfg.guide.G" .. slot1)

	if slot0.currentGuide.condition and not slot0:passGuider(slot0.currentGuide.condition) then
		if slot18_0 < slot0.currentGuide.nextId then
			slot0:AbortGuide("system guide finished", true, slot0.currentGuide.id)
		else
			slot0:updateSystemGuideStep(slot0.currentGuide.nextId)
		end

		return
	end

	slot0.curEvents = Clone(slot0.currentGuide.events)
end

slot0_0.dispatch = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot1.func

	if not slot0.curEvents then
		slot1_0("disable guider")

		if slot2 then
			slot2()
		end

		return
	end

	if not slot0.currentGuide.permit and (not slot0_0.ENABLE_GUIDE or GUIDE_FINALE <= slot0.currentGuide.id) then
		slot1_0("disable guider...")
		slot1_0(slot0.curEvents)
		slot1_0(slot0.currentGuide)

		if slot2 then
			slot2()
		end

		return
	end

	slot1_0("Event name ===" .. slot1.event)

	slot3 = slot0.curEvents[slot1.event]

	if not slot3 then
		slot1_0("should exist event...." .. slot1.event)

		if slot2 then
			slot2()
		end

		return
	end

	if slot3.commonEvent then
		slot4 = slot17_0[slot3.commonEvent]
		slot3.action = slot4.action
		slot3.viewComponent = slot4.viewComponent
	end

	if slot0.managerState ~= slot0_0.MANAGER_STATE.IDLE then
		slot1_0("manager busy...")

		if slot2 then
			slot2()
		end

		return
	end

	slot5 = slot3.viewComponent

	if defaultValue(slot1.checkView, true) and slot1.viewComponent ~= slot5 then
		slot1_0("not in the current scene...")
		slot1_0("data view == " .. slot1.viewComponent)
		slot1_0("event view == " .. slot5)

		if slot2 then
			slot2()
		end

		return
	end

	if slot3.condition and slot0:condition(slot1, slot3) == false then
		if slot3.branch and slot0:condition(slot1, slot3.branch) then
			if slot3.branch.rockBack then
				pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
					index = slot3.branch.rockBack
				})
			end

			if slot3.branch.newEvent then
				slot6 = slot3.branch.newEvent

				slot0:dispatch({
					viewComponent = slot6.viewComponent,
					event = slot6.name,
					data = slot6.data
				})
			end
		end

		if slot3.failEvent then
			slot0:dispatchNewEvent(slot3.failEvent)
		end

		if slot2 then
			slot2()
		end

		return
	end

	if slot3.verify and not slot0:verify(slot3.verify) then
		if slot2 then
			slot2()
		end

		return
	end

	slot0:startGuide(slot3, slot1, slot2)
end

slot0_0.startGuide = function(slot0_1, slot1_1, slot2_1, slot3_1)
	pg.DelegateInfo.New(slot0_1)

	slot0_1.waitProcess = coroutine.wrap(function ()
		slot1_0("start guider .......")

		slot0_1.managerState = slot0_0.MANAGER_STATE.BUSY

		pg.m02:sendNotification(GAME.START_GUIDE)
		slot0_1._go.transform:SetAsLastSibling()
		slot0_1._go:SetActive(true)
		SetActive(slot0_1.fingerTF, false)

		slot0_1.bgAlpha.alpha = 0.2

		if slot2_1.isView then
			slot0_1.checkViewHandle = slot2_1.viewComponent

			coroutine.yield()
		end

		slot0_1.waitProcess = nil

		slot0_1:doCurrEvent(slot1_1, slot3_1)

		slot0_1.PreEvent = slot2_1.event
	end)

	slot0_1.waitProcess()
end

slot0_0.dispatchLoaded = function(slot0, slot1)
	if slot0.checkViewHandle and slot1.viewComponent == slot0.checkViewHandle and slot0.waitProcess then
		Canvas.ForceUpdateCanvases()
		slot0.waitProcess()

		slot0.checkViewHandle = nil
	end
end

slot0_0.condition = function(slot0, slot1, slot2)
	local slot8
	for slot6, slot7 in ipairs(slot2.condition) do
		slot8 = nil

		if slot7[4] == slot9_0 then
			slot8 = slot1.arg
		elseif slot7[4] == slot10_0 then
			slot8 = slot1.data
		elseif slot7[4] == slot11_0 then
			slot8 = slot0
		elseif slot7[4] == slot12_0 then
			slot8 = ys.Battle.BattleDataProxy.GetInstance():GetStatistics()
		end

		if slot0:Match(slot7[2], slot8[slot7[1]], slot7[3]) == false then
			slot1_0("condition mismatch.......")
			slot1_0(slot8[slot7[1]])
			slot1_0(slot7[3])

			return false
		end
	end

	return true
end

slot0_0.verify = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	slot2 = slot0.currentGuide.verify.condition
	slot3 = getProxy(slot2[1])

	if not slot0:Match(slot2[3], slot3[slot2[2]](slot3), slot2[4]) then
		slot1_0("verify failed.......")

		if slot1.action then
			slot0:dispatchNewEvent(slot1)
		else
			slot0:dispatchNewEvent(slot0.currentGuide.verify)
		end

		if slot1.closePath then
			slot5 = GameObject.Find(slot1.closePath)

			if not IsNil(slot5) then
				triggerButton(slot5)
			end
		end

		return false
	end

	if slot1.continue then
		slot5 = slot1.continue.condition
		slot6 = getProxy(slot5[1])

		if not slot0:Match(slot5[3], slot6[slot5[2]](slot6), slot5[4]) then
			slot0:dispatchNewEvent(slot1.continue)

			return false
		end
	end

	slot1_0("verify successed.......")

	return true
end

slot0_0.doCurrEvent = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = table.getCount(slot1_1.action or {})

	if slot3 == 0 or slot3 == 1 and slot1_1.action.newEvent then
		slot0_1:finishCurrEvent(slot1_1, slot2_1)
		slot0_1:dispatchNewEvent(slot1_1)

		return
	end

	if slot1_1.uiWait then
		slot0_1.interactive = false
		slot0_1.waitTimer = Timer.New(function ()
			slot0_1.interactive = true

			slot0_1.waitTimer:Stop()

			slot0_1.waitTimer = nil
		end, slot1_1.uiWait, 1)

		slot0_1.waitTimer:Start()
	else
		slot0_1.interactive = true
	end

	onButton(slot0_1, slot0_1._go, function ()
		if not slot0_1.interactive then
			slot1_0("ui mask............")

			return
		end

		slot0_1:finishCurrEvent(slot1_1, slot2_1)
		slot0_1:dispatchNewEvent(slot1_1)

		if slot1_1.action.say and slot1_1.action.say.goScene then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE[slot1_1.action.say.goScene])
		end
	end, SFX_PANEL)
	setButtonEnabled(slot0_1._go, not slot1_1.action.ui)

	if slot1_1.action.say then
		slot0_1:updateContent(slot1_1.action.say, slot1_1.text)
	end

	SetActive(slot0_1.guiderTF, slot1_1.action.say and slot1_1.action.say.text)

	if slot1_1.action.ui then
		slot0_1:updateUI(slot1_1, slot2_1)
	end
end

slot0_0.finishCurrEvent = function(slot0, slot1, slot2)
	local slot3, slot4, slot8
	if not slot1.openUI then
		slot0._go:SetActive(false)
	end

	if slot1.updateIndex then
		pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
			cmd = true,
			index = slot0.currentGuide.id
		})
	end

	pg.DelegateInfo.Dispose(slot0)

	slot0.bgAlpha.alpha = 0.2

	removeOnButton(slot0._go)
	SetParent(slot0.fingerTF, tf(slot0._go), false)
	SetActive(slot0.fingerTF, false)
	SetActive(slot0.guiderTF, false)

	if slot0.cloneTarget then
		SetActive(slot0.cloneTarget, false)
		Destroy(slot0.cloneTarget)

		slot0.cloneTarget = nil
	end

	if slot0.targetTimer then
		slot0.targetTimer:Stop()

		slot0.targetTimer = nil
	end

	if slot0.contentTarget then
		SetActive(slot0.contentTarget, false)
		Destroy(slot0.contentTarget)

		slot0.contentTarget = nil
	end

	if slot1.redundancys then
		for slot6, slot7 in pairs(slot1.redundancys) do
			slot8 = slot0.curEvents[slot7]

			if slot8 and not slot8.retain then
				slot1_0("redundancy event remove......" .. slot7)

				slot0.curEvents[slot7] = nil
			end
		end
	end

	if slot1.finish then
		slot1_0("finish guider id == " .. slot0.currentGuide.id)
		pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
			index = slot0.currentGuide.id
		})

		if slot1.finishEvent then
			pg.m02:sendNotification(GAME.GUIDE_FINISH)
		end
	end

	slot1_0("finish guider event")

	slot0.managerState = slot0_0.MANAGER_STATE.IDLE

	if not slot0.isWake then
		pg.m02:sendNotification(GAME.END_GUIDE)
	end

	if slot1.enabelGuild then
		slot0:AbortGuide("solt guild end ")
	end

	slot0.isWake = nil

	if slot2 then
		slot2()
	end

	if slot1.endEvent then
		slot1_0("new endEvent......")
		slot0:startGuide(slot1.endEvent[1], {})
	end

	if not slot1.retain then
		slot3 = pairs
		slot4 = slot0.curEvents or {}

		for slot6, slot7 in slot3(slot4) do
			if slot7 == slot1 then
				slot1_0("event remove......" .. slot6)

				slot0.curEvents[slot6] = nil

				break
			end
		end
	end
end

slot0_0.updateContent = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot3 = {}

	if slot1.style then
		slot3 = slot1.style
	elseif slot1.commonStyle then
		slot3 = slot16_0[slot1.commonStyle]
	end

	slot4 = slot3.dir or 1
	slot5 = slot3.mode
	slot5 = slot5 or 1
	slot6 = slot3.posX or 0
	slot7 = slot3.posY or 0
	slot8 = slot3.alpha or 0.8

	if slot3.ui then
		slot0_1.contentTarget = slot0_1:cloneGO(GameObject.Find(slot3.ui.path).gameObject, slot0_1.UIOverlay, slot3.ui)

		onButton(slot0_1, slot0_1.contentTarget, function ()
			triggerButton(slot0_1._go)
		end)
	end

	SetActive(slot0_1.styleTF1, slot5 == slot13_0.MODE1)
	SetActive(slot0_1.styleTF2, slot5 == slot13_0.MODE2)

	slot9 = nil

	if slot5 == slot13_0.MODE1 then
		slot9 = slot0_1.styleTF1
	elseif slot5 == slot13_0.MODE2 then
		slot9 = slot0_1.styleTF2
	end

	slot0_1.bgAlpha.alpha = slot8
	slot10 = slot4 == 1 and Vector3(1, 1, 1)
	slot10 = slot10 or Vector3(-1, 1, 1)
	slot9.localScale = slot10
	slot12 = slot9
	slot11 = slot9.Find(slot12, "content")
	slot11.localScale = slot10

	setText(slot11, slot2 and slot2 or slot1.text or "")
	slot0_1:checkTextAlign(slot11)
	setAnchoredPosition(slot0_1.guiderTF, Vector3(slot6, slot7, 0))
end

slot0_0.checkTextAlign = function(slot0, slot1)
	local slot3
	slot3 = slot1:GetComponent(typeof(Text))

	if slot0:getTextRowNum(slot1) > 1 then
		slot3.alignment = TextAnchor.MiddleLeft
	else
		slot3.alignment = TextAnchor.MiddleCenter
	end
end

slot0_0.getTextRowNum = function(slot0, slot1)
	local slot3
	slot2 = slot1:GetComponent(typeof(Text))
	slot3 = slot2.text
	slot2.text = ""
	slot2.text = slot3

	return math.floor(slot2.preferredHeight / slot2.preferredHeight)
end

slot0_0.updateUI = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	slot3 = slot1_1.action.ui
	slot4 = slot1_1.action.ui.triggerType

	if slot0_1.cloneTimer then
		slot0_1.cloneTimer:Stop()

		slot0_1.cloneTimer = nil
	end

	if slot3.delay then
		slot0_1:addTimer(slot3.delay, function ()
			slot0_1:StartSearch(slot1_1, slot2_1)
		end)
	else
		slot0_1:StartSearch(slot1_1, slot2_1)
	end
end

slot0_0.cloneGO = function(slot0, slot1_1, slot2, slot3)
	local slot5, slot4_1
	slot4_1 = tf(Instantiate(slot1_1))
	slot4_1.sizeDelta = tf(slot1_1).sizeDelta

	SetActive(slot4_1, true)
	slot4_1:SetParent(slot2, false)

	if slot3.pos then
		slot4_1.localPosition = Vector3(slot3.pos.x or tf(slot1_1).localPosition.x, slot3.pos.y, 0)
	else
		if slot0.targetTimer then
			slot0.targetTimer:Stop()

			slot0.targetTimer = nil
		end

		slot0.targetTimer = Timer.New(function ()
			local slot0
			if not IsNil(slot1_1) and not IsNil(slot4_1) then
				slot4_1.position = slot1_1.transform.position
				slot0 = slot4_1.localPosition
				slot4_1.localPosition = Vector3(slot0.x, slot0.y, 0)
			end
		end, 0.5, -1)

		slot0.targetTimer:Start()
		slot0.targetTimer.func()
	end

	slot5 = slot3.scale
	slot5 = slot5 or 1
	slot4_1.localScale = Vector3(slot5, slot5, slot5)

	if slot3.eulerAngles then
		slot4_1.eulerAngles = Vector3(slot3.eulerAngles[1], slot3.eulerAngles[2], slot3.eulerAngles[3])
	else
		slot4_1.eulerAngles = Vector3(0, 0, 0)
	end

	if slot3.clearColor then
		slot4_1:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)
	end

	return slot4_1
end

slot0_0.StartSearch = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot6, slot7, slot4_1, slot5_1
	slot3 = slot1_1.action.ui
	slot4_1 = slot3.path

	if slot3.condition then
		slot5_1 = getProxy(slot3.condition[1])

		if slot0_1:Match(slot3.condition[3], slot5_1[slot3.condition[2]](slot5_1), slot3.condition[4]) then
			slot4_1 = slot3.path_1
		end
	end

	slot5_1 = GameObject.Find(slot4_1)

	if IsNil(slot5_1) then
		slot0_1:ReSearchTarget(slot4_1, function ()
			slot0_1:StartSearch(slot1_1, slot2_1)
		end, function ()
			slot0_1:AbortGuide("target is nil>>1" .. slot4_1, true)
		end, slot15_0, slot14_0)

		return
	end

	if slot3.tweenPath then
		slot1_0("tweenPath>>>>" .. slot3.tweenPath)

		slot6 = slot3_0
		slot7 = GameObject.Find(slot3.tweenPath)

		if LeanTween.isTweening(slot7) then
			slot6 = LeanTween.getTakeTime(slot7)

			slot1_0("tweenPath time : " .. slot6)
			assert(slot6 > 0, "tween time less than zero")
		else
			slot1_0("<color=red> no animating >>> </color>" .. slot7.name)
		end

		slot0_1:addTimer(slot6, function ()
			slot0_1:SearchTarget(slot5_1, slot1_1, slot2_1)
		end)
	else
		slot0_1:SearchTarget(slot5_1, slot1_1, slot2_1)
	end
end

slot0_0.SearchTarget = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot10
	slot4 = slot2.action.ui
	slot1 = tf(slot1)

	if slot4.childIndex then
		if slot4.childIndex == "#" then
			if slot1.childCount == 0 then
				slot0:AbortGuide("childCount is zero", true)

				return
			end

			slot5 = nil

			for slot9 = 0, slot1.childCount - 1 do
				slot10 = slot1:GetChild(slot9)

				if slot10.gameObject.name ~= "-1" then
					slot5 = slot10
				end
			end

			slot1 = slot5
		elseif slot4.childIndex == "*" then
			slot1 = slot1:Find(slot0:GetFlagShipId())
		elseif slot4.childIndex == "%" then
			slot1 = slot1:Find(slot0:getDailyId())
		else
			slot5 = 0

			for slot9 = 0, slot1.childCount - 1 do
				slot10 = slot1:GetChild(slot9)

				if slot10.gameObject.activeSelf then
					if slot5 == slot4.childIndex then
						slot1 = slot10

						break
					end

					slot5 = slot5 + 1
				end
			end
		end

		if IsNil(slot1) then
			slot0:AbortGuide("target is nil>>2>>>childIndex>>>" .. slot4.childIndex, true)

			return
		end
	end

	if slot4.hide ~= nil then
		SetActive(slot1, not slot4.hide)

		if slot4.hidePaths then
			for slot8, slot9 in ipairs(slot4.hidePaths) do
				SetActive(GameObject.Find(slot9), not slot4.hide)
			end
		end

		slot0:finishCurrEvent(slot2, slot3)
		slot0:dispatchNewEvent(slot2)
	else
		slot0.cloneTarget = slot0:cloneGO(slot1.gameObject, slot0.UIOverlay, slot4)

		slot0:addTargetListener(slot1, slot2)
		slot0:setFinger(slot1, slot0.cloneTarget, slot4)
	end
end

slot0_0.ReSearchTarget = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4, slot5_1)
	local slot6_1, slot7_1, slot8_1
	slot6_1 = 0
	slot7_1 = Time.realtimeSinceStartup

	slot8_1 = function()
		slot0_1.searchTimer:Stop()

		slot0_1.searchTimer = nil
	end

	slot0_1.searchTimer = Timer.New(function ()
		local slot0
		slot1_0("ReSearchTarget.....>>" .. slot6_1)

		slot0 = GameObject.Find(slot1_1)

		if not IsNil(slot0) then
			if slot2_1 then
				slot2_1()
			end

			slot8_1()
		end

		slot6_1 = slot6_1 + 1

		if slot6_1 == slot5_1 and IsNil(slot0) then
			slot1_0("cost time>>>" .. Time.realtimeSinceStartup - slot7_1)

			if slot3_1 then
				slot3_1()
			end

			slot8_1()
		end
	end, slot4, slot5_1)

	slot0_1.searchTimer:Start()
end

slot0_0.addTimer = function(slot0_1, slot1, slot2_1)
	if slot0_1.cloneTimer then
		slot0_1.cloneTimer:Stop()

		slot0_1.cloneTimer = nil
	end

	slot0_1.cloneTimer = Timer.New(function ()
		slot0_1.cloneTimer:Stop()

		slot0_1.cloneTimer = nil

		if slot2_1 then
			slot2_1()
		end
	end, slot1 + slot2_0, 1)

	slot0_1.cloneTimer:Start()
end

slot0_0.setFinger = function(slot0, slot1, slot2, slot3)
	local slot6
	SetActive(slot0.fingerTF, true)

	slot4 = slot1.sizeDelta.x / 2
	slot5 = slot1.sizeDelta.y / 2
	slot6 = slot3.scale and 1 / slot3.scale
	slot6 = slot6 or 1
	slot0.fingerTF.localScale = Vector3(slot6, slot6, 1)

	if LeanTween.isTweening(go(slot0.fingerTF)) then
		LeanTween.cancel(go(slot0.fingerTF))
	end

	slot7 = slot3.fingerPos and Vector3(slot3.fingerPos.posX, slot3.fingerPos.posY, 0) or Vector3(slot4, -slot5, 0)

	if slot2 then
		slot0.fingerTF:SetParent(slot2, false)
	end

	setAnchoredPosition(slot0.fingerTF, slot7)
	LeanTween.play(slot0.fingerTF, slot0.fingerSprites):setLoopPingPong()
end

slot0_0.addTargetListener = function(slot0_1, slot1, slot2_1)
	local slot5, slot6, slot3_1, slot4_1
	slot3_1 = slot2_1.action.ui
	slot4_1 = nil
	slot4_1 = (not slot3_1.childPath or findTF(slot1, slot3_1.childPath)) and (not slot3_1.eventPath or findTF(slot1, slot3_1.eventPath)) and slot1
	slot5 = slot3_1.triggerType and slot3_1.triggerType[1]
	slot5 = slot5 or slot4_0
	slot0_1.lastTriggleType = slot5

	eachChild(slot0_1.cloneTarget, function (slot0)
		GetOrAddComponent(slot0, typeof(CanvasGroup)).blocksRaycasts = false
	end)

	if slot0_1.cloneTarget:GetComponent(typeof(Image)) == nil then
		go(slot0_1.cloneTarget):AddComponent(typeof(Image)).color = Color(0, 0, 0, 0)
	end

	if slot5 == slot4_0 then
		onButton(slot0_1, slot0_1.cloneTarget, function ()
			local slot0
			slot0_1:finishCurrEvent(slot2_1, callback)

			if not slot3_1.verify or not not slot0_1:verify(slot3_1.verify) then
				slot0 = slot2_1

				if slot3_1.clickCondition and not slot0_1:passGuider(slot3_1.clickCondition) then
					slot0 = slot3_1
				end

				if not IsNil(slot4_1) then
					triggerButton(slot4_1)
				end

				slot0_1:dispatchNewEvent(slot0)
			end
		end, SFX_PANEL)
	elseif slot5 == slot5_0 then
		onToggle(slot0_1, slot0_1.cloneTarget, function (slot0)
			local slot1
			if slot0 then
				slot0_1:finishCurrEvent(slot2_1, callback)

				if not slot3_1.verify or not not slot0_1:verify(slot3_1.verify) then
					slot1 = slot2_1

					if slot3_1.clickCondition and not slot0_1:passGuider(slot3_1.clickCondition) then
						slot1 = slot3_1
					end

					if not IsNil(slot4_1) then
						triggerToggle(slot4_1, slot3_1.triggerType[2] or true)
					end

					slot0_1:dispatchNewEvent(slot1)
				end
			end
		end, SFX_PANEL)
	else
		if slot5 == slot6_0 or slot5 == slot8_0 then
			local slot7_1, slot8_1, slot9_1, slot10_1
			slot6 = slot0_1.cloneTarget:GetComponent(typeof(EventTriggerListener))
			slot7_1 = slot1:GetComponent(typeof(EventTriggerListener))
			slot8_1 = true
			slot9_1 = 0
			slot10_1 = slot5 == slot8_0

			if slot10_1 then
				slot8_1 = false
			end

			slot6:AddPointUpFunc(function (slot0, slot1)
				if Time.time - slot9_1 > (slot3_1.triggerType[2] or 0.5) and slot10_1 then
					slot8_1 = true
				end

				slot7_1:OnPointerUp(slot1)

				if slot8_1 then
					slot0_1:finishCurrEvent(slot2_1, callback)
				else
					pg.m02:sendNotification(GAME.START_GUIDE)
				end
			end)
			slot6:AddPointDownFunc(function (slot0, slot1)
				slot9_1 = Time.time

				slot7_1:OnPointerDown(slot1)

				if slot10_1 and slot3_1.wake then
					pg.m02:sendNotification(GAME.END_GUIDE)

					slot0_1.isWake = true
				end

				playSoundEffect(SFX_PANEL)
			end)

			return
		end

		if slot5 == slot7_0 then
			GetOrAddComponent(go(slot0_1.cloneTarget), typeof(EventTriggerListener)):AddPointDownFunc(function (slot0, slot1)
				slot0_1:finishCurrEvent(slot2_1, callback)
				playSoundEffect(SFX_PANEL)
			end)
		end
	end
end

slot0_0.dispatchNewEvent = function(slot0, slot1)
	local slot2
	slot1_0("newEvent ready.....")

	if slot0.managerState == slot0_0.MANAGER_STATE.IDLE then
		slot1_0(slot1.action.newEvent)

		slot2 = slot1.action.newEvent

		if slot2 then
			slot1_0("start dispatch new event.....")
			slot0:dispatch({
				viewComponent = slot2.viewComponent,
				event = slot2.name,
				data = slot2.data,
				isView = slot2.isView
			})
		else
			slot1_0("newEvent dispatch failed>>>no event.....")
		end
	else
		slot1_0("newEvent dispatch failed>> mgr busy.....")
	end

	if slot1.inject then
		assert(slot1.retain, "必须保留事件")

		slot2 = slot0.curEvents[slot1.inject]
		slot1.action = slot2.action
		slot1.viewComponent = slot2.viewComponent
	end
end

slot0_0.Match = function(slot0, slot1, slot2, slot3)
	if slot1 == "=" then
		return slot2 == slot3
	elseif slot1 == "<" then
		return slot2 < slot3
	elseif slot1 == ">" then
		return slot3 < slot2
	elseif slot1 == "<=" then
		return slot2 <= slot3
	elseif slot1 == ">=" then
		return slot3 <= slot2
	elseif slot1 == "~=" then
		return slot2 ~= slot3
	else
		return false
	end
end

slot0_0.GetFlagShipId = function(slot0)
	if not slot0.shipId then
		slot0.shipId = getProxy(SettingsProxy):GetSelectedShipId()
	end

	return slot0.shipId
end

slot0_0.getDailyId = function(slot0)
	local slot1, slot2
	slot1 = pg.TimeMgr.GetInstance():GetServerWeek()
	slot2 = pg.expedition_daily_template

	for slot6, slot7 in pairs(slot2.all) do
		if table.contains(slot2[slot7].weekday, tonumber(slot1)) then
			slot1_0("daily id >>>" .. slot7)

			return slot7
		end
	end
end

slot0_0.onDisconnected = function(slot0)
	if slot0._go and slot0_0.MANAGER_STATE.BUSY == slot0.managerState then
		slot0.isBreak = true

		SetActive(slot0._go, false)

		if slot0.cloneTarget then
			SetActive(slot0.cloneTarget, false)
		end
	end
end

slot0_0.onReconneceted = function(slot0)
	if slot0._go and slot0.isBreak then
		SetActive(slot0._go, true)

		slot0.isBreak = nil

		if slot0.cloneTarget then
			SetActive(slot0.cloneTarget, true)
		end
	end
end

slot0_0.ClearGuide = function(slot0)
	if slot0.cloneTimer then
		slot0.cloneTimer:Stop()

		slot0.cloneTimer = nil
	end

	if slot0.targetTimer then
		slot0.targetTimer:Stop()

		slot0.targetTimer = nil
	end

	if slot0.cloneTarget then
		SetParent(slot0.fingerTF, slot0._go)
		Destroy(slot0.cloneTarget)

		slot0.cloneTarget = nil
	end

	slot0._go:SetActive(false)
	removeOnButton(slot0._go)

	if slot0.curEvents then
		slot0.curEvents = nil
	end

	if slot0.contentTarget then
		removeOnButton(slot0.contentTarget)
		Destroy(slot0.contentTarget)

		slot0.contentTarget = nil
	end

	if slot0.currentGuide then
		slot0.currentGuide = nil
	end
end

slot0_0.Reset = function(slot0)
	slot1_0("RESET..................")

	if slot0_0.ENABLE_GUIDE == false then
		slot0_0.ENABLE_GUIDE = true
	end

	slot0.managerState = slot0_0.MANAGER_STATE.IDLE
end

slot0_0.AbortGuide = function(slot0, slot1, slot2, slot3)
	slot1_0("Guide Abort............" .. slot1)
	slot0:ClearGuide()

	slot0_0.ENABLE_GUIDE = false
	slot0.managerState = slot0_0.MANAGER_STATE.STOP

	if slot2 then
		slot1_0("destroyGuide")
		pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
			index = slot3 or GUIDE_FINALE
		})
	end
end

slot0_0.QuitGuide = function(slot0)
	slot1_0("Guide qiut............")
	slot0:ClearGuide()

	slot0.managerState = slot0_0.MANAGER_STATE.IDLE
end
