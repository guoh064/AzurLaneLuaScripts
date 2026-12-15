slot0 = class("MetaPTDataRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot6, slot2_1, slot4_1
	slot2_1 = getProxy(MetaCharacterProxy)
	slot4_1 = {}

	if slot1:getBody().isAll then
		for slot10, slot11 in ipairs(slot2_1:getMetaProgressVOList()) do
			if slot11:isPtType() and (slot11:isInAct() or slot11:isInArchive()) then
				table.insert(slot4_1, slot11.id)
			end
		end
	end

	print("34001 meta pt request:", table.concat(slot4_1, ","))

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(34001, {
		group_id = slot4_1
	}, 34002, function (slot0)
		print("34002 meta pt request done:", #slot4_1)
		slot2_1:setAllProgressPTData(slot0.meta_ship_list)
	end)
end

return slot0
