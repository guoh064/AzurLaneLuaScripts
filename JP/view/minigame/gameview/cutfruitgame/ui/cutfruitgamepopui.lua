slot0 = class("CutFruitGamePopUI")

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._tf = slot1
	slot0._event = slot2
	slot0._gameVo = slot3

	slot0:initCountUI()
	slot0:initLeavelUI()
	slot0:initPauseUI()
	slot0:initSettlementUI()
	slot0:initSelectUI()
end

slot0.initSelectUI = function(slot0_1)
	local slot2, slot3, slot4, slot1_1
	slot1_1 = function(slot0)
		if slot0_1.selectChar and slot0_1.selectChar == slot0 then
			return
		end

		if table.contains(slot0_1.selectNpc, slot0) then
			return
		end

		if slot0_1.selectChar and slot0_1.selectChar > 0 then
			setActive(findTF(slot0_1.selectGridList[slot0_1.selectChar], "ad/use"), false)
		end

		if slot0 > 0 then
			setActive(findTF(slot0_1.selectGridList[slot0], "ad/use"), true)
		end

		GetSpriteFromAtlasAsync(CutFruitGameConst.ui_atlas, "char_" .. slot0, function (slot0)
			setImageSprite(slot0_1.selectCharTF, slot0, true)
		end)

		slot0_1.selectChar = slot0
	end

	slot0_1.selectUI = findTF(slot0_1._tf, "pop/SelectUI")
	slot2 = findTF(slot0_1.selectUI, "ad/select_list/grid_tpl")

	setActive(slot2, false)

	slot3 = findTF(slot0_1.selectUI, "ad/select_list")
	slot0_1.selectGridList = {}

	for slot7 = 1, CutFruitGameConst.character_num do
		local slot8_1, slot9_1
		slot8_1 = slot7
		slot9_1 = tf(instantiate(slot2))

		setActive(slot9_1, true)
		SetParent(slot9_1, slot3)
		onButton(slot0_1._event, slot9_1, function ()
			slot1_1(slot8_1)
		end, SFX_CONFIRM)
		GetSpriteFromAtlasAsync(CutFruitGameConst.ui_atlas, "char_grid_" .. slot8_1, function (slot0)
			setImageSprite(findTF(slot9_1, "ad/char"), slot0, true)
		end)
		table.insert(slot0_1.selectGridList, slot9_1)
	end

	slot0_1.selectCharTF = findTF(slot0_1.selectUI, "ad/char")
	slot0_1.selectStartTF = findTF(slot0_1.selectUI, "ad/start")
	slot0_1.selectCloseTF = findTF(slot0_1.selectUI, "ad/close")

	onButton(slot0_1._event, slot0_1.selectStartTF, function ()
		slot0_1._event:emit(SimpleMGEvent.READY_START, {
			char = slot0_1.selectChar,
			npc = slot0_1.selectNpc
		})
		slot0_1:PopSelectUI(false)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.selectCloseTF, function ()
		slot0_1._event:emit(SimpleMGEvent.CLOSE_GAME)
	end, SFX_CANCEL)

	slot4 = CutFruitGameConst.chapter_data[slot0_1._gameVo:GetGameRound()]
	slot0_1.selectChar = slot4.char ~= 0 and slot4.char or math.random(1, CutFruitGameConst.character_num)
	slot0_1.selectNpc = #slot4.npc > 0 and slot4.npc or slot0_1:GetNpcRandom(slot0_1.selectChar)

	slot0_1:updateSelectUI()
end

slot0.updateSelectUI = function(slot0_1)
	local slot5, slot6
	for slot4 = 1, #slot0_1.selectGridList do
		slot5 = slot0_1.selectGridList[slot4]
		slot6 = slot4

		if slot0_1.selectChar and slot0_1.selectChar == slot6 then
			setActive(findTF(slot5, "ad/use"), true)
			GetSpriteFromAtlasAsync(CutFruitGameConst.ui_atlas, "char_" .. slot6, function (slot0)
				setImageSprite(slot0_1.selectCharTF, slot0, true)
			end)
		else
			setActive(findTF(slot5, "ad/use"), false)
		end

		if table.contains(slot0_1.selectNpc, slot6) then
			setActive(findTF(slot5, "ad/npc"), true)
		else
			setActive(findTF(slot5, "ad/npc"), false)
		end
	end
end

slot0.GetNpcRandom = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = {}

	for slot7 = 1, CutFruitGameConst.character_num do
		if slot7 ~= slot1 then
			table.insert(slot3, slot7)
		end
	end

	for slot7 = 1, 2 do
		table.insert(slot2, table.remove(slot3, math.random(1, #slot3)))
	end

	return slot2
end

slot0.initCountUI = function(slot0_1)
	local slot1
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))
	slot1 = slot0_1.countDft

	slot1:SetTriggerEvent(function ()
	end)

	slot1 = slot0_1.countDft

	slot1:SetEndEvent(function ()
		slot0_1._event:emit(SimpleMGEvent.COUNT_DOWN)
	end)
end

slot0.initLeavelUI = function(slot0_1)
	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	setActive(slot0_1.leaveUI, false)
	onButton(slot0_1._event, findTF(slot0_1.leaveUI, "ad/btnConfirm"), function ()
		slot0_1:ResumeGame()
		slot0_1._event:emit(SimpleMGEvent.LEVEL_GAME, true)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:ResumeGame()
		slot0_1._event:emit(SimpleMGEvent.LEVEL_GAME, false)
	end, SFX_CANCEL)
end

slot0.initPauseUI = function(slot0_1)
	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	setActive(slot0_1.pauseUI, false)
	onButton(slot0_1._event, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		slot0_1:ResumeGame()
		slot0_1._event:emit(SimpleMGEvent.PAUSE_GAME, false)
	end, SFX_CANCEL)
end

slot0.initSettlementUI = function(slot0_1)
	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	setActive(slot0_1.settlementUI, false)
	onButton(slot0_1._event, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		slot0_1:ClearUI()
		slot0_1._event:emit(SimpleMGEvent.BACK_MENU)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.settlementUI, "ad/btnAgain"), function ()
		slot0_1:ClearUI()
		slot0_1._event:emit(SimpleMGEvent.BACK_MENU, {
			restart = true
		})
	end, SFX_CANCEL)
end

slot0.setChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), slot2)
	end
end

slot0.PopSelectUI = function(slot0, slot1)
	setActive(slot0.selectUI, slot1)
end

slot0.PopPauseUI = function(slot0)
	if isActive(slot0.leaveUI) then
		setActive(slot0.leaveUI, false)
	end

	setActive(slot0.pauseUI, true)
end

slot0.PopCountUI = function(slot0, slot1)
	setActive(slot0.countUI, slot1)
end

slot0.PopSettlementUI = function(slot0, slot1)
	setActive(slot0.settlementUI, slot1)
end

slot0.PopLeaveUI = function(slot0)
	if isActive(slot0.pauseUI) then
		setActive(slot0.pauseUI, false)
	end

	setActive(slot0.leaveUI, true)
end

slot0.UpdateSettlementUI = function(slot0)
	local slot1
	slot1 = slot0._gameVo:GetStepTimeInteger()

	if slot0._gameVo:GetSuccess() then
		setActive(findTF(slot0.settlementUI, "ad/1"), true)
		setActive(findTF(slot0.settlementUI, "ad/2"), false)
		setActive(findTF(slot0.settlementUI, "ad/currentText"), true)
	else
		setActive(findTF(slot0.settlementUI, "ad/1"), false)
		setActive(findTF(slot0.settlementUI, "ad/2"), true)
		setActive(findTF(slot0.settlementUI, "ad/currentText"), false)
	end

	slot3 = findTF(slot0.settlementUI, "ad/currentText")

	if slot1 < 0 then
		slot1 = ""
	end

	setText(slot3, slot1)
	slot0._event:emit(SimpleMGEvent.SUBMIT_GAME_SUCCESS, slot1)
end

slot0.BackPressed = function(slot0)
	if isActive(slot0.pauseUI) then
		slot0:ResumeGame()
		slot0._event:emit(SimpleMGEvent.PAUSE_GAME, false)
	elseif isActive(slot0.leaveUI) then
		slot0:ResumeGame()
		slot0._event:emit(SimpleMGEvent.LEVEL_GAME, false)
	elseif not isActive(slot0.pauseUI) and not isActive(slot0.pauseUI) then
		if not slot0._gameVo:IsSettlement() then
			slot0:PopPauseUI()
			slot0._event:emit(SimpleMGEvent.PAUSE_GAME, true)
		end
	else
		slot0:ResumeGame()
	end
end

slot0.ResumeGame = function(slot0)
	setActive(slot0.leaveUI, false)
	setActive(slot0.pauseUI, false)
end

slot0.UpdateGameUI = function(slot0, slot1)
	setText(slot0.scoreTf, slot1.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot1.gameTime))
end

slot0.ReadyStart = function(slot0)
	slot0:PopCountUI(true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(CutFruitGameConst.SFX_COUNT_DOWN)
end

slot0.ClearUI = function(slot0)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
end

return slot0
