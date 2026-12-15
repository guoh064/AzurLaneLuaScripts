local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleRangeWave = class("BattleRangeWave", slot0.Battle.BattleWaveInfo)
slot0.Battle.BattleRangeWave.__name = "BattleRangeWave"
slot1_0 = slot0.Battle.BattleRangeWave

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.SetWaveData = function(slot0, slot1)
	slot1_0.super.SetWaveData(slot0, slot1)

	slot0._pos = Vector3(slot0._param.rect[1], 0, slot0._param.rect[2])
	slot0._width = slot0._param.rect[3]
	slot0._height = slot0._param.rect[4]
	slot0._lifeTime = 99999
end

slot1_0.DoWave = function(slot0_1)
	slot1_0.super.DoWave(slot0_1)
	slot0_1._spawnFunc(slot0_1._pos, slot0_1._width, slot0_1._height, slot0_1._lifeTime, function (slot0, slot1)
		for slot5, slot6 in ipairs(slot0) do
			if slot6.IFF ~= slot1:GetCldData().IFF then
				slot1:SetActiveFlag(false)
				slot0_1:doPass()

				break
			end
		end
	end)
end
