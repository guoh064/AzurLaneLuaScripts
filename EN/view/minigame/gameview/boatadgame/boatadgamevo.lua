local slot0_0
slot0_0 = class("BoatAdGameVo")
slot0_0.game_id = nil
slot0_0.hub_id = nil
slot0_0.total_times = nil
slot0_0.drop = nil
slot0_0.menu_bgm = "theme-tempest"
slot0_0.game_bgm = "story-temepest-2"
slot0_0.rule_tip = "BoatAdGame_minigame_help"
slot0_0.frameRate = Application.targetFrameRate or 60
slot0_0.ui_atlas = "ui/minigameui/boatadgameui_atlas"
slot0_0.game_ui = "BoatAdGameUI"
slot0_0.game_room_ui = "GameRoomBoatAdUI"
slot0_0.SFX_COUNT_DOWN = "event:/ui/ddldaoshu2"
slot0_0.SFX_SOUND_SHIBAI = "event:/ui/shibai"
slot0_0.SFX_SOUND_GREAT = "event:/ui/mini_great"
slot0_0.SFX_SOUND_PERFECT = "event:/ui/mini_perfect"
slot0_0.SFX_SOUND_BATTLE = "event:/ui/minigame_hitwood"
slot0_0.use_direct_round = nil
slot0_0.enemyToEndRate = nil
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

slot0_0.GetGameMaxTimes = function()
	return slot0_0.GetMiniGameHubData():getConfig("reward_need")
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

	if slot1 == 0 and slot0 == 7 then
		return 8
	end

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

slot0_0.char_id = 2
slot0_0.scene_width = 1920
slot0_0.scene_height = 1080
slot0_0.collider_time = 1
slot0_0.colliderDamage = 5
slot0_0.scoreNum = 0
slot0_0.joyStickData = nil
slot0_0.roundData = nil
slot0_0.selectRound = nil
slot0_0.items = {}
slot0_0.enemys = {}
slot0_0.isEndLessRound = false

slot0_0.Prepare = function()
	local slot0
	slot0 = slot0_0.GetGameRound()
	slot0_0.gameTime = BoatAdGameConst.game_time[slot0]
	slot0_0.gameStepTime = 0
	slot0_0.scoreNum = 0
	slot0_0.isEndLessRound = slot0_0.gameTime > 10000
	slot0_0.roundData = BoatAdGameConst.game_round[slot0]
end

slot0_0.SetGameTpl = function(slot0)
	slot0_0.tpl = slot0
end

slot0_0.SetGameBgs = function(slot0)
	slot0_0.bg = slot0
end

slot0_0.GetGameBg = function(slot0)
	return slot0_0.bg
end

slot0_0.SetGameChar = function(slot0)
	slot0_0.char = slot0
end

slot0_0.GetGameChar = function()
	return slot0_0.char
end

slot0_0.SetGameItems = function(slot0)
	slot0_0.items = slot0
end

slot0_0.GetGameItems = function()
	return slot0_0.items
end

slot0_0.SetGameEnemys = function(slot0)
	slot0_0.enemys = slot0
end

slot0_0.GetGameEnemys = function()
	return slot0_0.enemys
end

slot0_0.GetGameTplTf = function(slot0)
	return tf(instantiate(findTF(slot0_0.tpl, slot0)))
end

slot0_0.getUltimate = function(slot0, slot1)
	return slot1.ultimate
end

slot0_0.GetRoundData = function()
	return slot0_0.roundData
end

slot0_0.PointInRect1 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot10
	slot5, slot6, slot7, slot8, slot9, slot10 = nil
	slot5 = slot0_0.Sign(slot0, slot1, slot2)
	slot6 = slot0_0.Sign(slot0, slot2, slot3)
	slot7 = slot0_0.Sign(slot0, slot3, slot4)
	slot8 = slot0_0.Sign(slot0, slot4, slot1)

	return not (slot5 < 0 or slot6 < 0 or slot7 < 0 or slot8 < 0) or not (slot5 > 0 or slot6 > 0 or slot7 > 0 or slot8 > 0)
end

slot0_0.PointInRect2 = function(slot0, slot1, slot2)
	if slot0.x < slot1.x or slot0.y < slot1.y then
		return false
	end

	if slot2.x < slot0.x or slot2.y < slot0.y then
		return false
	end

	return true
end

slot0_0.SetMovePoint = function(slot0, slot1, slot2, slot3)
	slot0_0.lpt1 = slot0
	slot0_0.lpt2 = slot1
	slot0_0.rtp1 = slot2
	slot0_0.rtp2 = slot3
end

slot0_0.CheckPointOutLeftLine = function(slot0)
	return slot0_0.PointLeftLine(slot0, slot0_0.lpt1, slot0_0.lpt2)
end

slot0_0.CheckPointOutRightLine = function(slot0)
	return slot0_0.PointRightLine(slot0, slot0_0.rtp1, slot0_0.rtp2)
end

slot0_0.PointLeftLine = function(slot0, slot1, slot2)
	return (slot2.x - slot1.x) * (slot0.y - slot1.y) - (slot2.y - slot1.y) * (slot0.x - slot1.x) < 0
end

slot0_0.PointRightLine = function(slot0, slot1, slot2)
	return (slot2.x - slot1.x) * (slot0.y - slot1.y) - (slot2.y - slot1.y) * (slot0.x - slot1.x) > 0
end

slot0_0.CheckRectCollider = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot8, slot9
	slot4 = slot0.x
	slot5 = slot0.y
	slot6 = slot2.width
	slot7 = slot2.height
	slot8 = slot1.x
	slot9 = slot1.y
	slot10 = slot3.width
	slot11 = slot3.height

	if slot8 <= slot4 and slot4 >= slot8 + slot10 then
		return false
	elseif slot4 <= slot8 and slot8 >= slot4 + slot6 then
		return false
	elseif slot9 <= slot5 and slot5 >= slot9 + slot11 then
		return false
	elseif slot5 <= slot9 and slot9 >= slot5 + slot7 then
		return false
	else
		return true
	end
end

slot0_0.Clear = function()
	slot0_0.tpl = nil
	slot0_0.char = nil
end

return slot0_0
