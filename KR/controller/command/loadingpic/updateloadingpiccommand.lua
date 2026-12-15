slot0 = class("UpdateLoadingPicCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()

	if slot2.diyModeOpenFlag == nil then
		slot3_1 = slot2.loading_pic_open_flag
	end

	slot4_1 = slot2.galleryPicIDList
	slot4_1 = slot4_1 or slot2.loading_pic_id_list_1
	slot5_1 = slot2.mangaPicIDList
	slot5_1 = slot5_1 or slot2.loading_pic_id_list_2
	slot6_1 = slot2.callback
	slot7_1 = getProxy(LoadingPicProxy)

	if slot3_1 == nil then
		slot3_1 = slot7_1:getDiyModeOpenFlag()
	end

	if slot4_1 == nil then
		slot4_1 = slot7_1:getGalleryPicIDList()
	end

	if slot5_1 == nil then
		slot5_1 = slot7_1:getMangaPicIDList()
	end

	if AppreciatePicConst.MAX_COUNT < #slot4_1 + #slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("loading_pic_max"))

		return
	end

	slot3_1 = slot3_1 == true and 1 or 0
	slot8_1 = {
		loading_pic_open_flag = slot3_1,
		loading_pic_id_list_1 = slot4_1,
		loading_pic_id_list_2 = slot5_1
	}

	pg.ConnectionMgr.GetInstance():Send(11034, slot8_1, 11035, function (slot0)
		if slot0.result == 0 then
			slot7_1:updateDiyModeOpenFlag(slot3_1)
			slot7_1:updateGalleryPicIDList(slot4_1)
			slot7_1:updateMangaPicIDList(slot5_1)
			pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC_DONE, slot8_1)

			if slot6_1 then
				slot6_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
