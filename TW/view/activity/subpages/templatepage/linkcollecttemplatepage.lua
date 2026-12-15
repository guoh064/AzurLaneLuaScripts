local slot0_0
slot0_0 = class("LinkCollectTemplatePage", import("view.base.BaseActivityPage"))
slot0_0.DropType2Name = {
	[DROP_TYPE_EQUIP] = "equip",
	[DROP_TYPE_FURNITURE] = "furniture",
	[DROP_TYPE_EQUIPMENT_SKIN] = "equip_skin",
	[DROP_TYPE_SPWEAPON] = "special_weapon"
}

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.btnList = slot0.bg:Find("btn_list")
	slot0.itemPanel = slot0.bg:Find("item_panel")
	slot0.togglesTF = slot0.itemPanel:Find("toggles")
	slot0.content = slot0.itemPanel:Find("item_list/content")
	slot0.itemList = UIItemList.New(slot0.content, slot0.content:Find("tpl"))

	setText(slot0.content:Find("tpl/owner/title"), i18n("collect_page_got"))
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
	local slot1, slot7
	slot0_1.toggles = {}
	slot1 = slot0_1:GetTogglesDropTypes()

	assert(#slot1 == slot0_1.togglesTF.childCount, "dropType数量与togglesTF子节点数不匹配")

	for slot5, slot6_1 in ipairs(slot1) do
		slot7 = slot0_1.togglesTF
		slot7 = slot7:Find(slot0_0.DropType2Name[slot6_1])

		onToggle(slot0_1, slot7, function (slot0)
			if slot0 then
				slot0_1:UpdatePage(slot6_1)
			end
		end, SFX_PANEL)

		slot0_1.toggles[slot6_1] = slot7
	end
end

slot0_0.AddSpecialBtnListener = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.activity:getConfig("config_client")
	slot0_1.furnitureThemeBtn = slot0_1.btnList:Find("furniture_theme")

	if slot0_1.furnitureThemeBtn and slot1_1.furniture_theme_link then
		onButton(slot0_1, slot0_1.furnitureThemeBtn, function ()
			slot0_1:DoSkip(slot1_1.furniture_theme_link[1], slot1_1.furniture_theme_link[2])
		end, SFX_PANEL)
	end

	slot0_1.medalBtn = slot0_1.btnList:Find("medal")

	if slot0_1.medalBtn and slot1_1.medal_link then
		onButton(slot0_1, slot0_1.medalBtn, function ()
			slot0_1:DoSkip(slot1_1.medal_link[1], slot1_1.medal_link[2])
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
	setText(slot2:Find("owner/number"), slot3_1.count .. "/" .. slot3_1.config.count)

	slot6 = slot3_1.count > 0 and slot3_1.config.count <= slot3_1.count
	GetOrAddComponent(slot2:Find("owner"), typeof(CanvasGroup)).alpha = slot6 and 0.5 or 1

	setActive(slot2:Find("got"), slot6)
	setActive(slot2:Find("new"), slot3_1.config.is_new == "1")
end

slot0_0.OnClickItem = function(slot0, slot1)
	local slot2
	slot2 = pg.MsgboxMgr.GetInstance()

	slot2:ShowMsgBox({
		type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
		show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT,
		drop_type = slot1.config.type,
		drop_id = slot1.config.drop_id,
		count = slot1.count,
		count_limit = slot1.config.count,
		skipable_list = slot1.config.link_params
	})
end

slot0_0.UpdatePage = function(slot0, slot1)
	slot0.curPage = slot1
	slot0.showDataList = {}

	for slot5, slot6 in ipairs(slot0.dataList) do
		if slot0.guideConfig[slot6.id].type == slot1 then
			table.insert(slot0.showDataList, slot6)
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

slot0_0.DoSkip = function(slot0, slot1, slot2)
	if slot1 == 2 then
		pg.m02:sendNotification(GAME.GO_SCENE, slot2[1], slot2[2] or {})
	elseif slot1 == 3 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = slot2
		})
	end
end

return slot0_0
