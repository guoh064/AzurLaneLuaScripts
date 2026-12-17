local slot0_0
slot0_0 = class("StereoCellView", import("view.level.cell.LevelCellView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0)

	slot0.assetName = nil
	slot0.line = {
		row = slot1,
		column = slot2
	}
	slot0.buffer = FuncBuffer.New()
end

slot0_0.UpdateGO = function(slot0_1, slot1, slot2)
	local slot3
	if slot0_1.request and slot0_1.requestName == slot0_1.assetName then
		return
	end

	if slot0_1.request then
		slot0_1:GetLoader():CancelRequest(slot0_1.request)

		slot0_1.request = nil
	end

	slot3 = slot0_1.buffer

	slot3:Clear()

	slot3 = slot0_1.buffer

	slot3:SetNotifier(nil)

	slot0_1.requestName = slot0_1.assetName
	slot3 = slot0_1:GetLoader()
	slot0_1.request = slot3:GetPrefab(slot1, slot2, true, function (slot0)
		slot0_1.go = slot0
		slot0_1.tf = slot0_1.go.transform

		slot0_1:OnLoaded(slot0)
		slot0_1.buffer:SetNotifier(slot0_1)
		slot0_1.buffer:ExcuteAll()
		slot0_1:OverrideCanvas()
		slot0_1:ResetCanvasOrder()
	end)
end

slot0_0.OnLoaded = function(slot0, slot1)
end

return slot0_0
