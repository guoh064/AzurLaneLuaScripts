local slot0_0
slot0_0 = class("MonthCardSetLayer", import("..base.BaseUI"))
slot0_0.PIECES = 100

slot0_0.getUIName = function(slot0)
	return "MonthCardSetUI"
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setRatio = function(slot0, slot1)
	slot0.ratio = math.clamp(slot1, 0, slot0_0.PIECES)
end

slot0_0.init = function(slot0)
	slot0.name = slot0._tf:Find("window/bg/name")
	slot0.desc = slot0._tf:Find("window/bg/desc")
	slot0.oil = slot0._tf:Find("window/black/oil/icon_bg/count")
	slot0.gold = slot0._tf:Find("window/black/gold/icon_bg/count")
	slot0.slider = slot0._tf:Find("window/black/slider")
	slot0.rate = slot0._tf:Find("window/black/misc/rate")
	slot0.confirm = slot0._tf:Find("window/confirm")
	slot0.cancel = slot0._tf:Find("window/cancel")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.cancel, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirm, function ()
		slot0_1:emit(MonthCardSetMediator.ON_SET_RATIO, slot0_1.ratio)
	end, SFX_CANCEL)
	onSlider(slot0_1, slot0_1.slider, function (slot0)
		slot0_1:setRatio(slot0)
		slot0_1:updateRatioView()
	end)
	slot0_1:updateView()
	slot0_1:updateRatioView()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.updateView = function(slot0)
	setText(slot0.name, string.format("贸易许可证（剩余%s天）", math.floor((slot0.player:getCardById(VipCard.MONTH):getLeftDate() - pg.TimeMgr.GetInstance():GetServerTime()) / 86400)))
	setText(slot0.rate, "1 : 5")
end

slot0_0.updateRatioView = function(slot0)
	setSlider(slot0.slider, 0, slot0_0.PIECES, slot0.ratio)
	setText(slot0.oil, 400 * slot0.ratio / slot0_0.PIECES)
	setText(slot0.gold, 2000 * (slot0_0.PIECES - slot0.ratio) / slot0_0.PIECES)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
