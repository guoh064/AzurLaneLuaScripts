local slot0_0, slot1_0
slot0_0 = class("IslandDressWearMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxForDressWear"
end

slot1_0 = {
	"white",
	"blue",
	"purple",
	"golden"
}

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot0_0.super.OnLoaded(slot0_1)

	slot1 = slot0_1._tf
	slot1 = slot1:Find("dress_container/dress")
	slot0_1.dressRect = slot1:GetComponent("LScrollRect")

	slot0_1.dressRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnDressUpdateItem(slot0, slot1)
	end
end

slot0_0.OnShow = function(slot0)
	local slot1
	slot0_0.super.OnShow(slot0)

	slot1 = slot0.settings

	slot0.dressRect:SetTotalCount(#slot0.settings.needconfirmDressList, 0)
end

slot0_0.OnDressUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot2.transform
	slot4 = slot0.settings.needconfirmDressList[slot1 + 1]
	slot5 = pg.island_dress_template[slot4.dress_id]

	if slot5.icon ~= "" then
		GetImageSpriteFromAtlasAsync(string.format("island/IslandDressIcon/%s", slot5.icon), "", slot3:Find("icon"))
	end

	if slot5.quality ~= 0 then
		GetImageSpriteFromAtlasAsync(string.format("island/IslandDressIcon/%s", slot1_0[slot5.quality]), "", slot3:Find("frame"))
	end

	GetImageSpriteFromAtlasAsync("island/IslandShipIcon/" .. IslandShip.StaticGetPrefab(slot4.ship_id), "", slot3:Find("shipHold/ship_icon"))
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	ClearLScrollrect(slot0.dressRect)
end

return slot0_0
