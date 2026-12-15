local slot0_0
slot0_0 = class("WorldBossHPAwardPanel", import("view.base.BaseSubView"))

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.buffer = FuncBuffer.New()
end

slot0_0.getUIName = function(slot0)
	return "WorldBossHPAwardWindow"
end

slot0_0.OnInit = function(slot0_1)
	setText(slot0_1._tf:Find("window/top/bg/infomation"), i18n("world_expedition_reward_display"))

	slot0_1.itemList = slot0_1._tf:Find("window/panel/viewport/list")

	onButton(slot0_1, slot0_1._tf:Find("window/top/btnBack"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("bg_dark"), function ()
		slot0_1:Hide()
	end)
	slot0_1.buffer:SetNotifier(slot0_1)
	slot0_1.buffer:ExcuteAll()
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0_0.super.Hide(slot0)
end

slot0_0.UpdateView = function(slot0_1, slot1)
	local slot4, slot2_1, slot5_1
	slot0_1:Show()

	slot2_1 = slot1:GetHP()

	if slot1:IsPeriodEnemy() then
		slot5_1 = nowWorld()
		slot5_1 = slot5_1.GetHistoryLowestHP
		slot2_1 = math.min(slot2_1, slot5_1(slot5_1, slot1.id))
	end

	slot4 = pg.world_expedition_data[slot1:GetBattleStageId()]
	slot5_1 = slot4 and slot4.phase_drop_display

	UIItemList.StaticAlign(slot0_1.itemList, slot0_1.itemList:GetChild(0), slot5_1 and #slot5_1 or 0, function (slot0, slot1, slot2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot5_1[slot1 + 1]

		setText(slot2:Find("target"), i18n("world_expedition_reward_display2", math.ceil(slot3_2[1] / 100)))
		setActive(slot2:Find("mask"), slot2_1 <= slot3_2[1])
		UIItemList.StaticAlign(slot2:Find("awards"), slot2:Find("awards"):GetChild(0), #slot3_2[2], function (slot0, slot1, slot2)
			local slot3, slot4_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot3_2[2][slot1 + 1]
			slot4_3 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2:Find("IconTpl"), slot4_3)
			onButton(slot0_1, slot2:Find("IconTpl"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_3)
			end)
		end)
	end)
end

return slot0_0
