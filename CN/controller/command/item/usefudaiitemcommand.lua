slot0 = class("UseFudaiItemCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.count
	slot5_1 = slot2.callback

	if slot4_1 == 0 then
		return
	end

	slot6_1 = getProxy(BagProxy)
	slot7_1 = slot6_1:getItemById(slot3_1)

	if slot7_1.count < slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(15002, {
		id = slot3_1,
		count = slot4_1
	}, 15003, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = {}

			slot6_1:removeItemById(slot3_1, slot4_1)
			assert(slot7_1:getConfig("usage") == ItemUsage.DROP or slot7_1:getConfig("usage") == ItemUsage.DROP_TEMPLATE or slot7_1:getConfig("usage") == ItemUsage.RANDOM_SKIN, "未处理类型")
			existCall(slot5_1, PlayerConst.addTranDrop(slot0.drop_list))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
			existCall(slot5_1)
		end
	end)
end

return slot0
