local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("EquipmentDesignObtainWayPage", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = {
	[slot1_0] = i18n("equipment_design_chapter"),
	[slot2_0] = i18n("equipment_design_tech"),
	[slot3_0] = i18n("equipment_design_shop")
}

slot0_0.getUIName = function(slot0)
	return "EquipmentDesignObtainWayUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.animationPlayer = slot0._tf:GetComponent(typeof(Animation))
	slot0.dropTF = slot0._tf:Find("main_page/item/left/IconTpl")
	slot0.nameTxt = slot0._tf:Find("main_page/item/name_container/name/Text")
	slot0.descTxt = slot0._tf:Find("main_page/item/Text")
	slot0.closeBtn = slot0._tf:Find("main_page/top/btnBack")
	slot0.uiWayList = UIItemList.New(slot0._tf:Find("main_page/obtainWay/list/content"), slot0._tf:Find("main_page/obtainWay/list/content/tpl"))
	slot0.uiChapterWayList = UIItemList.New(slot0._tf:Find("sub_page/list/content"), slot0._tf:Find("sub_page/list/content/tpl"))

	setText(slot0._tf:Find("main_page/obtainWay/list/content/tpl/expand/Text"), i18n("equipment_design_btn_expand"))
	setText(slot0._tf:Find("main_page/obtainWay/list/content/tpl/fold/Text"), i18n("equipment_design_btn_fold"))
	setText(slot0._tf:Find("main_page/obtainWay/list/content/tpl/skip/Text"), i18n("equipment_design_btn_skip"))
	setText(slot0._tf:Find("sub_page/list/content/tpl/skip_btn/Text"), i18n("equipment_design_btn_skip"))
	setText(slot0._tf:Find("main_page/obtainWay/title"), i18n("equipment_design_sub_title"))
	setText(slot0._tf:Find("main_page/top/bg/infomation/title"), i18n("words_information"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.isOpenSubPage = false
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.designId = slot1

	slot0:UpdateObtainWay(slot0:GetObtainWayData(slot1))
	slot0:UpdateEquipmentDesignInfo(slot1)
	slot0:ResetSubPage()
	slot0:BlurPanel(slot0._tf)
end

slot0_0.UpdateEquipmentDesignInfo = function(slot0, slot1)
	slot3 = Item.New({
		count = 0,
		id = pg.compose_data_template[slot1].material_id
	})

	setText(slot0.nameTxt, HXSet.hxLan(shortenString(slot3:getConfig("name"), 12)))
	setText(slot0.descTxt, HXSet.hxLan(slot3:getConfig("display")))
	updateItem(slot0.dropTF, slot3)
	setActive(slot0.dropTF:Find("icon_bg/count"), false)
end

slot0_0.ResetSubPage = function(slot0)
	slot0.animationPlayer:Stop()
	slot0.animationPlayer:Play("reset_sub_page")

	slot0.isOpenSubPage = false
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:ResetSubPage()
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.GetObtainWayData = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	slot2 = getProxy(EquipmentProxy):GetObtainWay4EquipmentDesign(slot1)
	slot3 = slot2[1]
	slot5 = slot2[3]
	slot6 = {}

	if slot2[2] then
		table.insert(slot6, slot2_0)
	end

	if slot5 then
		table.insert(slot6, slot3_0)
	end

	if #slot3 > 0 then
		table.insert(slot6, 1, slot1_0)
	end

	return slot6
end

slot0_0.UpdateObtainWay = function(slot0_1, slot1_1)
	slot0_1.uiWayList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateWayTpl(slot2, slot1_1[slot1 + 1])
		end
	end)
	slot0_1.uiWayList:align(#slot1_1)
end

slot0_0.UpdateWayTpl = function(slot0_1, slot1, slot2_1)
	local slot6, slot3_1, slot4_1, slot5_1, slot7_1
	slot3_1 = slot1:Find("expand")
	slot4_1 = slot1:Find("fold")
	slot5_1 = slot1:Find("skip")
	slot6 = slot1:Find("title")

	slot7_1 = function()
		setActive(slot3_1, slot2_1 == slot1_0 and not slot0_1.isOpenSubPage)
		setActive(slot4_1, slot2_1 == slot1_0 and slot0_1.isOpenSubPage)
		setActive(slot5_1, slot2_1 == slot2_0 or slot2_1 == slot3_0)
	end

	onButton(slot0_1, slot3_1, function ()
		slot0_1.animationPlayer:Stop()
		slot0_1.animationPlayer:Play("open_sub_page")
		slot0_1:UpdateChapterWays()

		slot0_1.isOpenSubPage = true

		slot7_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot4_1, function ()
		slot0_1.animationPlayer:Stop()
		slot0_1.animationPlayer:Play("close_sub_page")

		slot0_1.isOpenSubPage = false

		slot7_1()
	end, SFX_PANEL)
	slot7_1()
	onButton(slot0_1, slot5_1, function ()
		if slot2_1 == slot2_0 then
			slot0_1:GoTechScene()
		elseif slot2_1 == slot3_0 then
			slot0_1:GoShopScene()
		end
	end, SFX_PANEL)
	setText(slot6, slot4_0[slot2_1])
end

slot0_0.UpdateChapterWays = function(slot0_1)
	local slot2_1
	slot2_1 = getProxy(EquipmentProxy):GetObtainWay4EquipmentDesign(slot0_1.designId)[1]

	slot0_1.uiChapterWayList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1]

			setScrollText(slot2:Find("mask/Text"), i18n("equipment_design_chapter") .. ":" .. pg.chapter_template[slot3_2].name)
			onButton(slot0_1, slot2:Find("skip_btn"), function ()
				slot0_1:GoChapterScene(slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uiChapterWayList:align(#slot2_1)
end

slot0_0.GoChapterScene = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = pg.chapter_template[slot1]

	if slot2.act_id ~= 0 and slot2.act_id ~= 100001 then
		slot3 = getProxy(ActivityProxy):RawGetActivityById(slot2.act_id)

		if not slot3 or slot3:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_notStartOrEnd"))

			return
		end

		slot4, slot5 = chapterProxy:getLastMapForActivity()

		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
			chapterId = slot5,
			mapIdx = slot4
		})

		return
	end

	slot4 = getProxy(ChapterProxy):getChapterById(slot1)

	if not slot4 or not slot4:isUnlock() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("battle_levelScene_chapter_lock"))

		return
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
		chapterId = slot1,
		mapIdx = slot2.map
	})
end

slot0_0.GoTechScene = function(slot0)
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.TECHNOLOGY)
end

slot0_0.GoShopScene = function(slot0)
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
		warp = ShopConst.TYPE_FRAGMENT,
		type = ShopConst.SHOP_TYPE.SUPPLY
	})
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
