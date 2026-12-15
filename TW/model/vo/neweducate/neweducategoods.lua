local slot0_0
slot0_0 = class("NewEducateGoods", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	ATTR = 2,
	RES = 3,
	UP_ENTRY = 5,
	BENEFIT = 1,
	CHOOSE = 4
}
slot0_0.COST_TYPE = {
	GOLD = 1
}
slot0_0.COST_TYPE_2_RES_TYPE = {
	[slot0_0.COST_TYPE.GOLD] = NewEducateChar.RES_TYPE.MONEY
}

slot0_0.bindConfigTable = function(slot0)
	return pg.child2_shop
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.id = slot1
	slot0.configId = slot0.id
	slot0.buyCnt = slot2 or 0
end

slot0_0.IsLimitTime = function(slot0)
	return slot0:getConfig("is_refresh") == 1
end

slot0_0.GetLimitCnt = function(slot0)
	return slot0:getConfig("limit_num")
end

slot0_0.IsLimitCnt = function(slot0)
	return slot0:GetLimitCnt() ~= -1
end

slot0_0.GetRemainCnt = function(slot0)
	local slot1
	slot1 = slot0:IsLimitCnt() and slot0:GetLimitCnt() - slot0.buyCnt

	return slot1 or 9999
end

slot0_0.GetCostCondition = function(slot0)
	local slot2
	slot2 = getProxy(NewEducateProxy):GetCurChar():GetResIdByType(slot0_0.COST_TYPE_2_RES_TYPE[slot0:getConfig("resource_type")])

	return {
		operator = ">=",
		type = NewEducateConst.DROP_TYPE.RES,
		id = slot2,
		number = slot0:getConfig("resource_num")
	}
end

slot0_0.GetCostWithBenefit = function(slot0, slot1)
	local slot2, slot3
	slot2 = Clone(slot0:GetCostCondition())

	if slot1[slot2.type] then
		slot3 = slot1[slot2.type][slot2.id]

		if slot3 then
			slot2.number = NewEducateHelper.GetBenefitValue(slot2.number, slot3)
		end
	end

	return slot2
end

slot0_0.AddBuyCnt = function(slot0, slot1)
	slot0.buyCnt = slot0.buyCnt + slot1
end

slot0_0.IsBenefitType = function(slot0)
	return slot0:getConfig("goods_type") == slot0_0.TYPE.BENEFIT
end

slot0_0.IsResType = function(slot0)
	return slot0:getConfig("goods_type") == slot0_0.TYPE.RES
end

return slot0_0
