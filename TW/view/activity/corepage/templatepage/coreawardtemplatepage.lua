local slot0_0
slot0_0 = class("CoreAwardTemplatePage", import("view.activity.CorePage.CoreActivityPage"))
slot0_0.DropType2Name = {
	[DROP_TYPE_EQUIP] = "equip",
	[DROP_TYPE_FURNITURE] = "furniture",
	[DROP_TYPE_EQUIPMENT_SKIN] = "equip_skin",
	[DROP_TYPE_SPWEAPON] = "special_weapon",
	[DROP_TYPE_SHIP] = "ship"
}

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.bg = slot1:Find("AD")
	slot1 = slot0_1.bg
	slot0_1.btnList = slot1:Find("btn_list")
	slot1 = slot0_1.bg
	slot0_1.itemPanel = slot1:Find("item_panel")
	slot1 = slot0_1.itemPanel
	slot0_1.togglesTF = slot1:Find("toggles")
	slot1 = slot0_1.itemPanel
	slot0_1.content = slot1:Find("item_list/content")
	slot3 = slot0_1.content
	slot0_1.itemList = UIItemList.New(slot0_1.content, slot3:Find("tpl"))
	slot2 = slot0_1.content

	setText(slot2:Find("tpl/owner/title"), i18n("collect_page_got"))

	slot1 = slot0_1._tf
	slot0_1.boxTF = slot1:Find("Box")
	slot1 = slot0_1.boxTF
	slot0_1.boxBG = slot1:Find("BG")
	slot1 = slot0_1.boxTF
	slot0_1.panel = slot1:Find("Panel")
	slot1 = slot0_1.panel
	slot0_1.infoTF = slot1:Find("Info")
	slot1 = slot0_1.infoTF
	slot0_1.boxCloseBtn = slot1:Find("CloseBtn")
	slot1 = slot0_1.infoTF
	slot0_1.Title = slot1:Find("Title")
	slot1 = slot0_1.infoTF
	slot0_1.boxIconTF = slot1:Find("Icon/Mask/IconTpl")
	slot1 = slot0_1.infoTF
	slot0_1.boxNameText = slot1:Find("NameText")
	slot1 = slot0_1.infoTF
	slot0_1.boxNumTF = slot1:Find("Num")
	slot1 = slot0_1.boxNumTF
	slot0_1.boxNumTip = slot1:Find("Text")
	slot1 = slot0_1.boxNumTF
	slot0_1.boxNumText = slot1:Find("NumText")
	slot1 = slot0_1.infoTF
	slot0_1.boxDescText = slot1:Find("DescText")
	slot1 = slot0_1.infoTF
	slot0_1.boxSrcText = slot1:Find("SrcText")
	slot1 = slot0_1.panel
	slot0_1.boxSrcContent = slot1:Find("Content")
	slot1 = slot0_1.boxSrcContent
	slot0_1.boxSrcTpl = slot1:Find("SrcTpl")

	onButton(slot0_1, slot0_1.boxBG, function ()
		slot0_1:showBoxPanel(false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.boxCloseBtn, function ()
		slot0_1:showBoxPanel(false)
	end, SFX_PANEL)
end

slot0_0.OnDataSetting = function(slot0)
	slot0.guideConfig = pg.activity_limit_item_guide

	slot0:BuildDatas()
end

slot0_0.BuildDatas = function(slot0)
	local slot7
	slot1 = pg.activity_limit_item_guide.get_id_list_by_activity[slot0.activity.id] or {}
	slot0.dataList = {}

	for slot5, slot6 in ipairs(slot1) do
		slot7 = {
			id = slot6
		}
		slot7.config = slot0.guideConfig[slot7.id]
		slot7.count = slot0.activity:getKVPList(1, slot7.id)

		if slot7.config.count_storage == 1 then
			slot7.count = Drop.New({
				type = slot7.config.type,
				id = slot7.config.drop_id
			}):getOwnedCount()
		end

		table.insert(slot0.dataList, slot7)
	end
end

slot0_0.GetTogglesDropTypes = function(slot0)
	return {
		DROP_TYPE_EQUIP,
		DROP_TYPE_FURNITURE,
		DROP_TYPE_EQUIPMENT_SKIN,
		DROP_TYPE_SPWEAPON
	}
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:OnUpdateItem(slot1, slot2)
		end
	end)
	slot0_1:AddTogglesListener()
	slot0_1:AddSpecialBtnListener()

	slot0_1.curPage = slot0_1.curPage or slot0_1:GetTogglesDropTypes()[1]

	triggerToggle(slot0_1.toggles[slot0_1.curPage], true)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:BuildDatas()
	slot0:UpdatePage(slot0.curPage)
end

slot0_0.AddTogglesListener = function(slot0_1)
	local slot1, slot7, slot8
	slot0_1.toggles = {}
	slot1 = slot0_1:GetTogglesDropTypes()

	assert(#slot1 == slot0_1.togglesTF.childCount, "dropType数量与togglesTF子节点数不匹配")

	for slot5, slot6_1 in ipairs(slot1) do
		slot7 = type(slot6_1) == "table" and slot6_1[1]
		slot7 = slot7 or slot6_1
		slot8 = slot0_1.togglesTF:Find(slot0_0.DropType2Name[slot7])

		onToggle(slot0_1, slot8, function (slot0)
			if slot0 then
				slot0_1:UpdatePage(slot6_1)
			end
		end, SFX_PANEL)

		slot0_1.toggles[slot7] = slot8
	end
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
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
				show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL,
				drop_type = slot1_1.equipskin_box_link.drop_type,
				drop_id = slot1_1.equipskin_box_link.drop_id,
				count = slot2_1,
				skipable_list = slot1_1.equipskin_box_link.list
			})
		end, SFX_PANEL)
	end
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot6, slot7, slot3_1
	slot3_1 = slot0_1.showDataList[slot1 + 1]
	slot4 = slot2:Find("icon_mask/icon")

	updateDrop(slot4, {
		type = slot3_1.config.type,
		id = slot3_1.config.drop_id
	})
	onButton(slot0_1, slot4, function ()
		slot0_1:OnClickItem(slot3_1)
	end, SFX_PANEL)

	slot7 = slot2:Find("name_mask/name")

	changeToScrollText(slot7, Drop.New({
		type = slot3_1.config.type,
		id = slot3_1.config.drop_id
	}):getName())
	slot0_1:RefreshCountText(slot3_1, slot2)

	slot6 = slot3_1.count > 0 and slot3_1.config.count <= slot3_1.count
	GetOrAddComponent(slot2:Find("owner"), typeof(CanvasGroup)).alpha = slot6 and 0.5 or 1

	setActive(slot2:Find("got"), slot6)
	setActive(slot2:Find("new"), slot3_1.config.is_new == "1")
end

slot0_0.RefreshCountText = function(slot0, slot1, slot2)
	setText(slot2:Find("owner/number"), slot1.count .. (slot1.config.count > 0 and "/" .. slot1.config.count or ""))
end

slot0_0.OnClickItem = function(slot0, slot1)
	slot0:updateBoxPanel({
		type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
		show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT,
		drop_type = slot1.config.type,
		drop_id = slot1.config.drop_id,
		count = slot1.count,
		count_limit = slot1.config.count,
		skipable_list = slot1.config.link_params
	})
	slot0:showBoxPanel(true)
end

slot0_0.UpdatePage = function(slot0, slot1)
	local slot2
	slot2 = type(slot1) ~= "table" and {
		slot1
	}
	slot2 = slot2 or slot1
	slot0.curPage = slot2[1]
	slot0.showDataList = {}

	for slot6, slot7 in ipairs(slot0.dataList) do
		if table.contains(slot2, slot0.guideConfig[slot7.id].type) then
			table.insert(slot0.showDataList, slot7)
		end
	end

	table.sort(slot0.showDataList, CompareFuncs({
		function (slot0)
			return slot0.count < slot0.config.count and 0 or 1
		end,
		function (slot0)
			return slot0.config.order
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0.itemList:align(#slot0.showDataList)
end

slot0_0.updateBoxPanel = function(slot0_1, slot1_1)
	local slot2
	slot2 = Drop.New({
		type = slot1_1.drop_type,
		id = slot1_1.drop_id
	})

	updateDrop(slot0_1.boxIconTF, slot2)
	changeToScrollText(slot0_1.boxNameText, slot2.cfg.name)
	setText(slot0_1.boxDescText, SwitchSpecialChar(slot2.desc))
	setText(slot0_1.boxNumTip, i18n("collect_page_got"))

	if slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL then
		setText(slot0_1.boxNumText, slot1_1.count)
	elseif slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT then
		setText(slot0_1.boxNumText, string.format("%s<color=#735d54>/%s</color>", slot1_1.count, slot1_1.count_limit or 0))
	end

	UIItemList.StaticAlign(slot0_1.boxSrcContent, slot0_1.boxSrcTpl, #slot1_1.skipable_list, function (slot0, slot1, slot2)
		local slot3, slot7
		if slot0 == UIItemList.EventUpdate then
			local slot4_2, slot5_2
			slot3 = slot1_1.skipable_list[slot1 + 1]
			slot4_2 = slot3[1]
			slot5_2 = slot3[2]

			changeToScrollText(slot2:Find("SrcText"), slot3[3])

			slot7 = slot2:Find("GoBtn")

			setText(slot7:Find("go"), i18n("brs_reward_tip_2"))
			onButton(slot0_1, slot7, function ()
				slot0_1:DoSkip(slot4_2, slot5_2)
				slot0_1:showBoxPanel(false)
			end, SFX_PANEL)
		end
	end)
end

slot0_0.showBoxPanel = function(slot0, slot1)
	setActive(slot0.boxTF, slot1)

	if slot1 == true then
		pg.UIMgr.GetInstance():BlurPanel(slot0.boxTF)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.boxTF)
	end
end

slot0_0.DoSkip = function(slot0, slot1, slot2)
	if slot1 == Msgbox4LinkCollectGuide.SKIP_TYPE_SCENE then
		pg.m02:sendNotification(GAME.GO_SCENE, slot2[1], slot2[2] or {})
	elseif slot1 == Msgbox4LinkCollectGuide.SKIP_TYPE_ACTIVITY then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = slot2
		})
	end
end

return slot0_0
