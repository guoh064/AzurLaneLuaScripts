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
	local slot3, slot4
	slot3 = slot0_1:GetLoader():GetRequestPackage("main")

	if slot3 and slot3.name == slot0_1.assetName then
		return
	end

	slot4 = slot0_1.buffer

	slot4:Clear()

	slot4 = slot0_1.buffer

	slot4:SetNotifier(nil)

	slot4 = slot0_1:GetLoader()

	slot4:GetPrefab(slot1, slot2, function (slot0)
		slot0_1.go = slot0
		slot0_1.tf = slot0_1.go.transform

		slot0_1:OnLoaded(slot0)
		slot0_1.buffer:SetNotifier(slot0_1)
		slot0_1.buffer:ExcuteAll()
		slot0_1:OverrideCanvas()
		slot0_1:ResetCanvasOrder()
	end, "main")
end

slot0_0.OnLoaded = function(slot0, slot1)
end

return slot0_0
