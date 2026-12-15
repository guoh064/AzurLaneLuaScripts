slot0 = class("CourtYardAgent")

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Ctor = function(slot0, slot1_1)
	setmetatable(slot0, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = rawget(slot0, "class")

			return slot2[slot1] and slot2[slot1] or slot1_1[slot1]
		end
	})
end

slot0.Dispose = function(slot0)
end

return slot0
