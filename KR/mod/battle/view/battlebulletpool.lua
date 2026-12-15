ys = ys or {}
slot1 = singletonClass("BattleBulletPool")
ys.Battle.BattleBulletPool = slot1
slot1.__name = "BattleBulletPool"

slot1.Ctor = function(slot0)
end

slot1.Init = function(slot0)
	slot0._bulletResCache = {}
end

slot1.InstantiateBullet = function(slot0_1, slot1_1, slot2_1)
	if slot0_1._bulletResCache[slot1_1] ~= nil then
		slot2_1(slot0_1._bulletResCache[slot1_1])
	else
		ResourceMgr.Inst:getAssetAsync("Item/" .. slot1_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			assert(slot0, "子弹资源加载失败：" .. slot1_1)
			slot2_1(slot0)

			slot0_1._bulletResCache[slot1_1] = slot0
		end), true, true)
	end
end

slot1.Clear = function(slot0)
	slot0._bulletResCache = nil
end
