local slot0_0
MangaConst = {}
slot0_0 = MangaConst
slot0_0.Version = 0
slot0_0.NewCount = 0

slot0_0.setVersionAndNewCount = function()
	local slot0, slot2, slot8
	slot0 = #pg.cartoon.all
	slot0_0.Version = pg.cartoon[pg.cartoon.all[slot0]].mark
	slot2 = 0

	for slot6 = slot0, 1, -1 do
		slot8 = pg.cartoon[pg.cartoon.all[slot6]].mark

		if slot8 == slot0_0.Version then
			slot2 = slot2 + 1
		elseif slot8 < slot0_0.Version then
			break
		end
	end

	slot0_0.NewCount = slot2
end

slot0_0.MANGA_PATH_PREFIX = "mangapic/"
slot0_0.SET_MANGA_LIKE = 0
slot0_0.CANCEL_MANGA_LIKE = 1

slot0_0.isMangaEverReadByID = function(slot0)
	return table.contains(getProxy(AppreciateProxy):getMangaReadIDList(), slot0)
end

slot0_0.isMangaNewByID = function(slot0)
	local slot1
	slot1 = pg.cartoon[slot0]

	assert(slot1, "Manga info is null, ID:" .. tostring(slot0))

	return slot0_0.Version <= slot1.mark
end

slot0_0.isMangaLikeByID = function(slot0)
	return table.contains(getProxy(AppreciateProxy):getMangaLikeIDList(), slot0)
end

slot0_0.GetMangaPicPathByID = function(slot0)
	local slot1
	slot1 = pg.cartoon[slot0]

	if not slot1 then
		return nil
	end

	return slot0_0.MANGA_PATH_PREFIX .. slot1.resource
end

return slot0_0
