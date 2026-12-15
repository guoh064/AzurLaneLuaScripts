local slot0_0
slot0_0 = class("DynamicCellView", import(".LevelCellView"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)

	slot0.go = slot1
	slot0.tf = slot0.go.transform

	slot0:OverrideCanvas()

	slot0.buffer = FuncBuffer.New()
end

return slot0_0
