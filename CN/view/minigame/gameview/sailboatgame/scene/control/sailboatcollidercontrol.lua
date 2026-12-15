local slot0, slot1_0
slot0 = class("SailBoatColliderControl")
slot1_0 = nil

slot0.Ctor = function(slot0, slot1, slot2)
	slot1_0 = SailBoatGameVo
	slot0._tf = slot1
	slot0._eventCall = slot2
end

slot0.start = function(slot0)
	slot0._itemMoveSpeed = slot1_0.item_move_speed
end

slot0.step = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot13, slot14, slot15, slot16
	slot2 = slot1_0.GetGameChar()
	slot3 = slot1_0.GetGameItems()
	slot4 = slot1_0.GetGameEnemys()
	slot5, slot6 = slot2:getWorldColliderData()
	slot7 = slot2:getPosition()
	slot8 = false

	for slot12 = 1, #slot3 do
		slot13 = slot3[slot12]
		slot14, slot15 = slot13:getWorldColliderData()

		if slot1_0.CheckRectCollider(slot5, slot14, slot6, slot15) then
			if slot13:getConfig("type") == SailBoatGameConst.item_static then
				slot16 = slot13:getSpeed()

				slot2:move(slot16.x, slot16.y)
			elseif slot13:getConfig("type") == SailBoatGameConst.item_used then
				slot0._eventCall(SailBoatGameEvent.USE_ITEM, slot13:getUseData())
				slot13:setRemoveFlag(true)
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_SOUND_ITEM)
			end
		end
	end

	for slot12 = 1, #slot4 do
		slot13 = slot4[slot12]

		if slot13:getLife() then
			slot14, slot15 = slot13:getWorldColliderData()

			if slot1_0.CheckRectCollider(slot5, slot14, slot6, slot15) then
				if slot13:getConfig("boom") and slot13:getConfig("boom") > 0 then
					if slot13:damage({
						num = 999
					}) then
						slot0._eventCall(SailBoatGameEvent.DESTROY_ENEMY, slot13:getDestroyData())
					end
				elseif slot2:checkColliderDamage() then
					slot2:flash()
					slot2:damage({
						num = slot1_0.colliderDamage
					})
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
