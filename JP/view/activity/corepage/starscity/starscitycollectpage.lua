local slot0_0
slot0_0 = class("StarsCityCollectPage", import("view.activity.CorePage.EscapeManor.EscapeManorCollectPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.msgBox = StarsCityCollectMsgBox.New(slot0._tf, slot0.event)
end

slot0_0.AddSpecialBtnListener = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.activity:getConfig("config_client")
	slot0_1.furnitureThemeBtn = slot0_1.btnList:Find("furniture_theme")

	if slot0_1.furnitureThemeBtn and slot1_1.furniture_theme_link then
		onButton(slot0_1, slot0_1.furnitureThemeBtn, function ()
			local slot0, slot3
			slot0 = slot1_1.furniture_theme_link
			slot3 = slot0[3]

			slot0_1:DoSkip(slot0[1], slot0[2])
		end, SFX_PANEL)
	end

	slot0_1.medalBtn = slot0_1.btnList:Find("medal")

	if slot0_1.medalBtn and slot1_1.medal_link then
		onButton(slot0_1, slot0_1.medalBtn, function ()
			local slot0, slot3
			slot0 = slot1_1.medal_link
			slot3 = slot0[3]

			slot0_1:DoSkip(slot0[1], slot0[2])
		end, SFX_PANEL)
	end

	slot0_1.equipSkinBoxBtn = slot0_1.btnList:Find("equip_skin_box")

	if slot0_1.equipSkinBoxBtn and slot1_1.equipskin_box_link then
		local slot2_1
		slot2_1 = Drop.New({
			type = slot1_1.equipskin_box_link.drop_type,
			id = slot1_1.equipskin_box_link.drop_id
		})
		slot2_1 = slot2_1:getOwnedCount()

		onButton(slot0_1, slot0_1.equipSkinBoxBtn, function ()
			slot0_1.msgBox:ExecuteAction("Show", {
				drop_type = slot1_1.equipskin_box_link.drop_type,
				drop_id = slot1_1.equipskin_box_link.drop_id,
				count = slot2_1,
				skipable_list = slot1_1.equipskin_box_link.list
			})
		end, SFX_PANEL)
	end
end

return slot0_0
