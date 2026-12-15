slot0 = class("ShipHuntingRangeView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "ShipHuntingRangeView"
end

slot0.OnInit = function(slot0)
	slot0.huntingRange = slot0._tf

	setActive(slot0.huntingRange, false)

	slot0.curLevel = slot0.huntingRange:Find("frame/current_level")
	slot0.showLevel = slot0.huntingRange:Find("frame/level/Text")
	slot0.tips = slot0.huntingRange:Find("frame/tips")
	slot0.closeBtn = slot0.huntingRange:Find("frame/close_btn")
	slot0.helpBtn = slot0.huntingRange:Find("frame/help")
	slot0.cellRoot = slot0.huntingRange:Find("frame/range")
	slot0.onSelected = false
end

slot0.SetShareData = function(slot0, slot1)
	slot0.shareData = slot1
end

slot0.GetShipVO = function(slot0)
	if slot0.shareData and slot0.shareData.shipVO then
		return slot0.shareData.shipVO
	end

	return nil
end

slot0.DisplayHuntingRange = function(slot0_1)
	local slot1
	slot0_1.onSelected = true
	slot1 = slot0_1:GetShipVO()

	setActive(slot0_1.huntingRange, true)
	slot0_1:UpdateHuntingRange(slot1, slot1:getHuntingLv())
	setText(slot0_1.curLevel, "Lv." .. slot1:getHuntingLv())
	setText(slot0_1.tips, i18n("ship_hunting_level_tips"))
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:HideHuntingRange()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_hunting.tip
		})
	end, SFX_PANEL)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.huntingRange)
end

slot0.UpdateHuntingRange = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6, slot3_1
	slot3_1 = slot0_1.cellRoot

	for slot7 = 0, slot3_1.childCount - 1 do
		setActive(slot3_1:GetChild(slot7):Find("activate"), false)
	end

	_.each(slot1_1:getHuntingRange(slot2_1), function (slot0)
		local slot3, slot4
		slot3 = slot0[1] * 7 + slot0[2] + math.floor(24.5)
		slot4 = slot3_1:GetChild(slot3)

		if slot4 and slot3 ~= 24 then
			setActive(slot4:Find("activate"), true)
		end
	end)

	slot5 = slot0_1.huntingRange:Find("frame/last")
	slot6 = slot0_1.huntingRange:Find("frame/next")

	setActive(slot5, slot2_1 > 1)
	setActive(slot6, slot2_1 < #slot1_1:getConfig("hunting_range"))
	setText(slot0_1.showLevel, "Lv." .. slot2_1)
	onButton(slot0_1, slot5, function ()
		local slot0
		slot0 = slot2_1 - 1

		if slot0 == 0 then
			slot0 = #slot1_1:getConfig("hunting_range")
		end

		slot0_1:UpdateHuntingRange(slot1_1, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot6, function ()
		local slot0
		slot0 = slot2_1 + 1

		if slot0 == #slot1_1:getConfig("hunting_range") + 1 then
			slot0 = 1
		end

		slot0_1:UpdateHuntingRange(slot1_1, slot0)
	end, SFX_PANEL)
end

slot0.HideHuntingRange = function(slot0)
	setActive(slot0.huntingRange, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.huntingRange, slot0._tf)

	slot0.onSelected = false
end

slot0.OnDestroy = function(slot0)
	slot0:HideHuntingRange()

	slot0.shareData = nil
end

return slot0
