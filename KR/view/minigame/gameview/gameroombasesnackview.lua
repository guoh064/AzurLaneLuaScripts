local slot0_0
slot0_0 = class("GameRoomBaseSnackView", import("..BaseMiniGameView"))
slot0_0.States_Before = 0
slot0_0.States_Memory = 1
slot0_0.States_Select = 2
slot0_0.States_Finished = 3
slot0_0.Ani_Close_2_Open = true
slot0_0.Ani_Open_2_Close = false
slot0_0.Bubble_Fade_Time = 0.5
slot0_0.Order_Num = 3
slot0_0.Snack_Num = 9

slot0_0.getUIName = function(slot0)
	return "GameRoomSnackUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:initList()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:initTime()
	slot0:updateSDModel()
	slot0:setState(slot0_0.States_Before)

	if slot0:getGameRoomData() then
		slot0.gameHelpTip = slot0:getGameRoomData().game_help
	end
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	local slot2
	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		slot2 = slot0:GetMGHubData()

		if slot2.ultimate == 0 and slot2:getConfig("reward_need") <= slot2.usedtime then
			pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = slot2.id,
				cmd = MiniGameOPCommand.CMD_ULTIMATE,
				args1 = {}
			})
		end
	elseif slot1.cmd == MiniGameOPCommand.CMD_ULTIMATE then
		-- Nothing
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0)
	slot0:updateCount()
	pg.m02:sendNotification(GAME.MODIFY_MINI_GAME_DATA, {
		id = MiniGameDataCreator.ShrineGameID,
		map = {
			count = (getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.ShrineGameID):GetRuntimeData("count") or 0) + 1
		}
	})
end

slot0_0.onBackPressed = function(slot0_1)
	local slot1
	if slot0_1.state == slot0_0.States_Before then
		slot0_1:emit(slot0_0.ON_BACK_PRESSED)

		return
	end

	if slot0_1.timer then
		slot0_1.timer:Stop()
	end

	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		content = i18n("tips_summergame_exit"),
		onYes = function ()
			slot0_1.countTime = 0

			slot0_1:setState(slot0_0.States_Finished)
		end,
		onNo = function ()
			slot0_1.timer:Start()
		end
	})
end

slot0_0.willExit = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()
	end

	if slot0.prefab and slot0.model then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab, slot0.model)

		slot0.prefab = nil
		slot0.model = nil
	end
end

slot0_0.findUI = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf:Find("ForNotch")
	slot0_1.backBtn = slot1:Find("BackBtn")
	slot0_1.helpBtn = slot1:Find("HelpBtn")
	slot0_1.countText = slot1:Find("Count/CountText")
	slot2 = slot0_1._tf:Find("GameContent")
	slot0_1.startBtn = slot2:Find("StartBtn")
	slot0_1.ruleBtn = slot2:Find("RuleBtn")
	slot3 = slot2:Find("Tip")
	slot0_1.considerTipTF = slot3:Find("ConsiderTip")
	slot0_1.considerTimeText = slot0_1.considerTipTF:Find("TimeText")
	slot0_1.selectTipTF = slot3:Find("SelectTip")
	slot0_1.selectTimeText = slot0_1.selectTipTF:Find("TimeText")
	slot0_1.selectedContainer = slot2:Find("SelectedContainer")
	slot0_1.selectedTpl = slot2:Find("SelectedTpl")
	slot0_1.selectedContainerCG = GetComponent(slot0_1.selectedContainer, "CanvasGroup")
	slot0_1.snackContainer = slot2:Find("SnackContainer")
	slot0_1.animtor = GetComponent(slot0_1.snackContainer, "Animator")
	slot0_1.dftAniEvent = GetComponent(slot0_1.snackContainer, "DftAniEvent")

	slot0_1.dftAniEvent:SetEndEvent(function (slot0)
		slot0_1:setState(slot0_0.States_Select)
	end)

	slot0_1.spineCharContainer = slot2:Find("SpineChar")
end

slot0_0.initData = function(slot0)
	slot0.state = nil
	slot0.orderIDList = {}
	slot0.selectedIDList = {}
	slot0.snackIDList = {}
	slot0.score = 0
	slot0.packageData = {}
	slot0.selectedTFList = {}
	slot0.snackTFList = {}
	slot0.selectedSnackTFList = {}
end

slot0_0.initTime = function(slot0)
	slot0.orginMemoryTime = slot0:GetMGData():getConfig("simple_config_data").memory_time
	slot0.orginSelectTime = slot0:GetMGData():getConfig("simple_config_data").select_time
	slot0.countTime = nil
	slot0.leftTime = slot0.orginSelectTime
end

slot0_0.initTimer = function(slot0, slot1)
	if slot0.state == slot0_0.States_Memory then
		slot0.countTime = slot0.orginMemoryTime
	elseif slot0.state == slot0_0.States_Select then
		slot0.countTime = slot0.leftTime
	end

	slot0.timer = Timer.New(slot1, 1, -1)

	slot0.timer:Start()
end

slot0_0.initList = function(slot0)
	for slot4 = 1, slot0_0.Order_Num do
		slot0.selectedTFList[slot4] = slot0.selectedContainer:GetChild(slot4 - 1)
	end

	for slot4 = 1, slot0_0.Snack_Num do
		slot0.snackTFList[slot4] = slot0.snackContainer:GetChild(slot4 - 1)
	end
end

slot0_0.addListener = function(slot0_1)
	local slot4_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:openCoinLayer(false)
		slot0_1:setState(slot0_0.States_Memory)
	end, SFX_PANEL)

	slot4_1 = function()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1.gameHelpTip
		})
	end

	onButton(slot0_1, slot0_1.ruleBtn, slot4_1, SFX_PANEL)

	for slot4_1 = 1, slot0_0.Snack_Num do
		local slot5_1
		slot5_1 = slot0_1.snackContainer
		slot5_1 = slot5_1:GetChild(slot4_1 - 1)

		onButton(slot0_1, slot5_1, function ()
			local slot0, slot1
			slot0 = slot0_1.snackIDList[slot4_1]
			slot1 = slot5_1:Find("SelectedTag")

			if isActive(slot1) == true then
				table.removebyvalue(slot0_1.selectedIDList, slot0)
				slot0_1:updateSelectedList(slot0_1.selectedIDList)

				slot0_1.selectedSnackTFList[slot0] = nil

				setActive(slot1, false)
				slot0_1:updateSelectedOrderTag()
			else
				table.insert(slot0_1.selectedIDList, slot0)
				slot0_1:updateSelectedList(slot0_1.selectedIDList)

				slot0_1.selectedSnackTFList[slot0] = slot5_1

				setActive(slot1, true)
				slot0_1:updateSelectedOrderTag()

				if #slot0_1.selectedIDList == slot0_0.Order_Num then
					slot0_1.timer:Stop()
					slot0_1:setState(slot0_0.States_Finished)
				end
			end
		end, SFX_PANEL)
	end
end

slot0_0.updateSDModel = function(slot0_1)
	local slot1, slot3, slot4, slot6, slot5_1
	slot1 = getProxy(PlayerProxy)
	slot3 = getProxy(BayProxy)
	slot4 = slot3:getShipById(slot1:getData().character)
	slot5_1 = slot4:getPrefab()
	slot6 = pg.UIMgr.GetInstance()

	slot6:LoadingOn()

	slot6 = PoolMgr.GetInstance()

	slot6:GetSpineChar(slot5_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.prefab = slot5_1
		slot0_1.model = slot0
		tf(slot0).localScale = Vector3(1, 1, 1)

		slot0:GetComponent("SpineAnimUI"):SetAction("stand", 0)
		setParent(slot0, slot0_1.spineCharContainer)
	end)
end

slot0_0.updateSelectedList = function(slot0, slot1)
	local slot6, slot7, slot8, slot9, slot10
	slot1 = slot1 or {}

	for slot5 = 1, slot0_0.Order_Num do
		slot6 = slot0.selectedContainer:GetChild(slot5 - 1)
		slot7 = slot6:Find("Empty")
		slot8 = slot6:Find("Full")
		slot9 = slot8:Find("SnackImg")
		slot0.selectedTFList[slot5] = slot6
		slot10 = slot1[slot5]

		setActive(slot8, slot10)
		setActive(slot7, not slot10)

		if slot10 then
			setImageSprite(slot9, GetSpriteFromAtlas("ui/snackui_atlas", "snack_" .. slot10))
		end
	end
end

slot0_0.updateSnackList = function(slot0, slot1)
	local slot5, slot6
	for slot5 = 1, slot0_0.Snack_Num do
		slot6 = slot0.snackContainer:GetChild(slot5 - 1)

		setImageSprite(slot6:Find("SnackImg"), GetSpriteFromAtlas("ui/snackui_atlas", "snack_" .. slot1[slot5]))
		setActive(slot6:Find("SelectedTag"), false)

		slot0.snackTFList[slot5] = slot6
		slot5 = slot5 + 1
	end
end

slot0_0.updateCount = function(slot0)
	setText(slot0.countText, slot0:GetMGHubData().count)
end

slot0_0.updateSelectedOrderTag = function(slot0, slot1)
	local slot7
	for slot5, slot6 in pairs(slot0.selectedSnackTFList) do
		slot7 = slot6:Find("SelectedTag")

		if slot1 then
			setActive(slot7, false)
		else
			setImageSprite(slot7, GetSpriteFromAtlas("ui/snackui_atlas", "order_" .. table.indexof(slot0.selectedIDList, slot5, 1)))
		end
	end
end

slot0_0.updateSnackInteractable = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.snackTFList) do
		setButtonEnabled(slot6, slot1)
	end
end

slot0_0.onStateChange = function(slot0_1)
	local slot1, slot2
	if slot0_1.state == slot0_0.States_Before then
		setActive(slot0_1.selectedContainer, false)
		setActive(slot0_1.startBtn, true)
		setActive(slot0_1.ruleBtn, true)
		setActive(slot0_1.considerTipTF, false)
		setActive(slot0_1.selectTipTF, false)
		slot0_1:updateCount()
		slot0_1:updateSnackInteractable(false)
	else
		if slot0_1.state == slot0_0.States_Memory then
			local slot1_1
			setActive(slot0_1.selectedContainer, true)
			setActive(slot0_1.startBtn, false)
			setActive(slot0_1.ruleBtn, false)

			slot0_1.orderIDList = slot0_1:randFetch(3, 9)

			slot0_1:updateSelectedList(slot0_1.orderIDList)

			slot0_1.snackIDList = slot0_1:randFetch(9, 9)

			slot0_1:updateSnackList(slot0_1.snackIDList)
			slot0_1:updateSnackInteractable(false)

			slot1_1 = function()
				slot0_1.countTime = slot0_1.countTime - 1

				setText(slot0_1.considerTimeText, slot0_1.countTime)

				if slot0_1.countTime <= 0 then
					slot0_1.timer:Stop()
					slot0_1.animtor:SetBool("AniSwitch", slot0_0.Ani_Close_2_Open)
				end
			end

			slot2 = LeanTween.value(go(slot0_1.selectedContainer), 0, 1, slot0_0.Bubble_Fade_Time)
			slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.selectedContainerCG.alpha = slot0
			end))

			slot2:setOnComplete(System.Action(function ()
				setActive(slot0_1.considerTipTF, true)
				setActive(slot0_1.selectTipTF, false)
				slot0_1:initTimer(slot1_1)
				setText(slot0_1.considerTimeText, slot0_1.countTime)
			end))

			return
		end

		if slot0_1.state == slot0_0.States_Select then
			setActive(slot0_1.considerTipTF, false)
			setActive(slot0_1.selectTipTF, true)
			slot0_1:updateSelectedList()
			slot0_1:updateSnackInteractable(true)
			slot0_1:initTimer(function ()
				slot0_1.countTime = slot0_1.countTime - 1

				setText(slot0_1.selectTimeText, slot0_1.countTime)

				if slot0_1.countTime <= 0 then
					slot0_1.timer:Stop()
					slot0_1:setState(slot0_0.States_Finished)
				end
			end)
			setText(slot0_1.selectTimeText, slot0_1.countTime)
		elseif slot0_1.state == slot0_0.States_Finished then
			slot0_1:updateSnackInteractable(false)

			slot1 = LeanTween.value(go(slot0_1.selectedContainer), 1, 0, slot0_0.Bubble_Fade_Time)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.selectedContainerCG.alpha = slot0
			end))

			slot1:setOnComplete(System.Action(function ()
				slot0_1:openResultView()
			end))
		end
	end
end

slot0_0.openResultView = function(slot0_1)
	slot0_1.packageData = {
		orderIDList = slot0_1.orderIDList,
		selectedIDList = slot0_1.selectedIDList,
		countTime = slot0_1.countTime,
		score = slot0_1.score,
		correctNumToEXValue = slot0_1:GetMGData():getConfig("simple_config_data").correct_value,
		scoreLevel = slot0_1:GetMGData():getConfig("simple_config_data").score_level,
		onSubmit = function (slot0)
			slot0_1:SendSuccess(slot0_1.score)

			slot0_1.score = 0
			slot0_1.countTime = nil
			slot0_1.leftTime = slot0_1.orginSelectTime
			slot0_1.orderIDList = {}
			slot0_1.selectedIDList = {}
			slot0_1.snackIDList = {}

			slot0_1:updateSelectedOrderTag(true)

			slot0_1.selectedSnackTFList = {}

			slot0_1.animtor:SetBool("AniSwitch", slot0_0.Ani_Open_2_Close)
			slot0_1:setState(slot0_0.States_Before)
		end,
		onContinue = function ()
			slot0_1.score = slot0_1.packageData.score
			slot0_1.leftTime = slot0_1.packageData.countTime
			slot0_1.orderIDList = {}
			slot0_1.selectedIDList = {}
			slot0_1.snackIDList = {}
			slot0_1.selectedSnackTFList = {}

			slot0_1.animtor:SetBool("AniSwitch", slot0_0.Ani_Open_2_Close)
			slot0_1:setState(slot0_0.States_Memory)
		end
	}
	slot0_1.snackResultView = SnackResultView.New(slot0_1._tf, slot0_1.event, slot0_1.packageData)

	slot0_1.snackResultView:Reset()
	slot0_1.snackResultView:Load()
end

slot0_0.randFetch = function(slot0, slot1, slot2)
	local slot3, slot4, slot9, slot10
	slot3 = {}
	slot4 = {}

	for slot8 = 1, slot1 do
		slot9 = math.random(slot8, slot2)
		slot10 = slot4[slot9]
		slot10 = slot10 or slot9
		slot4[slot9] = slot4[slot8] or slot8
		slot4[slot8] = slot10

		table.insert(slot3, slot10)
	end

	return slot3
end

slot0_0.setState = function(slot0, slot1)
	if slot0.state == slot1 then
		return
	end

	slot0.state = slot1

	slot0:onStateChange()
end

return slot0_0
