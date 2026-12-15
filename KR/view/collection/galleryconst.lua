local slot0_0
GalleryConst = {}
slot0_0 = GalleryConst
slot0_0.Version = 3
slot0_0.AutoScrollIndex = 41
slot0_0.NewCount = 15
slot0_0.CardStates = {
	Unlocked = 1
}
slot0_0.Sort_Order_Up = 0
slot0_0.Sort_Order_Down = 1
slot0_0.Filte_Normal_Value = 0
slot0_0.Filte_Like_Value = 1
slot0_0.Filte_Set_Normal_Value = 0
slot0_0.Filte_Set_Value = 1
slot0_0.CARD_PATH_PREFIX = "gallerypic/"
slot0_0.PIC_PATH_PREFIX = "gallerypic/"

slot0_0.GetGalleryPicPathByID = function(slot0)
	local slot1
	slot1 = pg.gallery_config[slot0]

	if not slot1 then
		return nil
	end

	return slot0_0.PIC_PATH_PREFIX .. slot1.illustration
end

slot0_0.GetGalleryPreviewPicPathByID = function(slot0)
	local slot1
	slot1 = pg.gallery_config[slot0]

	if not slot1 then
		return nil
	end

	return slot0_0.CARD_PATH_PREFIX .. (slot1.illustration .. "_t")
end

slot0_0.isGalleryLikeByID = function(slot0)
	return table.contains(getProxy(AppreciateProxy):getGalleryLikeIDList(), slot0)
end

return slot0_0
