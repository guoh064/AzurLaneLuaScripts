local slot0_0
slot0_0 = class("MainAdpterView", import("...base.MainBaseView"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, nil)

	slot0.foldableHelperBottom = MainFoldableHelper.New(slot2, Vector2(0, -1))
	slot0.foldableHelperRight = MainFoldableHelper.New(slot3, Vector2(1, 0))
end

slot0_0.Fold = function(slot0, slot1, slot2)
	slot0_0.super.Fold(slot0, slot1, slot2)
	slot0.foldableHelperBottom:Fold(slot1, slot2)
	slot0.foldableHelperRight:Fold(slot1, slot2)
end

slot0_0.GetDirection = function(slot0)
	return Vector2(0, 1)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0.foldableHelperBottom:Dispose()
	slot0.foldableHelperRight:Dispose()
end

return slot0_0
