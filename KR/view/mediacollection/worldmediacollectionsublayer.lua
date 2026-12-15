local slot0_0
slot0_0 = class("WorldMediaCollectionSubLayer", import("view.base.BaseSubView"))

slot0_0.Ctor = function(slot0_1, slot1, ...)
	slot0_0.super.Ctor(slot0_1, ...)

	slot0_1.viewParent = slot1
	slot0_1.buffer = setmetatable({}, {
		__index = function (slot0, slot1_2)
			return function (slot0, ...)
				slot0_1:ActionInvoke(slot1_2, ...)
			end
		end,
		__newindex = function ()
			errorMsg("Cant write Data in ActionInvoke buffer")
		end
	})
end

slot0_0.SetActive = function(slot0, slot1)
	if slot1 then
		slot0:Show()
	else
		slot0:Hide()
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.loader then
		slot0.loader:Clear()

		slot0.loader = nil
	end
end

return slot0_0
