local slot0_0
slot0_0 = class("IslandDrawAwardCountWindow", import("Mod.Island.View.page.msgbox.window.IslandBaseMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandDrawAwardCountMsgBox"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2
	setText(slot0_1.rtTitle, i18n("island_draw_choice_title"))
	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot0_1.toggleList = UIItemList.New(slot0_1.rtToggles, slot0_1.rtToggleTpl)
	slot1 = slot0_1.toggleList

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2, slot4 = unpack(slot0_1.countAwardList[slot1])
			slot5 = pg.island_draw_reward[slot3_2]
			slot6 = Drop.New({
				type = slot5.drop_type,
				id = slot5.drop_id
			})

			IslandShopDrawAwardPage.ShowDropInfo(slot6, slot2:Find("mask/Image"))
			setText(slot2:Find("name/Text"), slot6:getName())
			setText(slot2:Find("got/got/Text"), i18n("island_draw_get"))
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.selectedTarget = slot3_2
				elseif slot0_1.selectedTarget == slot3_2 then
					slot0_1.selectedTarget = nil
				end
			end, SFX_UI_CLICK)
			triggerToggle(slot2, false)
			setToggleEnabled(slot2, slot4)
			setActive(slot2:Find("got"), not slot4)
		end
	end)

	slot2 = slot0_1.btnConfirm

	setText(slot2:Find("Text"), i18n("word_take"))
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		if not slot0_1.selectedTarget or not slot0_1.activity:CanCountAward(slot0_1.selectedTarget) then
			return
		end

		slot0_1:emit(IslandMediator.DRAW_AWARD_OPERATION, {
			op = "count_award",
			activity_id = slot0_1.activity.id,
			target_id = slot0_1.selectedTarget
		})
		slot0_1:Hide()
	end, SFX_CONFIRM)
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	slot0:UpdateActivity(slot0.settings.activity)
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1
	slot0.countAwardList = slot1:GetCountAwards()

	slot0.toggleList:align(#slot0.countAwardList)
	setText(slot0.rtCountWord, i18n("island_draw_choice") .. string.format("%d/%d", slot0.activity:GetDrawCount(), slot0.activity:GetNextCountAwardTimes() or 0))
	setGray(slot0.btnConfirm, not slot0.activity:CanCountAward(slot0.selectedTarget))
end

return slot0_0
