local slot0, slot1_0, slot2_0
slot0 = class("BoatAdColliderControl")
slot1_0, slot2_0 = nil

slot0.Ctor = function(slot0, slot1, slot2)
	slot1_0 = BoatAdGameVo
	slot2_0 = BoatAdGameConst
	slot0._tf = slot1
	slot0._eventCall = slot2
end

slot0.start = function(slot0)
	slot0._itemMoveSpeed = slot1_0.item_move_speed
end

slot0.step = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot27
	slot2 = slot1_0.GetGameChar()
	slot3 = slot1_0.GetGameItems()
	slot4 = slot1_0.GetGameEnemys()
	slot5, slot6 = slot2:getWorldColliderData()
	slot7 = slot2:getPosition()
	slot8 = slot2:getMoveCount()
	slot9 = slot2:getHp()
	slot10 = slot2:getLine()

	for slot14 = 1, #slot3 do
		slot15 = slot3[slot14]
		slot16, slot17 = slot15:getWorldColliderData()
		slot18 = slot15:getPosition()
		slot19 = slot15:getMoveCount()
		slot20 = slot15:getBuff()
		slot21 = slot15:getLine()
		slot22 = slot15:getConfig("ad")
		slot23 = slot15:getConfig("guard")
		slot24 = slot15:getConfig("speed_down")
		slot25 = false

		if not slot15:getTouchFlag() and slot7.y < slot18.y and not slot25 then
			if not slot20 then
				if slot1_0.CheckRectCollider(slot5, slot16, slot6, slot17) then
					slot25 = true
				end
			elseif slot20 and slot21 ~= slot10 then
				slot27 = slot2_0.buff_touch_width[slot19]

				if slot27[1] <= slot7.x and slot7.x <= slot27[2] and slot1_0.CheckRectCollider(slot5, slot16, slot6, slot17) then
					slot25 = true
				end
			end
		end

		if slot25 then
			slot15:setTouch(true)

			if slot15:getScore() and slot15:getScore() > 0 then
				slot0._eventCall(BoatAdGameEvent.ADD_SCORE, slot15:getScore())
			end

			if slot15:getHp() ~= 0 then
				if slot15:getHp() < 0 or slot15:getConfig("hp_type") == slot2_0.hp_type_div then
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_SOUND_SHIBAI)
				elseif not slot22 then
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_SOUND_GREAT)
				end

				slot2:changeHp(slot15:getHp(), slot15:getConfig("hp_type"))
			end

			slot2:setLine(slot15:getLine())

			if slot22 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_SOUND_PERFECT)
				slot0._eventCall(BoatAdGameEvent.PLAY_AD)
			end

			if slot23 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_SOUND_GREAT)
				slot2:addGuard(slot23)
			end

			if slot24 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_SOUND_GREAT)
				slot0._eventCall(BoatAdGameEvent.SPEED_DOWN, slot24)
			end

			return
		end
	end

	if not slot2:getBattle() then
		for slot14 = 1, #slot4 do
			slot15 = slot4[slot14]
			slot16 = slot15:getPosition()
			slot17 = slot15:getLine()

			if slot15:getLife() and slot16.y > slot7.y - 30 then
				slot18 = slot15:getMoveCount()
				slot19 = slot15:getBoss()
				slot20, slot21 = slot15:getWorldColliderData()

				if slot1_0.CheckRectCollider(slot5, slot20, slot6, slot21) then
					slot2:battle(slot15:getHp(), slot19)
					slot15:battle(slot9)
					slot2:setLine(slot15:getLine())
					LuaHelper.Vibrate()

					return
				end
			end
		end
	end
end

slot0.dispose = function(slot0)
end

slot0.clear = function(slot0)
end

return slot0
