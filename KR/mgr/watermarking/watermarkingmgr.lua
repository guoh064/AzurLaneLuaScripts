pg = pg or {}
slot0 = singletonClass("WatermarkingMgr")
pg.WatermarkingMgr = slot0

slot0.Init = function(slot0_1, slot1_1)
	slot0_1.state = STATE_LOADING

	LoadAnyAsync("ui/WatermarkingUI", "", typeof(GameObject), function (slot0)
		slot0_1.UIOverlay = GameObject.Find("Overlay/UIEffect")

		slot0.transform:SetParent(slot0_1.UIOverlay.transform, false)
		slot0_1:InitMain(slot1_1, slot0)
	end, true, true)
end

slot0.InitMain = function(slot0, slot1, slot2)
	setText(slot2.transform:Find("uid"), "UID" .. slot1.id)
end
