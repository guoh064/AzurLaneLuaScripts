local slot1_0, slot2_0
ys = ys or {}
slot1_0 = singletonClass("BattleHPBarManager")
ys.Battle.BattleHPBarManager = slot1_0
slot1_0.__name = "BattleHPBarManager"
slot1_0.ROOT_NAME = "HPBarContainer"
slot1_0.HP_BAR_FRIENDLY = "heroBlood"
slot1_0.HP_BAR_FOE = "enemyBlood"
slot1_0.ORIGIN_BAR_WIDTH = {
	heroBlood = 70,
	enemyBlood = 154
}
slot1_0.ORIGIN_PROGRESS_WIDTH = {
	heroBlood = 66,
	enemyBlood = 153
}

slot1_0.Ctor = function(slot0)
end

slot1_0.Init = function(slot0, slot1, slot2)
	slot0._allPool = {}
	slot0._ob2Pool = {}
	slot0._allPool[slot1_0.HP_BAR_FRIENDLY] = slot1_0.generateTempPool(slot1_0.HP_BAR_FRIENDLY, slot2, slot1, 3, 10)
	slot0._allPool[slot1_0.HP_BAR_FOE] = slot1_0.generateTempPool(slot1_0.HP_BAR_FOE, slot2, slot1, 8, 10)
end

slot1_0.InitialPoolRoot = function(slot0, slot1)
	slot0._allPool[slot1_0.HP_BAR_FRIENDLY]:ResetParent(slot1)
	slot0._allPool[slot1_0.HP_BAR_FOE]:ResetParent(slot1)
end

slot1_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._allPool) do
		slot5:Dispose()
	end

	slot0._ob2Pool = {}
	slot0._allPool = {}
end

slot1_0.GetHPBar = function(slot0, slot1)
	local slot3, slot4, slot6, slot7, slot8
	slot2 = slot0._allPool[slot1]
	slot3 = slot2:GetObject()
	slot0._ob2Pool[slot3] = slot2
	slot4 = slot3.transform
	slot4:Find("blood"):GetComponent(typeof(Image)).fillAmount = 1
	slot6 = slot4:Find("type")

	if slot6 then
		SetActive(slot6, false)
	end

	slot7 = slot4:Find("torpedoIcons")

	if slot7 then
		SetActive(slot7, false)
	end

	slot8 = slot4:Find("biasBar")

	if slot8 then
		SetActive(slot8, false)
	end

	return slot3
end

slot1_0.DestroyObj = function(slot0, slot1)
	local slot2
	if slot1 == nil then
		return
	end

	slot2 = slot0._ob2Pool[slot1]

	if slot2 then
		slot2:Recycle(slot1)
	else
		Object.Destroy(slot1)
	end
end

slot2_0 = Vector3(0, 10000, 0)

slot1_0.HideBullet = function(slot0)
	slot0.transform.position = slot2_0
end

slot1_0.generateTempPool = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot7
	slot6 = slot2.transform:Find(slot0).gameObject
	slot6.transform.position = slot2_0

	slot6:SetActive(true)

	slot7 = pg.Pool.New(slot1, slot6, slot3, slot4, true, true)

	slot7:SetRecycleFuncs(slot1_0.HideBullet)
	slot7:InitSize()

	return slot7
end
