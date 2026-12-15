local slot0, slot1_0, slot2_0
slot0 = class("OreCollisionMgr")

slot0.Ctor = function(slot0, slot1)
	slot0.binder = slot1
	slot0.oreMap = {}
	slot0.enemyMap = {}
end

slot0.SetAkashiObject = function(slot0, slot1)
	slot0.akashiControl = slot1
end

slot0.AddOreObject = function(slot0, slot1, slot2)
	slot0.oreMap[slot1] = slot2
end

slot0.RemoveOreObject = function(slot0, slot1, slot2)
	slot0.oreMap[slot1] = nil
end

slot0.AddEnemyObject = function(slot0, slot1, slot2, slot3)
	if not slot0.enemyMap[slot1] then
		slot0.enemyMap[slot1] = {}
	end

	slot0.enemyMap[slot1][slot2] = slot3
end

slot0.RemoveEnemyObject = function(slot0, slot1, slot2, slot3)
	slot0.enemyMap[slot1][slot2] = nil
end

slot0.Reset = function(slot0)
	slot0.oreMap = {}
	slot0.enemyMap = {}
	slot0.oreTarget = ""
end

slot1_0 = function(slot0, slot1)
	local slot2
	slot2 = {
		x = math.abs(slot1.pos.x - slot0.pos.x),
		y = math.abs(slot1.pos.y - slot0.pos.y)
	}
	slot3 = slot0.aabb
	slot4 = slot1.aabb
	slot6 = math.abs(slot3[2][2] - slot3[1][2]) / 2 + math.abs(slot4[2][2] - slot4[1][2]) / 2

	if slot2.x < math.abs(slot3[2][1] - slot3[1][1]) / 2 + math.abs(slot4[2][1] - slot4[1][1]) / 2 and slot2.y < slot6 then
		return true
	end

	return false
end

slot2_0 = function(slot0, slot1_1, slot2_1)
	switch(slot0, {
		W = function ()
			return slot2_1.x < slot1_1.x
		end,
		N = function ()
			return slot1_1.y < slot2_1.y
		end,
		E = function ()
			return slot1_1.x < slot2_1.x
		end,
		S = function ()
			return slot2_1.y < slot1_1.y
		end
	})

	return false
end

slot0.GetCarryOreTarget = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot12, slot13
	slot1, slot2 = nil
	slot3 = OreGameConfig.CARRY_RADIUS
	slot4 = OreGameConfig.CARRY_LOOKAT_RADIUS
	slot5 = slot0.akashiControl:GetAnimDirLabel()
	slot6 = slot0.akashiControl:GetCollisionInfo().pos

	for slot10, slot11 in pairs(slot0.oreMap) do
		slot12 = slot11:GetCollisionInfo().pos

		if slot2_0(slot5, slot6, slot12) then
			slot13 = Vector2.Distance(slot6, slot12)

			if slot13 <= slot4 and (not slot2 or slot13 <= slot2) then
				slot2 = slot13
				slot1 = slot10
			end
		end
	end

	if slot1 and slot2 then
		return slot1
	end

	for slot10, slot11 in pairs(slot0.oreMap) do
		slot13 = Vector2.Distance(slot6, slot11:GetCollisionInfo().pos)

		if slot13 <= slot3 and (not slot2 or slot13 <= slot2) then
			slot2 = slot13
			slot1 = slot10
		end
	end

	return slot1 or ""
end

slot0.UpdateOreStatus = function(slot0)
	local slot1
	slot1 = slot0:GetCarryOreTarget()

	if slot0.oreTarget ~= slot1 then
		slot0.oreTarget = slot1

		slot0.binder:emit(OreGameConfig.EVENT_UPDATE_ORE_TARGET, {
			index = slot0.oreTarget
		})
	end
end

slot0.UpdateAkashiCollision = function(slot0)
	local slot1
	if slot0.akashiControl:IsInvincible() then
		return
	end

	slot1 = slot0.akashiControl:GetCollisionInfo()

	for slot5, slot6 in pairs(slot0.enemyMap) do
		for slot10, slot11 in pairs(slot6) do
			if slot1_0(slot1, slot11:GetCollisionInfo()) then
				slot0.binder:emit(OreGameConfig.EVENT_AKASHI_COLLISION, {
					a = slot0.akashiControl,
					b = slot11
				})

				return
			end
		end
	end
end

slot0.UpdateEnemyCollision = function(slot0)
	local slot6, slot12
	for slot4, slot5 in pairs(slot0.enemyMap) do
		slot6 = {}

		for slot10, slot11 in pairs(slot5) do
			if not slot6[slot10] then
				slot6[slot10] = {}
			end

			slot12 = slot11:GetCollisionInfo()

			for slot16, slot17 in pairs(slot5) do
				if not slot6[slot16] then
					slot6[slot16] = {}
				end

				if slot16 ~= slot10 and not slot6[slot10][slot16] and not slot6[slot16][slot10] then
					if slot1_0(slot12, slot17:GetCollisionInfo()) then
						slot0.binder:emit(OreGameConfig.EVENT_ENEMY_COLLISION, {
							a = slot11,
							b = slot17
						})
					end

					slot6[slot10][slot16] = true
					slot6[slot16][slot10] = true
				end
			end
		end
	end
end

slot0.OnTimer = function(slot0, slot1)
	slot0:UpdateOreStatus()
	slot0:UpdateAkashiCollision()
	slot0:UpdateEnemyCollision()
end

return slot0
