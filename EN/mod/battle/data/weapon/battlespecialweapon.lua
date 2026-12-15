local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleSpecialWeapon", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleSpecialWeapon = slot1_0
slot1_0.__name = "BattleSpecialWeapon"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.CheckPreCast = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0._dataProxy:GetSeqCenter()
	slot2 = slot0._tmpData.bullet_ID[1]

	if not slot2 then
		slot0._castInfo = {
			weapon = slot0
		}

		return true
	end

	slot3 = slot1:NewSeq("precast")
	slot4 = slot0_0.Battle.NodeData.New(slot0._host, {
		weapon = slot0
	}, slot3)

	pg.NodeMgr.GetInstance():GenNode(slot4, pg.BattleNodesCfg[slot2], slot3)

	slot5 = slot4:GetData()

	if slot5.targets[1] == nil then
		return false
	end

	slot0._castInfo = slot5

	return true
end

slot1_0.Fire = function(slot0_1)
	local slot2, slot4, slot5
	assert(slot0_1._castInfo ~= nil, "需要指定施法信息，有特殊需求可默认指定为{ weapon = self }")

	slot2 = slot0_1._tmpData.bullet_ID[1]
	slot4 = slot0_1._dataProxy:GetSeqCenter():NewSeq("cast")
	slot5 = slot0_0.Battle.NodeData.New(slot0_1._host, slot0_1._castInfo, slot4)

	pg.NodeMgr.GetInstance():GenNode(slot5, pg.BattleNodesCfg[slot0_1._tmpData.barrage_ID[1]], slot4)
	slot0_1._host:SetCurNodeList(slot5:GetAllSeq())

	slot0_1._currentState = slot0_1.STATE_ATTACK
	slot0_1._castInfo = nil

	slot0_1:CheckAndShake()
	slot4:Add(slot0_0.Battle.CallbackNode.New(function ()
		slot0_1:EnterCoolDown()
	end))

	return true
end
