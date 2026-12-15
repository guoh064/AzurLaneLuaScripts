local slot0_0
slot0_0 = class("IslandMainTechnologyBtn", import(".IslandMainBaseBtn"))
slot0_0.STATUS = {
	NORMAL = 3,
	STUDYING = 1,
	UNLOCK = 2
}
slot0_0.STATUS2ICON = {
	[slot0_0.STATUS.STUDYING] = "technology_studying",
	[slot0_0.STATUS.UNLOCK] = "technology_unlock",
	[slot0_0.STATUS.NORMAL] = "technology"
}

slot0_0.Init = function(slot0_1)
	slot0_1._tf.name = slot0_1.config.btn_name

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:OnClick()
	end, SFX_PANEL)
end

slot0_0.Flush = function(slot0)
	slot0_0.super.Flush(slot0)
	slot0:StatusCheck()
end

slot0_0.StatusCheck = function(slot0)
	local slot1
	slot1 = slot0:GetStatus()

	if not slot0.status or slot0.status ~= slot1 then
		slot0.status = slot1

		LoadImageSpriteAtlasAsync("island/islandbtnicon", slot0_0.STATUS2ICON[slot0.status], slot0.iconTF, true)
	end
end

slot0_0.GetStatus = function(slot0)
	local slot1, slot2, slot3, slot10
	slot1 = getProxy(IslandProxy):GetIsland()
	slot2 = slot1:GetTechnologyAgency()
	slot3 = slot1:GetBuildingAgency():GetBuilding(IslandTechnologyAgency.PLACE_ID)

	for slot8, slot9 in ipairs(IslandTechnologyAgency.GetSlotIds()) do
		slot10 = slot3:GetDelegationSlotData(slot9)

		if slot10 and slot10:GetSlotRoleData() then
			return slot0_0.STATUS.STUDYING
		end
	end

	for slot8, slot9 in pairs(slot2:GetTechnologys()) do
		if slot9:IsUnlock() and slot9:GetFinishedCnt() <= 0 then
			return slot0_0.STATUS.UNLOCK
		end
	end

	return slot0_0.STATUS.NORMAL
end

return slot0_0
