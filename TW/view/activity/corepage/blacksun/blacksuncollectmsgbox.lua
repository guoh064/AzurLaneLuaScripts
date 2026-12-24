local slot0_0
slot0_0 = class("BlackSunCollectMsgBox", import("view.activity.CorePage.VeritasAcademy.VeritasAcademyCollectMsgBox"))

slot0_0.getUIName = function(slot0)
	return "BlackSunCollectMsgBox"
end

slot0_0.Init = function(slot0)
	slot0_0.super.Init(slot0)
end

slot0_0.Show = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	slot0_0.super.Show(slot0_1, slot1_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf, {
		staticBlur = true
	})

	slot2 = Drop.New({
		type = slot1_1.drop_type,
		id = slot1_1.drop_id
	})

	updateDrop(slot0_1.iconTF, slot2)
	UpdateOwnDisplay(slot0_1.ownTF, slot2)
	changeToScrollText(slot0_1.title, slot2.cfg.name)
	setText(slot0_1.desc, slot2.desc)
	setActive(slot0_1.owner, false)
	setActive(slot0_1.ownerLimit, true)
	setText(slot0_1.ownerLimit:Find("Text"), slot1_1.count .. "/" .. (slot1_1.count_limit or 0))

	slot4 = #slot1_1.skipable_list

	if slot4 > 1 then
		slot0_1:setWindowSize(slot4 - 1)
	end

	UIItemList.StaticAlign(slot0_1.list, slot0_1.tpl, slot4, function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2, slot5_2
			slot3 = slot1_1.skipable_list[slot1 + 1]
			slot4_2 = slot3[1]
			slot5_2 = slot3[2]

			changeToScrollText(slot2:Find("mask/title"), slot3[3])
			onButton(slot0_1, slot2:Find("skip_btn"), function ()
				if slot4_2 == slot0_0.SKIP_TYPE_SCENE then
					pg.m02:sendNotification(GAME.GO_SCENE, slot5_2[1], slot5_2[2] or {})
				elseif slot4_2 == slot0_0.SKIP_TYPE_ACTIVITY then
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
						id = slot5_2
					})
				end

				slot0_1:Hide()
			end, SFX_PANEL)
			Canvas.ForceUpdateCanvases()
		end
	end)

	slot5 = slot0_1.iconTF:Find("icon_bg/frame")

	if not IsNil(slot5) then
		for slot9 = 1, slot5.childCount do
			setActive(slot5:GetChild(slot9 - 1), false)
		end
	end
end

return slot0_0
