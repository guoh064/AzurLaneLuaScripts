slot0 = class("IslandSaveAgoraCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot8, slot9, slot12, slot6_1, slot7_1, slot11_1
	slot2 = slot1:getBody()
	slot6_1 = getProxy(IslandProxy)
	slot6_1 = slot6_1:GetIsland()
	slot7_1 = slot6_1:GetAgoraAgency()
	slot8 = AgoraCalc.EncodeLayer(slot2.floorList)
	slot9 = AgoraCalc.EncodeLayer(slot2.tileList)
	slot11_1 = {
		placed_list = AgoraCalc.EncodePlaced(slot2.list),
		floor_data = slot8,
		tile_data = slot9
	}
	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(21307, {
		update_data = slot11_1
	}, 21308, function (slot0)
		if slot0.result == 0 then
			slot7_1:UpdatePlacedData(slot11_1, true)
			slot6_1:GetInteractSyncAgency():RebuildAgoraSlotMeta()
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_agora_save_success"))
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandAgoraSave())
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
