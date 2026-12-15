local slot0_0
slot0_0 = class("Dorm3dStockingView", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))
slot0_0.TIP_WAIT_TIME = 5

slot0_0.Init = function(slot0_1)
	slot0_1.controlTF = slot0_1._tf:Find("StockingControl")
	slot0_1.uiTF = slot0_1._tf:Find("UI/stocking")
	slot0_1.tipTF = slot0_1.controlTF:Find("Tips")
	slot0_1.clickTF = slot0_1.controlTF:Find("ClickTips")

	onButton(slot0_1, slot0_1.uiTF:Find("btn_back"), function ()
		slot0_1:emit(Dorm3dStockingMgr.EXIT_STOCKING_STATUS)
	end, SFX_CANCEL)
	slot0_1:InitDragEvent()
	slot0_1:InitHint()
	slot0_1:Hide()
end

slot0_0.InitDragEvent = function(slot0_1)
	local slot1
	slot1 = slot0_1.controlTF
	slot1 = slot1:Find("ControlLayer")
	slot1 = slot1:GetComponent(typeof(SlideController))

	slot1:AddBeginDragFunc(function (slot0, slot1)
		setActive(slot0_1.tipTF, false)
		slot0_1.timer:Stop()
		slot0_1:emit(Dorm3dStockingMgr.ON_BEGIN_DRAG, slot0, slot1)
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		slot0_1:emit(Dorm3dStockingMgr.ON_DRAG, slot0, slot1)
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
		slot0_1.timer:Start()
		slot0_1:emit(Dorm3dStockingMgr.ON_END_DRAG, slot0, slot1)
	end)
end

slot0_0.InitHint = function(slot0_1)
	slot0_1.time = slot0_0.TIP_WAIT_TIME
	slot0_1.timer = Timer.New(function ()
		if slot0_1.time <= 0 then
			slot0_1.time = slot0_0.TIP_WAIT_TIME

			if isActive(slot0_1.tipTF) == false then
				setActive(slot0_1.tipTF, true)
				setActive(slot0_1.clickTF, true)
				slot0_1:FlushHint()
			end
		else
			slot0_1.time = slot0_1.time - 0.1
		end
	end, 0.1, -1)
end

slot0_0.FlushHint = function(slot0_1)
	local slot1, slot6, slot2_1, slot3_1
	slot1 = {}

	slot0_1:emit(Dorm3dStockingMgr.GET_TIP_SHOW_INFO, slot1)

	slot2_1 = slot1[1]
	slot3_1 = slot1[2]
	slot6 = slot0_1.tipTF

	UIItemList.StaticAlign(slot0_1.tipTF, slot6:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1 = slot1 + 1

		setLocalPosition(slot2, LuaHelper.ScreenToLocal(slot0_1.tipTF, slot2_1[slot1].pos, pg.UIMgr.GetInstance().uiCameraComp))
		setLocalRotation(slot2, Quaternion.Euler(0, 0, Mathf.Atan2(slot2_1[slot1].dir.y, slot2_1[slot1].dir.x) * Mathf.Rad2Deg - 90))
	end)

	slot6 = slot0_1.clickTF

	UIItemList.StaticAlign(slot0_1.clickTF, slot6:GetChild(0), #slot3_1, function (slot0, slot1, slot2)
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		setLocalPosition(slot2, LuaHelper.ScreenToLocal(slot0_1.clickTF, slot3_1[slot1 + 1].pos, pg.UIMgr.GetInstance().uiCameraComp))
	end)
end

slot0_0.Show = function(slot0)
	setActive(slot0.controlTF, true)
	setActive(slot0.uiTF, true)
	slot0.timer:Start()
end

slot0_0.Hide = function(slot0)
	setActive(slot0.controlTF, false)
	setActive(slot0.uiTF, false)
	slot0.timer:Stop()
end

return slot0_0
