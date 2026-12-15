local slot0_0
slot0_0 = class("MainTagsView", import("..base.MainBaseView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.monthCardTag = findTF(slot0._tf, "monthcard")
	slot0.sellTag = findTF(slot0._tf, "sell")
	slot0.skinTag = findTF(slot0._tf, "skin")
	slot0.buildTag = findTF(slot0._tf, "build")
	slot0.tecShipGiftTag = findTF(slot0._tf, "tecshipgift")
	slot0.mallTip = findTF(slot0._tf, "tip")
end

slot0_0.Init = function(slot0_1)
	local slot1
	slot1 = {}

	table.insert(slot1, function (slot0)
		TagTipHelper.TecShipGiftTip(slot0_1.tecShipGiftTag)
		onNextTick(slot0)
	end)
	table.insert(slot1, function (slot0)
		TagTipHelper.MonthCardTagTip(slot0_1.monthCardTag)
		onNextTick(slot0)
	end)
	table.insert(slot1, function (slot0)
		TagTipHelper.SkinTagTip(slot0_1.skinTag)
		onNextTick(slot0)
	end)
	table.insert(slot1, function (slot0)
		TagTipHelper.FuDaiTagTip(slot0_1.sellTag)
		onNextTick(slot0)
	end)
	table.insert(slot1, function (slot0)
		TagTipHelper.GiftPackagesTag({
			slot0_1.mallTip
		})
		onNextTick(slot0)
	end)
	table.insert(slot1, function (slot0)
		TagTipHelper.FreeBuildTicketTip(slot0_1.buildTag)
		onNextTick(slot0)
	end)
	seriesAsync(slot1)
end

slot0_0.Refresh = function(slot0)
	slot0:Init()
end

return slot0_0
