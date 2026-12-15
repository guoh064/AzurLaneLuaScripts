local slot0_0
slot0_0 = class("Fushun3GameVo")
slot0_0.TimeType = Fushun3GameConst.day_type
slot0_0.TimeFlag = true

slot0_0.ChangeTimeType = function(slot0)
	slot0_0.TimeType = slot0

	slot0_0.SetTimeFlag((slot0_0.TimeType == Fushun3GameConst.day_type or slot0_0.TimeType == Fushun3GameConst.sunset_type) and true or false)
end

slot0_0.GetTimeTypeData = function()
	return Clone(Fushun3GameConst.time_data[slot0_0.TimeType])
end

slot0_0.SetTimeFlag = function(slot0)
	slot0_0.TimeFlag = slot0
end

slot0_0.GetTimeFlag = function()
	return slot0_0.TimeFlag
end

slot0_0.Clear = function()
	if slot0_0.TypeType == Fushun3GameConst.sunset_type then
		slot0_0.ChangeTimeType(Fushun3GameConst.day_type)
	end
end

return slot0_0
