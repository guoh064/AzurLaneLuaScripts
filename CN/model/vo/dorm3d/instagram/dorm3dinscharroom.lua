local slot0_0
slot0_0 = class("Dorm3dInsCharRoom", import(".Dorm3dInsRoom"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.groupId = slot0:GetConfig("character")[1]
	slot0.isCare = getProxy(Dorm3dChatProxy):GetChatCare(slot0.groupId) == 1
end

slot0_0.GetName = function(slot0)
	return ShipGroup.getDefaultShipNameByGroupID(slot0.groupId)
end

slot0_0.GetFurnitureNum = function(slot0)
	local slot1
	slot1 = getProxy(ApartmentProxy):getRoom(slot0.id)

	if not slot1 then
		return 0
	end

	return #_.keys(slot1:GetFurnitures())
end

slot0_0.GetGiftNum = function(slot0)
	local slot2_1
	slot2_1 = getProxy(ApartmentProxy)

	return _.reduce(pg.dorm3d_gift.get_id_list_by_ship_group_id[slot0.groupId], 0, function (slot0, slot1)
		return slot0 + slot2_1:GetGiftShopCount(slot1)
	end)
end

slot0_0.GetLastVisit = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(ApartmentProxy):getApartment(slot0.groupId)
	slot2 = slot1 and slot1.visitTime
	slot2 = slot2 or 0

	if slot2 == 0 then
		return i18n("dorm3d_privatechat_no_visit_time")
	end

	slot3 = math.floor((pg.TimeMgr.GetInstance():GetServerTime() - slot2) / 86400)

	return slot3 == 0 and i18n("dorm3d_privatechat_visit_time_now") or i18n("dorm3d_privatechat_visit_time", slot3)
end

slot0_0.GetFavorLevel = function(slot0)
	local slot1
	slot1 = getProxy(ApartmentProxy):getApartment(slot0.groupId)

	return slot1 and slot1.level or 0
end

slot0_0.GetCard = function(slot0)
	return string.format("dorm3dselect/apartment_skin_%d", Apartment.New({
		ship_group = slot0.groupId
	}):GetSkinModelID(slot0:GetConfig("tag")))
end

slot0_0.IsCare = function(slot0)
	return slot0.isCare
end

slot0_0.SetCare = function(slot0, slot1)
	slot0.isCare = slot1 == 1

	getProxy(Dorm3dChatProxy):SetChatCare(slot0.groupId, slot1)
end

slot0_0.ShouldTip = function(slot0)
	if not slot0:IsDownloaded() then
		return false
	end

	return getProxy(Dorm3dInsProxy):AnyInstagramShouldTip(slot0.groupId) or getProxy(Dorm3dInsProxy):ShoudTipPhoneById(slot0.groupId) or getProxy(Dorm3dChatProxy):ShouldShowShipTip(slot0.groupId)
end

slot0_0.GetInsContent = function(slot0)
	if slot0:IsDownloaded() and getProxy(Dorm3dInsProxy):AnyInstagramShouldTip(slot0.groupId) then
		return true, i18n("dorm3d_privatechat_new_topics", slot0:GetConfig("room"))
	else
		return false, i18n("dorm3d_privatechat_nonew_topics")
	end
end

slot0_0.GetPhoneContent = function(slot0)
	if slot0:IsDownloaded() and getProxy(Dorm3dInsProxy):ShoudTipPhoneById(slot0.groupId) then
		return true, i18n("dorm3d_privatechat_new_calls")
	else
		return false, i18n("dorm3d_privatechat_nonew_calls")
	end
end

slot0_0.GetChatContent = function(slot0)
	if slot0:IsDownloaded() and getProxy(Dorm3dChatProxy):ShouldShowShipTip(slot0.groupId) then
		return true, i18n("dorm3d_privatechat_nonew_messages")
	else
		return false, i18n("dorm3d_privatechat_new_messages")
	end
end

return slot0_0
