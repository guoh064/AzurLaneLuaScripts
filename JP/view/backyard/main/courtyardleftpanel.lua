local slot0_0
slot0_0 = class("CourtYardLeftPanel", import(".CourtYardBasePanel"))

slot0_0.GetUIName = function(slot0)
	return "main/leftPanel"
end

slot0_0.init = function(slot0)
	slot0.viewBtn = slot0._tf:Find("eye_btn")
end

slot0_0.OnRegister = function(slot0_1)
	onToggle(slot0_1, slot0_1.viewBtn, function (slot0)
		slot0_1:emit(CourtYardMediator.FOLD, slot0)
	end, SFX_PANEL)
end

slot0_0.OnEnterEditMode = function(slot0)
	slot0_0.super.OnEnterEditMode(slot0)
	setActive(slot0.viewBtn, false)
end

slot0_0.OnExitEditMode = function(slot0)
	slot0_0.super.OnExitEditMode(slot0)
	setActive(slot0.viewBtn, true)
end

slot0_0.UpdateFloor = function(slot0)
end

slot0_0.OnVisitRegister = function(slot0_1)
	onToggle(slot0_1, slot0_1.viewBtn, function (slot0)
		slot0_1:emit(CourtYardMediator.FOLD, slot0)
	end, SFX_PANEL)
end

slot0_0.GetMoveX = function(slot0)
	return {}
end

slot0_0.OnFlush = function(slot0, slot1)
end

return slot0_0
