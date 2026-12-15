local slot1, slot0_0
pg = pg or {}
slot0_0 = pg
slot1 = singletonClass("EffectMgr")
slot0_0.EffectMgr = slot1

slot1.Ctor = function(slot0_1)
	local slot1_1
	slot1_1 = ys.Battle.BattleResourceManager.GetInstance()
	slot0_1.effectCbMap = setmetatable({}, {
		__mode = "k"
	})

	slot0_1.commonEffectEvent = function(slot0)
		local slot1, slot2
		if slot0 == nil or IsNil(slot0) then
			return
		end

		slot1 = slot0_1.effectCbMap[slot0]

		if slot1 == nil then
			return
		end

		slot0_1.effectCbMap[slot0] = nil
		slot2 = slot1[2]

		if slot2 ~= nil then
			slot2(slot0)
		end

		if slot1[1] then
			slot1_1:DestroyOb(slot0)
		else
			slot0:SetActive(false)
		end
	end
end

slot1.ClearBattleEffectMap = function(slot0)
	slot0.effectCbMap = setmetatable({}, {
		__mode = "k"
	})
end

slot1.CommonEffectEvent = function(slot0, slot1)
	LuaHelper.SetParticleEndEvent(slot1, slot0.commonEffectEvent)
end

slot1.PlayBattleEffect = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot1.transform.localPosition = slot2

	slot1:SetActive(true)

	if slot5 then
		LuaHelper.SetParticleSpeed(slot1, 1 / Time.timeScale)
	end

	slot0.effectCbMap[slot1] = {
		slot3,
		slot4
	}
end

slot1.BattleUIEffect = function(slot0, slot1, slot2_1)
	assert(string.sub(slot1, -2, -1) == "UI", "UI效果不是以UI结尾，请检查")
	LoadAnyAsync("ui/" .. slot1, "", typeof(GameObject), function (slot0)
		local slot1
		slot1 = ys.Battle.BattleState.GetInstance()

		if slot1:GetState() ~= slot1.BATTLE_STATE_FIGHT then
			Destroy(slot0)

			return
		end

		LuaHelper.SetGOParentGO(slot0, slot0_0.UIMgr.GetInstance().UIMain, false)
		SetActive(slot0, true)
		slot2_1(slot0)
	end)
end

slot1.EndEffect = function(slot0, slot1)
	local slot2
	slot2 = slot0._effectMap[slot1]

	if slot2 ~= nil then
		slot2:GetComponent(typeof(ParticleSystem)):Stop()
	end
end
