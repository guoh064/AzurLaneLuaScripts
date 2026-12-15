local slot0_0
slot0_0 = class("SailBoatGameVo")
slot0_0.game_id = nil
slot0_0.hub_id = nil
slot0_0.total_times = nil
slot0_0.drop = nil
slot0_0.menu_bgm = "theme-SeaAndSun-image"
slot0_0.game_bgm = "theme-tempest-up"
slot0_0.game_time = 120
slot0_0.rule_tip = "sail_boat_minigame_help"
slot0_0.frameRate = Application.targetFrameRate or 60
slot0_0.ui_atlas = "ui/minigameui/sailboatgameui_atlas"
slot0_0.game_ui = "SailBoatGameUI"
slot0_0.SFX_COUNT_DOWN = "event:/ui/ddldaoshu2"
slot0_0.SFX_SOUND_FIRE = "event:/ui/kaipao"
slot0_0.SFX_SOUND_BOOM = "event:/ui/baozha3"
slot0_0.SFX_SOUND_SKILL = "event:/ui/chongneng"
slot0_0.SFX_SOUND_ITEM = "event:/ui/mini_shine"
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

slot0_0.char_id = 1
slot0_0.char_weapons = {
	{},
	{}
}
slot0_0.char_start_pos = Vector2(0, 0)
slot0_0.char_speed = Vector2(300, 300)
slot0_0.char_speed_rate = 1
slot0_0.scene_speed = 60
slot0_0.scene_direct = Vector2(0, -1)
slot0_0.scene_width = 1920
slot0_0.scene_height = 1080
slot0_0.fill_offsetX = 200
slot0_0.fill_offsetY = 100
slot0_0.skillTime = 10
slot0_0.collider_time = 1
slot0_0.colliderDamage = 5
slot0_0.fire_step = 10
slot0_0.bullet_step = 3
slot0_0.item_move_speed = Vector2(1000, 0)
slot0_0.scoreNum = 0
slot0_0.joyStickData = nil
slot0_0.moveAmount = nil
slot0_0.roundData = nil
slot0_0.sceneSpeed = nil
slot0_0.equips = {}
slot0_0.skill = 0
slot0_0.selectRound = nil

slot0_0.Prepare = function()
	slot0_0.gameTime = slot0_0.game_time
	slot0_0.gameStepTime = 0
	slot0_0.scoreNum = 0
	slot0_0.moveAmount = Vector2(slot0_0.scene_direct.x * slot0_0.scene_speed, slot0_0.scene_direct.y * slot0_0.scene_speed)
	slot0_0.roundData = SailBoatGameConst.game_round[slot0_0.GetGameRound()]
	slot0_0.sceneSpeed = Vector2(0, 0)
	slot0_0.skill = 1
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

slot0_0.GetBulletSprite = function(slot0)
	return GetSpriteFromAtlas(slot0_0.ui_atlas, slot0)
end

slot0_0.GetEquipIcon = function(slot0)
	return GetSpriteFromAtlas(slot0_0.ui_atlas, slot0)
end

slot0_0.GetBgIcon = function(slot0)
	return GetSpriteFromAtlas(slot0_0.ui_atlas, slot0)
end

slot0_0.GetGameBullet = function()
	return tf(instantiate(findTF(slot0_0.tpl, "bulletTpl")))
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

slot0_0.GetGameItemTf = function(slot0)
	return tf(instantiate(findTF(slot0_0.tpl, slot0)))
end

slot0_0.GetGameEnemyTf = function(slot0)
	return tf(instantiate(findTF(slot0_0.tpl, slot0)))
end

slot0_0.GetGameBgTf = function(slot0)
	return tf(instantiate(findTF(slot0_0.tpl, slot0)))
end

slot0_0.GetGameCharTf = function(slot0)
	return tf(instantiate(findTF(slot0_0.tpl, slot0)))
end

slot0_0.GetGameEffectTf = function(slot0)
	return tf(instantiate(findTF(slot0_0.tpl, slot0)))
end

slot0_0.SetSceneSpeed = function(slot0)
	slot0_0.sceneSpeed = slot0
end

slot0_0.GetSceneSpeed = function()
	return slot0_0.sceneSpeed
end

slot0_0.AddSkill = function()
	slot0_0.skill = slot0_0.skill + 1
end

slot0_0.UseSkill = function()
	if slot0_0.skill > 0 then
		slot0_0.skill = slot0_0.skill - 1

		return true
	end

	return false
end

slot0_0.GetSkill = function()
	return slot0_0.skill
end

slot0_0.GetRoundData = function()
	return slot0_0.roundData
end

slot0_0.GetRangePos = function(slot0, slot1)
	local slot2, slot4, slot5
	slot2 = Vector2(math.random(slot0[1], slot0[2]), math.random(slot1[1], slot1[2]))

	if slot0_0.CheckDoublicat(slot2) then
		slot4 = slot2

		for slot8 = 1, 4 do
			slot4.x = slot4.x + 100

			if not slot0_0.CheckDoublicat(slot4) then
				return slot4
			end
		end

		slot5 = slot2

		for slot9 = 1, 4 do
			slot4.x = slot4.x - 100

			if not slot0_0.CheckDoublicat(slot4) then
				return slot4
			end
		end

		return nil
	else
		return slot2
	end
end

slot0_0.CheckDoublicat = function(slot0)
	local slot1, slot2
	slot1 = slot0_0.GetGameItems()

	for slot5 = 1, #slot1 do
		if slot1[slot5]:checkPositionInRange(slot0) then
			return true
		end
	end

	slot2 = slot0_0.GetGameEnemys()

	for slot6 = 1, #slot2 do
		if slot2[slot6]:checkPositionInRange(slot0) then
			return true
		end
	end

	return false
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

slot0_0.Clear = function()
	slot0_0.tpl = nil
	slot0_0.char = nil
end

return slot0_0
