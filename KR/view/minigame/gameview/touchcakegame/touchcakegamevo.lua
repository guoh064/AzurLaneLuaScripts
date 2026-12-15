local slot0_0
slot0_0 = class("TouchCakeGameVo")
slot0_0.game_id = nil
slot0_0.hub_id = nil
slot0_0.total_times = nil
slot0_0.drop = nil
slot0_0.menu_bgm = "story-fantasyland-light"
slot0_0.game_bgm = "story-fantasyland-light"
slot0_0.game_time = 45
slot0_0.rule_tip = "touch_cake_minigame_help"
slot0_0.rank_tip = "touch_cake_minigame_rank"
slot0_0.frameRate = Application.targetFrameRate or 60
slot0_0.ui_atlas = "ui/minigameui/touchcakegameui_atlas"
slot0_0.game_ui = "TouchCakeGameUI"
slot0_0.game_room_ui = "GameRoomTouchCakeUI"
slot0_0.SFX_COUNT_DOWN = "event:/ui/ddldaoshu2"
slot0_0.SFX_COUNT_THROW = "event:/ui/mini_throw"
slot0_0.SFX_COUNT_STEP = "event:/ui/step"
slot0_0.SFX_COUNT_CLICK3 = "event:/ui/mini_click3"
slot0_0.SFX_COUNT_PERFECT = "event:/ui/mini_perfect"
slot0_0.use_direct_round = nil
slot0_0.gameTime = 0
slot0_0.gameStepTime = 0
slot0_0.deltaTime = 0

slot0_0.Init = function(slot0, slot1)
	slot0_0.game_id = slot0
	slot0_0.hub_id = slot1
	slot0_0.total_times = pg.mini_game_hub[slot0_0.hub_id]
	slot0_0.drop = pg.mini_game[slot0_0.game_id].simple_config_data.drop_ids
	slot0_0.total_times = pg.mini_game_hub[slot0_0.hub_id].reward_need
end

slot0_0.GetGameTimes = function()
	return slot0_0.GetMiniGameHubData().count
end

slot0_0.GetGameUseTimes = function()
	return slot0_0.GetMiniGameHubData().usedtime or 0
end

slot0_0.GetGameRound = function()
	local slot0, slot1
	if slot0_0.use_direct_round ~= nil then
		return slot0_0.use_direct_round
	end

	if slot0_0.selectRound ~= nil then
		return slot0_0.selectRound
	end

	slot0 = slot0_0.GetGameUseTimes()
	slot1 = slot0_0.GetGameTimes()

	if slot1 and slot1 > 0 then
		return slot0 + 1
	end

	if slot0 and slot0 > 0 then
		return slot0
	end

	return 1
end

slot0_0.GetMiniGameData = function()
	return getProxy(MiniGameProxy):GetMiniGameData(slot0_0.game_id)
end

slot0_0.GetMiniGameHubData = function()
	return getProxy(MiniGameProxy):GetHubByHubId(slot0_0.hub_id)
end

slot0_0.scoreNum = 0
slot0_0.roundData = nil
slot0_0.selectRound = nil
slot0_0.tplItemPool = {}
slot0_0.comboNum = 0
slot0_0.dragItem = nil
slot0_0.gameDragTime = nil
slot0_0.startSettlement = false

slot0_0.Prepare = function()
	slot0_0.gameTime = slot0_0.game_time
	slot0_0.gameDragTime = slot0_0.game_drag_time
	slot0_0.gameStepTime = 0
	slot0_0.scoreNum = 0
	slot0_0.draging = false
	slot0_0.dragScreenPos = Vector2(0, 0)
	slot0_0.dragItem = nil
	slot0_0.roundData = TouchCakeGameConst.game_round[slot0_0.GetGameRound()]
	slot0_0.sceneSpeed = Vector2(0, 0)
	slot0_0.startSettlement = false
	slot0_0.comboNum = 0
end

slot0_0.SetGameTpl = function(slot0)
	slot0_0.tpl = slot0
end

slot0_0.GetTplItemFromPool = function(slot0, slot1)
	local slot2
	if not slot1 then
		return nil
	end

	if slot0_0.tplItemPool[slot0] == nil then
		slot0_0.tplItemPool[slot0] = {}
	end

	if #slot0_0.tplItemPool[slot0] == 0 then
		slot2 = tf(instantiate(findTF(slot0_0.tpl, slot0)))

		setParent(slot2, slot1)
		setActive(slot2, true)

		return slot2
	else
		return table.remove(slot0_0.tplItemPool[slot0], #slot0_0.tplItemPool[slot0])
	end
end

slot0_0.RetTplItem = function(slot0, slot1)
	if slot0_0.tplItemPool[slot0] == nil then
		slot0_0.tplItemPool[slot0] = {}
	end

	table.insert(slot0_0.tplItemPool[slot0], slot1)
end

slot0_0.GetSprite = function(slot0)
	return GetSpriteFromAtlas(slot0_0.ui_atlas, slot0)
end

slot0_0.GetRoundData = function()
	return slot0_0.roundData
end

slot0_0.Clear = function()
	slot0_0.tpl = nil
	slot0_0.char = nil
end

return slot0_0
