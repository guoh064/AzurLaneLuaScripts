local slot0_0
slot0_0 = class("DOACoreActivityMsgBox", import("view.base.BaseSubView"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
end

slot0_0.getUIName = function(slot0)
	return "DOACoreActivityMsgBox"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.bg = slot1:Find("bg")
	slot1 = slot0_1._tf
	slot0_1.btnClose = slot1:Find("window/top/btnBack")

	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:Hide()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:Hide()
	end, SOUND_BACK)
end

slot0_0.OnInit = function(slot0)
	slot0.window = slot0._tf:Find("window")
	slot0.page = slot0._tf:Find("window/page")
	slot0.title = slot0.page:Find("name_mask/name")
	slot0.owner = slot0.page:Find("owner")

	setText(slot0.owner:Find("title"), i18n("collect_page_got"))

	slot0.ownerLimit = slot0.page:Find("owner_limit")

	setText(slot0.ownerLimit:Find("title"), i18n("collect_page_got"))

	slot0.iconTF = slot0.page:Find("left/IconTpl")
	slot0.ownTF = slot0.page:Find("left/own")
	slot0.detailTF = slot0.page:Find("left/detail")
	slot0.desc = slot0.page:Find("content/desc")
	slot0.list = slot0.page:Find("content/skipable_list")
	slot0.tpl = slot0.list:Find("tpl")
end

slot0_0.Show = function(slot0_1, slot1_1)
	local slot2, slot4
	slot0_0.super.Show(slot0_1)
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

	if slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL then
		setActive(slot0_1.owner, true)
		setActive(slot0_1.ownerLimit, false)
		setText(slot0_1.owner:Find("Text"), slot1_1.count)
	elseif slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT then
		setActive(slot0_1.owner, false)
		setActive(slot0_1.ownerLimit, true)
		setText(slot0_1.ownerLimit:Find("Text"), slot1_1.count .. "/" .. (slot1_1.count_limit or 0))
	end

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
				if slot4_2 == Msgbox4LinkCollectGuide.SKIP_TYPE_SCENE then
					pg.m02:sendNotification(GAME.GO_SCENE, slot5_2[1], slot5_2[2] or {})
				elseif slot4_2 == Msgbox4LinkCollectGuide.SKIP_TYPE_ACTIVITY then
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
						id = slot5_2
					})
				end

				slot0_1:Hide()
			end, SFX_PANEL)
			Canvas.ForceUpdateCanvases()
		end
	end)
end

slot0_0.setWindowSize = function(slot0, slot1)
	setSizeDelta(slot0.window, Vector2(716, 391 + 50 * slot1))
end

slot0_0.Hide = function(slot0)
	if slot0:isShowing() then
		slot0_0.super.Hide(slot0)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	end
end

return slot0_0
