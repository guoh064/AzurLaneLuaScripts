local slot0_0
GalleryConst = {}
slot0_0 = GalleryConst
slot0_0.Version = 3
slot0_0.AutoScrollIndex = 41
slot0_0.NewCount = 15
slot0_0.Sort_Order_Up = 0
slot0_0.Sort_Order_Down = 1
slot0_0.Filte_Normal_Value = 0
slot0_0.Filte_Like_Value = 1
slot0_0.Filte_Set_Normal_Value = 0
slot0_0.Filte_Set_Value = 1
slot0_0.CARD_PATH_PREFIX = "gallerypic/"
slot0_0.PIC_PATH_PREFIX = "gallerypic/"
slot0_0.DROP_ICON_PATH = "Props/guochangtu"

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

slot0_0.GainBy = {
	Default = 1,
	Drop = 2
}
slot0_0.LockType = {
	Hide = 1,
	Lock = 2
}

slot0_0.isUnlocked = function(slot0)
	local slot1
	slot1 = pg.gallery_config[slot0]

	if not slot1 then
		return false
	end

	if slot1.gain_by == slot0_0.GainBy.Default then
		return true
	end

	return getProxy(AppreciateProxy):isPicUnlockedByID(slot0)
end

slot0_0.isHidden = function(slot0)
	local slot1
	slot1 = pg.gallery_config[slot0]

	if not slot1 then
		return true
	end

	return not slot0_0.isUnlocked(slot0) and slot1.lock_type == slot0_0.LockType.Hide
end

slot0_0.isLocked = function(slot0)
	local slot1
	slot1 = pg.gallery_config[slot0]

	if not slot1 then
		return false
	end

	return not slot0_0.isUnlocked(slot0) and slot1.lock_type == slot0_0.LockType.Lock
end

slot0_0.getName = function(slot0)
	local slot1
	slot1 = pg.gallery_config[slot0]

	return slot1 and slot1.name or ""
end

slot0_0.getLockTip = function(slot0)
	local slot1
	slot1 = pg.gallery_config[slot0]

	return slot1 and slot1.illustrate or ""
end

slot0_0.filterUnlockedPicIDList = function(slot0)
	local slot1
	slot1 = {}

	if slot0 and type(slot0) == "table" then
		for slot5, slot6 in ipairs(slot0) do
			if slot0_0.isUnlocked(slot6) then
				table.insert(slot1, slot6)
			end
		end
	end

	return slot1
end

slot0_0.UpdateCardLockState = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0_0.isLocked(slot1)
	slot4 = slot0:Find(slot2)

	if IsNil(slot4) then
		return
	end

	setActive(slot4, slot3)

	if not slot3 then
		return
	end

	slot5 = slot4:Find("TextUnlockTip")

	if not IsNil(slot5) then
		setText(slot5, slot0_0.getName(slot1))
	end
end

slot0_0.CheckLockTip = function(slot0)
	local slot1
	if not slot0_0.isLocked(slot0) then
		return false
	end

	slot1 = slot0_0.getLockTip(slot0)

	if noEmptyStr(slot1) then
		pg.TipsMgr.GetInstance():ShowTips(slot1)
	end

	return true
end

return slot0_0
