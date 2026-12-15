slot0 = class("OpenOrCloseCatteryCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot5, slot6
	slot3 = slot1:getBody().open
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(25036, {
		is_open = slot3 and 0 or 1
	})

	slot5 = getProxy(CommanderProxy)

	slot5:UpdateOpenCommanderScene(slot3)

	if slot3 then
		slot6 = slot5:GetCommanderHome()

		if slot6 then
			for slot11, slot12 in pairs(slot6:GetCatteries()) do
				slot12:ClearCacheExp()
			end
		end
	end
end

return slot0
