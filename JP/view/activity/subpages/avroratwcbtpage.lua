slot0 = class("AvroraTWCBTPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.get = slot0.bg:Find("get")
	slot0.go = slot0.bg:Find("go")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot2
	onButton(slot0_1, slot0_1.go, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)

	slot2 = getProxy(ChapterProxy):isClear(304)

	setActive(slot0_1.go, not slot2)
	setActive(slot0_1.get, slot2)
end

return slot0
