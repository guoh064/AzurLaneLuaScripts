local slot0_0
slot0_0 = class("MainCommissionBtn", import(".MainBaseBtn"))

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0_1, slot1, slot2)

	slot0_1.animTime = slot3 or 0.2

	slot0_1:bind(NewMainMediator.REMOVE_LAYERS, function (slot0, slot1)
		slot0_1:OnRemoveLayer(slot1.context)
	end)
end

slot0_0.IsFixed = function(slot0)
	return true
end

slot0_0.OnClick = function(slot0_1)
	local slot1
	if LeanTween.isTweening(slot0_1._tf.gameObject) then
		return
	end

	slot1 = LeanTween.moveX(slot0_1._tf, -1 * slot0_1._tf.rect.width, slot0_1.animTime)

	slot1:setOnComplete(System.Action(function ()
		slot0_1:emit(NewMainMediator.OPEN_COMMISION)
	end))
end

slot0_0.OnRemoveLayer = function(slot0, slot1)
	if slot1.mediator == CommissionInfoMediator then
		slot0:ResetCommissionBtn()
	end
end

slot0_0.ResetCommissionBtn = function(slot0)
	slot0._tf.localPosition = Vector3(0, slot0._tf.localPosition.y, 0)
end

slot0_0.Flush = function(slot0, slot1)
	slot0:ResetCommissionBtn()
end

return slot0_0
