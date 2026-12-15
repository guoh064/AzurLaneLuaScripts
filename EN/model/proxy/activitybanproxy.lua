local slot0_0
slot0_0 = class("ActivityBanProxy", import(".NetProxy"))
slot0_0.TYPE = {
	SCENE = 1
}

slot0_0.register = function(slot0_1)
	slot0_1:on(11039, function (slot0)
		if slot0.result == 0 then
			slot0_1:SetData(slot0.ban_list)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0_0.SetData = function(slot0, slot1)
	local slot7, slot8, slot9
	slot0.banList = {}
	slot0.banMediatorDic = {}

	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.banList, slot6)

		slot7 = pg.activity_ban[slot6]

		if slot7.type == slot0_0.TYPE.SCENE then
			slot8 = slot7.mediator
			slot9 = type(slot7.data) == "table" and slot7.data or {}

			if not slot0.banMediatorDic[slot8] then
				slot0.banMediatorDic[slot8] = {}
			end

			table.insert(slot0.banMediatorDic[slot8], slot9)
		end
	end
end

slot0_0.GetBanMediatorDic = function(slot0)
	return slot0.banMediatorDic or {}
end

slot0_0.GetBanList = function(slot0)
	return slot0.banList or {}
end

slot0_0.IsBan = function(slot0)
	return table.contains(getProxy(ActivityBanProxy):GetBanList(), slot0)
end

return slot0_0
