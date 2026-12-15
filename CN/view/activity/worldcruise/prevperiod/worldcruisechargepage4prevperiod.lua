slot0 = class("WorldCruiseChargePage4PrevPeriod", import("..pages.WorldCruiseChargePage"))

slot0.getUIName = function(slot0)
	return "WorldCruiseChargePage4PrevPeriod"
end

slot0.GetPassId = function(slot0)
	local slot2, slot3, slot9
	slot2 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	if slot2 and not slot2:isEnd() then
		slot3 = slot2:GetPreviousPeriodAct()

		assert(slot3, "prev period crusing activity is nil")

		for slot7, slot8 in ipairs(pg.pay_data_display.all) do
			slot9 = pg.pay_data_display[slot8]

			if slot9.sub_display and type(slot9.sub_display) == "table" and slot9.sub_display[1] == slot3.id then
				return slot8
			end
		end
	end

	return nil
end

return slot0
