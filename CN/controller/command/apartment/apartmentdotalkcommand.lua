slot0 = class("ApartmentDoTalkCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.talkId
	slot4_1 = slot2.callback
	slot5_1 = pg.dorm3d_dialogue_group[slot3_1].char_id
	slot6_1 = getProxy(ApartmentProxy)
	slot7_1 = slot6_1:getApartment(slot5_1)

	if slot7_1.talkDic[slot3_1] then
		existCall(slot4_1)
		slot0_1:sendNotification(GAME.APARTMENT_DO_TALK_DONE, {
			talkId = slot3_1
		})

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(28015, {
		dialog_id = slot3_1
	}, 28016, function (slot0)
		local slot2
		if slot0.result == 0 then
			if pg.dorm3d_recall.get_id_list_by_story_id[slot3_1] and not slot7_1.talkDic[slot3_1] then
				PlayerPrefs.SetInt("apartment_collection_recall", slot3_1)
			end

			slot6_1:ModifyApartment(slot5_1, function (slot0)
				slot0.talkDic[slot3_1] = true
			end)

			slot2 = PlayerConst.addTranDrop(slot0.drop_list)

			existCall(slot4_1, slot2)
			slot0_1:sendNotification(GAME.APARTMENT_DO_TALK_DONE, {
				talkId = slot3_1,
				awards = slot2
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
