slot0 = class("ChargeFailedCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4, slot5
	slot2 = slot1:getBody()
	slot3 = slot2.payId
	slot4 = slot2.code

	if not slot3 then
		return
	end

	if not slot4 or type(slot4) ~= "number" then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11510, {
		pay_id = tostring(slot3),
		code = math.abs(slot4)
	})
end

return slot0
