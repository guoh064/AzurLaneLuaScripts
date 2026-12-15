slot0 = class("SupplyShopBuilding", import(".NavalAcademyBuilding"))

slot0.GetGameObjectName = function(slot0)
	return "supplyShop"
end

slot0.GetTitle = function(slot0)
	return i18n("school_title_shangdian")
end

slot0.OnClick = function(slot0)
	slot0:emit(NavalAcademyMediator.ON_OPEN_SUPPLYSHOP)
end

slot0.IsTip = function(slot0)
	local slot2, slot3
	slot1 = getProxy(ShopsProxy)
	slot3 = slot1
	slot2 = slot1.getShopStreet(slot3)

	return slot2 and slot2:isUpdateGoods()
end

return slot0
