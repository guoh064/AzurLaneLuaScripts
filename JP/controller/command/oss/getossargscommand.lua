slot0 = class("GetOSSArgsCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3, slot5, slot4_1
	slot2 = slot1:getBody()
	slot3 = slot2.mode
	slot4_1 = slot2.callback

	if slot3 == 1 then
		slot4_1({
			OSS_ENDPOINT,
			OSS_STS_URL
		}, 0)
	elseif slot3 == 2 then
		slot5 = pg.ConnectionMgr.GetInstance()

		slot5:Send(19103, {
			typ = 0
		}, 19104, function (slot0)
			if slot0.result == 0 then
				slot4_1({
					OSS_ENDPOINT,
					slot0.access_id,
					slot0.access_secret,
					slot0.security_token
				}, slot0.expire_time)
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end
end

return slot0
