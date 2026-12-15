local slot0_0
slot0_0 = class("WorldMediaCollectionTemplateLayer", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	assert(false, "Need Assign UIName " .. slot0.__cname)
end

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

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	if slot0._top then
		slot0:OverlayPanel(slot0._top)
	end
end

slot0_0.Hide = function(slot0)
	if slot0._top then
		slot0:UnOverlayPanel(slot0._top, slot0._tf)
	end

	slot0_0.super.Hide(slot0)
end

slot0_0.OnSelected = function(slot0)
	slot0:Show()
end

slot0_0.OnReselected = function(slot0)
end

slot0_0.OnDeselected = function(slot0)
	slot0:Hide()
end

slot0_0.OnBackward = function(slot0)
end

slot0_0.SetActive = function(slot0, slot1)
	if slot1 then
		slot0:Show()
	else
		slot0:Hide()
	end
end

slot0_0.UpdateView = function(slot0)
end

return slot0_0
