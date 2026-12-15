slot0 = class("LevelRepairView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "LevelRepairView"
end

slot0.OnInit = function(slot0)
	slot0:InitUI()
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.OnDestroy = function(slot0)
	slot0.onConfirm = nil
	slot0.onCancel = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.setCBFunc = function(slot0, slot1, slot2)
	slot0.onConfirm = slot1
	slot0.onCancel = slot2
end

slot0.InitUI = function(slot0)
	slot0.desc = slot0._tf:Find("window/desc")
	slot0.descFree = slot0._tf:Find("window/text_free")
	slot0.descCharge = slot0._tf:Find("window/text_charge")
	slot0.free = slot0._tf:Find("window/text_free/time")
	slot0.charge = slot0._tf:Find("window/text_charge/time")
	slot0.diamond = slot0._tf:Find("window/diamond")
	slot0.cost = findTF(slot0.diamond, "cost")
	slot0.cancel = slot0._tf:Find("window/actions/cancel_button")
	slot0.confirm = slot0._tf:Find("window/actions/use_button")
	slot0.back = slot0._tf:Find("top/btnBack")
end

slot0.set = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot7
	slot0_1.repairTimes = slot1
	slot0_1.freeTimes = slot2
	slot0_1.chargeTimes = slot3
	slot0_1.chargeDiamond = slot4
	slot5 = slot0_1.freeTimes - math.min(slot0_1.repairTimes, slot0_1.freeTimes)

	setText(slot0_1.free, slot5 .. "/" .. slot0_1.freeTimes)
	setText(slot0_1.charge, slot0_1.chargeTimes - (slot0_1.repairTimes - (slot0_1.freeTimes - slot5)) .. "/" .. slot0_1.chargeTimes)
	setText(slot0_1.cost, slot0_1.chargeDiamond)
	setActive(slot0_1.descFree, slot5 > 0)
	setActive(slot0_1.descCharge, slot5 <= 0)
	setText(slot0_1.desc, i18n("battle_repair_special_tip"))
	setText(slot0_1.descFree, i18n("battle_repair_normal_name"))
	setText(slot0_1.descCharge, i18n("battle_repair_special_name"))

	slot7 = slot0_1.repairTimes < slot0_1.freeTimes + slot0_1.chargeTimes

	setActive(slot0_1.diamond, slot7 and slot0_1.freeTimes <= slot0_1.repairTimes)
	setButtonEnabled(slot0_1.confirm, slot7)
	setGray(slot0_1.confirm, not slot7, true)
	onButton(slot0_1, slot0_1.back, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.cancel, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirm, function ()
		if slot0_1.onConfirm then
			slot0_1.onConfirm()
		end
	end, SFX_CONFIRM)
end

return slot0
