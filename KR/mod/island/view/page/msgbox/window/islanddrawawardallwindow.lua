local slot0_0
slot0_0 = class("IslandDrawAwardAllWindow", import("Mod.Island.View.page.msgbox.window.IslandBaseMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandDrawAwardAllMsgBox"
end

slot0_0.OnInit = function(slot0_1)
	setText(slot0_1.rtTitle, i18n("island_draw_reward"))
	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	slot0:UpdateActivity(slot0.settings.activity)
end

slot0_0.UpdateActivity = function(slot0_1, slot1)
	slot0_1.activity = slot1

	eachChild(slot0_1.rtRarities, function (slot0, slot1)
		local slot2, slot3_2
		slot2 = slot0.name
		slot3_2 = slot0_1.activity
		slot3_2 = slot3_2:GetRankList(slot2)

		setText(slot0:Find("title/Text"), i18n("island_draw_" .. slot2))
		UIItemList.StaticAlign(slot0:Find("container"), slot0:Find("container/tpl"), #slot3_2, function (slot0, slot1, slot2)
			local slot3, slot4, slot5, slot6
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				slot3, slot4 = unpack(slot3_2[slot1])
				slot5 = pg.island_draw_reward[slot3]
				slot6 = Drop.New({
					type = slot5.drop_type,
					id = slot5.drop_id
				})

				IslandShopDrawAwardPage.ShowDropInfo(slot6, slot2:Find("mask/Image"))
				setScrollText(slot2:Find("name/Text"), slot6:getName())
				setText(slot2:Find("got/got/Text"), i18n("island_draw_get"))
				setActive(slot2:Find("got"), not slot4)
			end
		end)
	end)
end

return slot0_0
