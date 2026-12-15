local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("RecommendCommodity", import("model.vo.BaseVO"))
slot1_0 = 1
slot2_0 = 2
slot0_0.PRICE_TYPE_RMB = 1
slot0_0.PRICE_TYPE_RES = 2

slot3_0 = function(slot0)
	local slot1
	slot1 = nil

	if slot0 == slot1_0 then
		slot1 = Goods.TYPE_CHARGE
	elseif slot0 == slot2_0 then
		slot1 = Goods.TYPE_GIFT_PACKAGE
	end

	assert(slot1)

	return slot1
end

slot4_0 = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = {}

	if slot0 == slot1_0 then
		slot4 = slot2
	elseif slot0 == slot2_0 then
		slot4 = slot3
	end

	return ChargeConst.getBuyCount(slot4, slot1)
end

slot5_0 = function(slot0, slot1, slot2)
	if slot0 == slot1_0 then
		return 0
	elseif slot0 == slot2_0 then
		return ChargeConst.getGroupLimit(slot2, slot1 or 0)
	end
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot0.id
	slot0.commodity = slot0:GenCommodity(slot1.chargedList, slot1.normalList, slot1.normalGroupList)
end

slot0_0.GenCommodity = function(slot0, slot1, slot2, slot3)
	local slot4, slot6, slot7
	slot4 = slot0:getConfig("shop_type")
	slot6 = slot3_0(slot4)
	slot7 = Goods.Create({
		id = slot0:getConfig("shop_id")
	}, slot6)

	slot7:updateBuyCount(slot4_0(slot4, slot0:getConfig("shop_id"), slot1, slot2))

	if not slot7:isChargeType() then
		slot7:updateGroupCount(slot5_0(slot4, slot7:getConfig("group"), slot3))
	end

	return slot7
end

slot0_0.bindConfigTable = function(slot0)
	return pg.recommend_shop
end

slot0_0.GetName = function(slot0)
	return slot0.commodity:GetName() or ""
end

slot0_0.GetDesc = function(slot0)
	if slot0.commodity:isChargeType() then
		if slot0.commodity:isMonthCard() then
			return i18n("monthly_card_tip")
		else
			return slot0.commodity:getConfig("descrip")
		end
	else
		return slot0.commodity:getDropInfo():getConfig("display")
	end
end

slot0_0.GetDropList = function(slot0)
	if slot0.commodity:isChargeType() and slot0.commodity:isMonthCard() then
		return slot0.commodity:GetDropList()
	else
		return {}
	end
end

slot0_0.GetGem = function(slot0)
	if slot0.commodity:isChargeType() then
		return slot0.commodity:GetGemCnt()
	else
		return 0
	end
end

slot0_0.GetPrice = function(slot0)
	if slot0.commodity:isChargeType() then
		return slot0_0.PRICE_TYPE_RMB, slot0.commodity:getConfig("money")
	else
		return slot0_0.PRICE_TYPE_RES, slot0.commodity:GetPrice(), slot0.commodity:GetResType()
	end
end

slot0_0.GetIcon = function(slot0)
	local slot1
	slot1 = slot0:getConfig("pic")

	if slot1 and slot1 ~= "" then
		return slot1
	elseif slot0.commodity:isChargeType() then
		return "ChargeIcon/" .. slot0.commodity:getConfig("picture")
	else
		return slot0.commodity:getDropInfo():getIcon() or ""
	end
end

slot0_0.InTime = function(slot0)
	return pg.TimeMgr.GetInstance():inTime(slot0:getConfig("time"))
end

slot0_0.GetOrder = function(slot0)
	return slot0:getConfig("order")
end

slot0_0.CanPurchase = function(slot0_1)
	return slot0_1:InTime() and slot0_1.commodity:canPurchase() and slot0_1.commodity:inTime() and not (function (slot0)
		if slot0:isChargeType() then
			return false
		end

		return slot0_1.commodity:IsGroupLimit()
	end)(slot0_1.commodity)
end

slot0_0.CanShow = function(slot0)
	if slot0:IsMonthCard() then
		return true
	else
		return slot0:CanPurchase()
	end
end

slot0_0.IsMonthCard = function(slot0)
	return slot0.commodity:isChargeType() and slot0.commodity:isMonthCard()
end

slot0_0.IsMonthCardAndCantPurchase = function(slot0)
	local slot2
	if slot0:IsMonthCard() then
		slot2 = getProxy(PlayerProxy):getRawData():getCardById(VipCard.MONTH)

		if slot2 and slot2:GetLeftDay() > (slot0.commodity:getConfig("limit_arg") or 0) then
			return true, i18n("charge_menu_month_tip", slot2:GetLeftDay())
		else
			return false
		end
	end

	return false
end

slot0_0.GetRealCommodity = function(slot0)
	return slot0.commodity
end

return slot0_0
