local slot0_0
slot0_0 = class("AssignedShipScene", import(".BaseAssignedShipScene"))

slot0_0.getUIName = function(slot0)
	return "AssignedShipUI"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0.scrollrect = slot0._tf:Find("layer/select_panel")
	slot0.rightBtn = slot0._tf:Find("layer/right")
	slot0.leftBtn = slot0._tf:Find("layer/left")
end

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)

	slot0_1.isZero = true
	slot0_1.isOne = false

	onScroll(slot0_1, slot0_1.scrollrect, function (slot0)
		local slot1, slot3
		slot1 = Mathf.Clamp01(slot0.x)
		slot3 = slot0_1.isOne
		slot0_1.isZero = slot1 - 0.0001 <= 0
		slot0_1.isOne = slot1 + 0.0001 >= 1

		if slot0_1.isZero ~= slot0_1.isZero or slot3 ~= slot0_1.isOne then
			slot0_1:UpdateArr()
		end
	end)
	slot0_1:UpdateArr()
end

slot0_0.UpdateArr = function(slot0)
	setActive(slot0.rightBtn, not slot0.isZero)
	setActive(slot0.leftBtn, not slot0.isOne)
end

return slot0_0
