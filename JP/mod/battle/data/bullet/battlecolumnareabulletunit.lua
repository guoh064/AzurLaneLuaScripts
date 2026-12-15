local slot1, slot2, slot3, slot4, slot5, slot7, slot8, slot0_0, slot6_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleBulletEvent
slot2 = slot0_0.Battle.BattleFormulas
slot3 = Vector3.up
slot4 = slot0_0.Battle.BattleVariable
slot5 = slot0_0.Battle.BattleConfig
slot6_0 = slot0_0.Battle.BattleConst
slot7 = slot0_0.Battle.BattleTargetChoise
slot8 = class("BattleColumnAreaBulletUnit", slot0_0.Battle.BattleAreaBulletUnit)
slot8.__name = "BattleColumnAreaBulletUnit"
slot0_0.Battle.BattleColumnAreaBulletUnit = slot8
slot8.AreaType = slot6_0.AreaType.COLUMN

slot8.InitCldComponent = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetTemplate().cld_box
	slot2 = slot0:GetTemplate().cld_offset
	slot0._cldComponent = slot0_0.Battle.BattleColumnCldComponent.New(slot1[1], slot1[3])

	slot0._cldComponent:SetCldData({
		type = slot6_0.CldType.AOE,
		UID = slot0:GetUniqueID(),
		IFF = slot0:GetIFF()
	})
end

slot8.GetBoxSize = function(slot0)
	slot1 = slot0._cldComponent:GetCldBoxSize()

	return Vector3(slot1.range, slot1.range, slot1.tickness)
end
