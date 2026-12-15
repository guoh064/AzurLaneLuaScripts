slot0 = class("CrossRoadMenuUI")

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._tf = slot1
	slot0._event = slot2
	slot0._gameVo = slot3
	slot0.totalTimes = slot0._gameVo:GetTotalTimes()

	slot0:initUI()
end

slot0.initUI = function(slot0_1)
	slot0_1.menuUI = findTF(slot0_1._tf, "ui/menuUI")
	slot0_1.ui = findTF(slot0_1.menuUI, "ui")

	onButton(slot0_1._event, findTF(slot0_1.menuUI, "ui/btnBack"), function ()
		slot0_1:Show(false)
		slot0_1._event:emit(SimpleMGEvent.CLOSE_GAME)
	end, SFX_CANCEL)

	slot0_1.btnRule = findTF(slot0_1.menuUI, "ui/btnRule")

	onButton(slot0_1._event, slot0_1.btnRule, function ()
		slot0_1._event:emit(SimpleMGEvent.SHOW_RULE, true)
	end, SFX_CANCEL)

	slot0_1.btnStart = findTF(slot0_1.menuUI, "ui/btnStart")

	onButton(slot0_1._event, slot0_1.btnStart, function ()
		slot0_1:Show(false)
		slot0_1._event:emit(SimpleMGEvent.READY_START)
	end, SFX_CANCEL)
end

slot0.Show = function(slot0, slot1)
	local slot2
	slot2 = pg.UIMgr.GetInstance()

	if slot1 then
		setActive(slot0.menuUI, true)
		slot2:BlurPanel(slot0.menuUI)
	else
		slot2:UnOverlayPanel(slot0.menuUI, slot0._tf)
		setActive(slot0.menuUI, false)
	end
end

slot0.Update = function(slot0)
end

return slot0
