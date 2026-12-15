local slot0, slot1_0
slot0 = class("RequestOldInstagramDataCommand", pm.SimpleCommand)
slot1_0 = 30

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot6, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(InstagramProxy)

	if slot3_1:IsReqOldInstagramData() then
		if slot2_1.callback then
			slot2_1.callback()
		end

		return
	end

	slot4 = slot3_1:GetOldInstagramIds()
	slot5 = {}
	slot6 = math.ceil(#slot4 / slot1_0)

	for slot10 = 1, slot6 do
		local slot11_1
		slot11_1 = {}

		for slot15 = 1 + (slot10 - 1) * slot1_0, slot10 * slot1_0 do
			table.insert(slot11_1, slot4[slot15])
		end

		table.insert(slot5, function (slot0)
			slot0_1:Send(slot11_1, slot0)
		end)
	end

	seriesAsync(slot5, function ()
		if slot2_1.callback then
			slot2_1.callback()
		end

		slot3_1:MarkOldInstagramData()
		slot0_1:sendNotification(GAME.REQ_OLD_INSTAGRAM_DATA_DONE)
	end)
end

slot0.Send = function(slot0, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = getProxy(InstagramProxy)
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11705, {
		id_list = slot1
	}, 11706, function (slot0)
		for slot4, slot5 in ipairs(slot0.ins_message_list) do
			slot3_1:AddInstagram(Instagram.New(slot5))
		end

		slot2_1()
	end)
end

return slot0
