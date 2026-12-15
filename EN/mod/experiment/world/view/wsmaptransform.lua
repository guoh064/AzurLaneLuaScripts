local slot0_0
slot0_0 = class("WSMapTransform", import(".WSMapObject"))
slot0_0.Fields = {
	modelOrder = "number",
	isMoving = "boolean",
	transform = "userdata"
}

slot0_0.Dispose = function(slot0)
	slot0:ClearModelOrder()
	slot0:Clear()
end

slot0_0.SetModelOrder = function(slot0, slot1, slot2)
	local slot3
	assert(slot0.transform)

	if not GetComponent(slot0.transform, typeof(Canvas)) then
		SetCanvasOverrideSorting(slot0.transform, true)
	end

	slot3 = 0

	if slot0.modelOrder then
		slot3 = slot3 - slot0.modelOrder
	end

	slot0.modelOrder = slot1 + defaultValue(slot2, 0) * 10
	slot3 = slot3 + slot0.modelOrder

	if slot3 ~= 0 then
		WorldConst.ArrayEffectOrder(slot0.transform, slot3)
	end
end

slot0_0.ClearModelOrder = function(slot0)
	assert(slot0.transform)
	slot0:UnloadModel()

	if slot0.modelOrder then
		WorldConst.ArrayEffectOrder(slot0.transform, -slot0.modelOrder)

		slot0.modelOrder = nil
	end
end

slot0_0.LoadModel = function(slot0_1, slot1, slot2, slot3, slot4, slot5_1)
	slot0_0.super.LoadModel(slot0_1, slot1, slot2, slot3, slot4, function ()
		if slot0_1.modelOrder then
			WorldConst.ArrayEffectOrder(slot0_1.model, slot0_1.modelOrder)
		end

		return existCall(slot5_1)
	end)
end

slot0_0.UnloadModel = function(slot0)
	if slot0.modelOrder and slot0.model then
		WorldConst.ArrayEffectOrder(slot0.model, -slot0.modelOrder)
	end

	slot0_0.super.UnloadModel(slot0)
end

return slot0_0
