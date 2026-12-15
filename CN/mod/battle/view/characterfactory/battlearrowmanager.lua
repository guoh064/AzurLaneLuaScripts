local slot1_0, slot2_0
ys = ys or {}
slot1_0 = singletonClass("BattleArrowManager")
ys.Battle.BattleArrowManager = slot1_0
slot1_0.__name = "BattleArrowManager"
slot1_0.ROOT_NAME = "EnemyArrowContainer"
slot1_0.ARROW_NAME = "EnemyArrow"

slot1_0.Ctor = function(slot0)
end

slot2_0 = Vector3(0, 10000, 0)

slot1_0.HideBullet = function(slot0)
	slot0.transform.position = slot2_0
end

slot1_0.Init = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:Find(slot1_0.ARROW_NAME).gameObject
	slot2.transform.position = slot2_0

	slot2:SetActive(true)

	slot3 = pg.Pool.New(slot1, slot2, 5, 10, true, true)

	slot3:SetRecycleFuncs(slot1_0.HideBullet)
	slot3:InitSize()

	slot0._arrowPool = slot3
end

slot1_0.Clear = function(slot0)
	slot0._arrowPool:Dispose()
end

slot1_0.GetArrow = function(slot0)
	return slot0._arrowPool:GetObject()
end

slot1_0.DestroyObj = function(slot0, slot1)
	if slot1 == nil then
		return
	end

	slot0._arrowPool:Recycle(slot1)
end
