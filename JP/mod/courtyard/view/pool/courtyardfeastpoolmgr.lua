local slot0_0
slot0_0 = class("CourtYardFeastPoolMgr", import(".CourtYardPoolMgr"))

slot0_0.GenPool = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_0.super.GenPool(slot0_1, slot1_1)

	for slot7, slot8_1 in ipairs({
		"chengbao_aixin",
		"chengbao_xinxin",
		"chengbao_yinfu",
		"chengbao_ZZZ"
	}) do
		table.insert(slot2, function (slot0_2)
			local slot1
			slot1 = ResourceMgr.Inst

			slot1:getAssetAsync("Effect/" .. slot8_1, "", typeof(Object), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				if slot0_1.exited then
					return
				end

				if slot0 then
					slot0_1.pools[slot8_1] = CourtYardEffectPool.New(slot1_1, slot0, 0, 3, CourtYardConst.FEAST_EFFECT_TIME)
				end

				slot0_2()
			end), true, true)
		end)
	end

	return slot2
end

return slot0_0
