local slot0_0
AppreciatePicConst = {}
slot0_0 = AppreciatePicConst
slot0_0.MAX_COUNT = 12
slot0_0.TYPE_GALLERY = 1
slot0_0.TYPE_MANGA = 2

slot0_0.filterExistGalleryPicIDList = function(slot0)
	local slot1, slot7
	slot1 = {}

	if slot0 and type(slot0) == "table" then
		for slot5, slot6 in ipairs(slot0) do
			slot7 = GalleryConst.GetGalleryPicPathByID(slot6)

			if slot7 and checkABExist(slot7) then
				table.insert(slot1, slot6)
			end
		end
	end

	return slot1
end

slot0_0.filterUnlockedGalleryPicIDList = function(slot0)
	return GalleryConst.filterUnlockedPicIDList(slot0)
end

slot0_0.filterExistMangaPicIDList = function(slot0)
	local slot1, slot7
	slot1 = {}

	if slot0 and type(slot0) == "table" then
		for slot5, slot6 in ipairs(slot0) do
			slot7 = MangaConst.GetMangaPicPathByID(slot6)

			if slot7 and checkABExist(slot7) then
				table.insert(slot1, slot6)
			end
		end
	end

	return slot1
end

slot0_0.getDefaultGalleryPicIDList = function()
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs({
		1001,
		1002,
		1003,
		1004,
		1005,
		1006,
		1007,
		1008,
		1009,
		1010,
		1011,
		1012
	}) do
		if pg.gallery_config[slot6] then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.getOldLoadingPicIDList = function()
	local slot0
	slot0 = {}

	for slot4, slot5 in ipairs(pg.gallery_config.all) do
		if slot5 > 1000 then
			table.insert(slot0, slot5)
		end
	end

	return slot0
end

slot0_0.createPicInfo = function(slot0, slot1)
	local slot2
	slot2 = {
		type = slot0,
		id = slot1
	}

	if slot0 == slot0_0.TYPE_GALLERY then
		slot2.path = GalleryConst.GetGalleryPicPathByID(slot1)
	elseif slot0 == slot0_0.TYPE_MANGA then
		slot2.path = MangaConst.GetMangaPicPathByID(slot1)
	end

	return slot2
end

slot0_0.getRandomLoadingPic = function()
	local slot0, slot3, slot4, slot5, slot6, slot7
	slot0 = getProxy(LoadingPicProxy)

	if not slot0 then
		return nil
	end

	if not slot0:getDiyModeOpenFlag() then
		return {
			type = slot0_0.TYPE_GALLERY,
			path = "loadingbg/bg_" .. math.random(1, slot0_0.MAX_COUNT)
		}
	end

	slot4 = AppreciatePicConst.filterExistMangaPicIDList(slot0:getMangaPicIDList())

	if #AppreciatePicConst.filterExistGalleryPicIDList(slot0_0.filterUnlockedGalleryPicIDList(slot0:getGalleryPicIDList())) + #slot4 == 0 then
		slot3 = slot0_0.filterUnlockedGalleryPicIDList(slot0_0.getDefaultGalleryPicIDList())
		slot4 = {}
	end

	slot5 = #slot3 + #slot4

	if slot5 == 0 then
		return {
			type = slot0_0.TYPE_GALLERY,
			path = "loadingbg/bg_" .. math.random(1, slot0_0.MAX_COUNT)
		}
	end

	slot6 = nil
	slot7 = math.random(1, slot5)

	return (slot7 > #slot3 or slot0_0.createPicInfo(slot0_0.TYPE_GALLERY, slot3[slot7])) and slot0_0.createPicInfo(slot0_0.TYPE_MANGA, slot4[slot7 - #slot3])
end

slot0_0.checkDownloadMissingPic = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot11
	slot1 = AppreciatePicConst.getDefaultGalleryPicIDList()
	slot2 = {}
	slot3 = {}
	slot4 = getProxy(LoadingPicProxy)

	if slot4 then
		slot2 = slot0_0.filterUnlockedGalleryPicIDList(slot4:getGalleryPicIDList())
		slot3 = slot4:getMangaPicIDList()
	end

	slot5 = {}

	for slot9, slot10 in ipairs(slot1) do
		slot11 = GalleryConst.GetGalleryPicPathByID(slot10)

		if slot11 then
			table.insert(slot5, slot11)
			table.insert(slot5, slot11 .. "_hx")
		end
	end

	for slot9, slot10 in ipairs(slot2) do
		slot11 = GalleryConst.GetGalleryPicPathByID(slot10)

		if slot11 then
			table.insert(slot5, slot11)
			table.insert(slot5, slot11 .. "_hx")
		end
	end

	for slot9, slot10 in ipairs(slot3) do
		slot11 = MangaConst.GetMangaPicPathByID(slot10)

		if slot11 then
			table.insert(slot5, slot11)
			table.insert(slot5, slot11 .. "_hx")
		end
	end

	if slot5 and #slot5 > 0 then
		DownloadConst.Download({
			isShowBox = false,
			fileList = slot5,
			finishFunc = slot0,
			onNo = function ()
			end,
			onClose = function ()
			end
		})
	elseif slot0 then
		slot0()
	end
end

slot0_0.isUsedPicInfo = function(slot0)
	local slot1
	slot1 = false

	if slot0.type == slot0_0.TYPE_GALLERY then
		slot1 = table.contains(getProxy(LoadingPicProxy):getGalleryPicIDList(true), slot0.id)
	elseif slot0.type == slot0_0.TYPE_MANGA then
		slot1 = table.contains(getProxy(LoadingPicProxy):getMangaPicIDList(true), slot0.id)
	end

	return slot1
end

slot0_0.isNewPicInfo = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_0.getGalleryConfigNewIDList()
	slot2 = slot0_0.getMangaConfigNewIDList()

	if slot0.type == slot0_0.TYPE_GALLERY then
		slot4 = getProxy(LoadingPicProxy):isGalleryDropNew(slot0.id)

		if not table.contains(slot1, slot0.id) and not slot4 then
			return false
		end
	elseif slot0.type == slot0_0.TYPE_MANGA and not table.contains(slot2, slot0.id) then
		return false
	end

	slot3 = getProxy(LoadingPicProxy):getGalleryNewPicOpenList(true)
	slot4 = getProxy(LoadingPicProxy):getMangaNewPicOpenList(true)

	if slot0.type == slot0_0.TYPE_GALLERY then
		if table.contains(slot3, slot0.id) then
			return false
		end
	elseif slot0.type == slot0_0.TYPE_MANGA and table.contains(slot4, slot0.id) then
		return false
	end

	return true
end

slot0_0.isPicInfoLiked = function(slot0)
	local slot1
	slot1 = false

	if slot0.type == slot0_0.TYPE_GALLERY then
		slot1 = GalleryConst.isGalleryLikeByID(slot0.id)
	elseif slot0.type == slot0_0.TYPE_MANGA then
		slot1 = MangaConst.isMangaLikeByID(slot0.id)
	end

	return slot1
end

slot0_0.getGalleryConfigNewIDList = function()
	local slot0
	slot0 = pg.gameset.new_gallery_id_list.description

	if slot0 == nil or type(slot0) ~= "table" then
		slot0 = {}
	end

	return slot0
end

slot0_0.getMangaConfigNewIDList = function()
	local slot0
	slot0 = pg.gameset.new_manga_id_list.description

	if slot0 == nil or type(slot0) ~= "table" then
		slot0 = {}
	end

	return slot0
end

return slot0_0
