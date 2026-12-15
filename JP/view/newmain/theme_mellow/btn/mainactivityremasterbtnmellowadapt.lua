slot0 = class("MainActivityRemasterBtnMellowAdapt")

slot0.Ctor = function(slot0_1, slot1)
	slot0_1.activityBtn = slot1

	pg.DelegateInfo.New(slot0_1)

	slot0_1.__cname = slot1.__cname

	setmetatable(slot0_1, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = rawget(slot0, "class")

			return slot2[slot1] and slot2[slot1] or slot0_1.activityBtn[slot1]
		end
	})
end

slot0.UpdatePosition = function(slot0, slot1)
end

slot0.ResPath = function(slot0)
	return "ActRemasterMapBtn_mellow"
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0.activityBtn:Dispose()

	slot0.activityBtn = nil
end

return slot0
