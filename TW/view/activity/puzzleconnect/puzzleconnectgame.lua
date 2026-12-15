local slot0, slot1_0, slot2_0
slot0 = class("PuzzleConnectGame")
slot1_0 = 1
slot2_0 = 2

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1._content = findTF(slot0_1._tf, "ad/content")
	slot0_1._pop = findTF(slot0_1._tf, "ad/pop")
	slot0_1._animation = GetComponent(slot0_1._tf, typeof(Animation))
	slot0_1.cheatCount = 0

	setText(findTF(slot0_1._tf, "ad/pop/btnOver/text"), i18n("tolovegame_puzzle_pop_finish"))
	setText(findTF(slot0_1._tf, "ad/pop/btnNext/text"), i18n("tolovegame_puzzle_pop_next"))
	setText(findTF(slot0_1._tf, "ad/pop/titleDesc"), i18n("tolovegame_puzzle_pop_save"))
	onButton(slot0_1._event, findTF(slot0_1._tf, "ad/back"), function ()
		slot0_1._event:emit(PuzzleConnectLayer.OPEN_DETAIL)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1._tf, "ad/title"), function ()
		if slot0_1.lockCheat then
			return
		end

		slot0_1.cheatCount = slot0_1.cheatCount + 1

		if slot0_1.cheatCount >= 5 then
			slot0_1.cheatCount = 0
			slot0_1.lockCheat = true

			if slot0_1:getState() == PuzzleConnectPlaying.game_state_connect then
				pg.TipsMgr.GetInstance():ShowTips(i18n("tolovegame_puzzle_cheat"))
				slot0_1:openComplete(slot2_0)
				slot0_1._animation:Play("anim_puzzle_playing_phase2")
			elseif slot0_1:getState() == PuzzleConnectPlaying.game_state_puzzle then
				pg.TipsMgr.GetInstance():ShowTips(i18n("tolovegame_puzzle_cheat"))
				slot0_1:openComplete(slot1_0)
				slot0_1._animation:Play("anim_puzzle_playing_phase2")
				slot0_1._event:emit(PuzzleConnectMediator.CMD_ACTIVITY, {
					index = 2,
					config_id = slot0_1._configData.id
				})
			end
		end
	end, SFX_CONFIRM)

	slot0_1.lockCheat = false

	onButton(slot0_1._event, findTF(slot0_1._tf, "ad/home"), function ()
		slot0_1._event:emit(BaseUI.ON_HOME)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1._tf, "ad/reset"), function ()
		slot0_1.playingUI:reset()
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1._pop, "btnNext"), function ()
		slot0_1:openPlayUI(slot0_1:getState())
		slot0_1._animation:Play("anim_puzzle_playing_phase3")

		slot0_1.lockCheat = false
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1._pop, "btnOver"), function ()
		local slot0
		if slot0_1._configData.after_story then
			slot0 = pg.NewStoryMgr.GetInstance()

			slot0:Play(slot0_1._configData.after_story, function ()
				slot0_1._event:emit(PuzzleConnectMediator.CMD_ACTIVITY, {
					index = 3,
					config_id = slot0_1._configData.id
				})
			end)
		else
			slot0_1._event:emit(PuzzleConnectMediator.CMD_ACTIVITY, {
				index = 3,
				config_id = slot0_1._configData.id
			})
		end

		slot0_1._event:emit(PuzzleConnectLayer.OPEN_MENU)

		slot0_1.lockCheat = false
	end, SFX_CANCEL)

	slot0_1.playingUI = PuzzleConnectPlaying.New(findTF(slot0_1._tf, "ad/content/PuzzleConnectPlayingUI"))
	slot3 = slot0_1.playingUI

	slot3:addCallback(function ()
		slot0_1:openComplete(slot1_0)
		slot0_1._animation:Play("anim_puzzle_playing_phase2")
		slot0_1._event:emit(PuzzleConnectMediator.CMD_ACTIVITY, {
			index = 2,
			config_id = slot0_1._configData.id
		})
	end, function ()
		slot0_1:openComplete(slot2_0)
		slot0_1._animation:Play("anim_puzzle_playing_phase2")
	end)
end

slot0.show = function(slot0)
	setActive(slot0._tf, true)
end

slot0.setData = function(slot0, slot1)
	slot0._data = slot1
	slot0._configData = slot1.data
	slot0._index = slot1.index

	slot0:openPlayUI(slot0:getState())
end

slot0.setActivity = function(slot0, slot1)
	slot0._activity = slot1
end

slot0.getState = function(slot0)
	if slot0._activity then
		if table.contains(slot0._activity.data2_list, slot0._configData.id) then
			return PuzzleConnectPlaying.game_state_connect
		else
			return PuzzleConnectPlaying.game_state_puzzle
		end
	end

	return PuzzleConnectPlaying.game_state_puzzle
end

slot0.openComplete = function(slot0, slot1)
	setActive(slot0._content, false)
	setActive(slot0._pop, true)

	if slot1 == slot1_0 then
		setActive(findTF(slot0._pop, "bgConnect"), false)
		setActive(findTF(slot0._pop, "bgPuzzle"), true)
		setActive(findTF(slot0._pop, "btnNext"), true)
		setActive(findTF(slot0._pop, "btnOver"), false)
		setActive(findTF(slot0._pop, "btnOver"), false)
		setActive(findTF(slot0._pop, "progress/success/line_2"), true)
		setActive(findTF(slot0._pop, "progress/success/line_3"), false)
		setActive(findTF(slot0._pop, "progress/success/3"), false)
	elseif slot1 == slot2_0 then
		setActive(findTF(slot0._pop, "bgConnect"), true)
		setActive(findTF(slot0._pop, "bgPuzzle"), false)
		setActive(findTF(slot0._pop, "btnNext"), false)
		setActive(findTF(slot0._pop, "btnOver"), true)
		setActive(findTF(slot0._pop, "progress/success/line_2"), true)
		setActive(findTF(slot0._pop, "progress/success/line_3"), true)
		setActive(findTF(slot0._pop, "progress/success/3"), true)
	end
end

slot0.openPlayUI = function(slot0, slot1)
	setActive(slot0._content, true)
	setActive(slot0._pop, false)
	slot0.playingUI:setData(PuzzleConnectConst.chapter_data[slot0._configData.id], slot1)

	slot0.lockCheat = false
end

slot0.hide = function(slot0)
	setActive(slot0._tf, false)

	slot0.lockCheat = false
end

slot0.dispose = function(slot0)
end

return slot0
