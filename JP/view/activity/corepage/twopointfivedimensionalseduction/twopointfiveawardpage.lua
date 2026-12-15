local slot0_0, slot1_0
slot0_0 = class("TwoPointFiveAwardPage", import("view.activity.CorePage.CoreActivityPage"))
slot0_0.roleName1 = "twopointfive_role_name_1"
slot0_0.roleName2 = "twopointfive_role_name_2"

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.AD = slot1:Find("AD")
	slot0_1.table_Top = {
		slot0_1.AD:Find("tabs/top_1"),
		slot0_1.AD:Find("tabs/top_2"),
		slot0_1.AD:Find("tabs/top_3"),
		slot0_1.AD:Find("tabs/top_4")
	}
	slot0_1.table_local = {
		"nier_award_char",
		"nier_award_furniture",
		"nier_award_equip_skin",
		"nier_award_sp_equip"
	}
	slot0_1.bg_1 = slot0_1.AD:Find("bg_1")
	slot0_1.bg_2 = slot0_1.AD:Find("bg_2")
	slot0_1.boxTF = slot0_1._tf:Find("Box")
	slot0_1.boxBG = slot0_1.boxTF:Find("BG")
	slot0_1.panel = slot0_1.boxTF:Find("Panel")
	slot0_1.infoTF = slot0_1.panel:Find("Info")
	slot0_1.boxCloseBtn = slot0_1.infoTF:Find("CloseBtn")
	slot0_1.Title = slot0_1.infoTF:Find("Title")

	setText(slot0_1.Title, i18n("brs_reward_tip_1"))

	slot0_1.boxIconTF = slot0_1.infoTF:Find("Icon/Mask/IconTpl")
	slot0_1.boxNameText = slot0_1.infoTF:Find("NameText")
	slot0_1.boxNumTF = slot0_1.infoTF:Find("Num")
	slot0_1.boxNumTip = slot0_1.boxNumTF:Find("Text")
	slot0_1.boxNumText = slot0_1.boxNumTF:Find("NumText")
	slot0_1.boxDescText = slot0_1.infoTF:Find("DescText")
	slot0_1.boxSrcText = slot0_1.infoTF:Find("SrcText")
	slot0_1.boxSrcContent = slot0_1.panel:Find("Content")
	slot0_1.boxSrcTpl = slot0_1.boxSrcContent:Find("SrcTpl")
	slot0_1.boxOpen = false

	onButton(slot0_1, slot0_1.boxBG, function ()
		slot0_1:showBoxPanel(false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.boxCloseBtn, function ()
		slot0_1:showBoxPanel(false)
	end, SFX_PANEL)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.boxTF)
end

slot0_0.OnDataSetting = function(slot0)
	slot0.guideConfig = pg.activity_limit_item_guide

	slot0:BuildDatas()
end

slot0_0.BuildDatas = function(slot0)
	local slot7
	slot1 = pg.activity_limit_item_guide.get_id_list_by_activity[slot0.activity.id]
	slot5 = slot0.activity.id

	assert(slot1, "activity_limit_item_guide not exist activity id: " .. slot5)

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

slot0_0.OnFirstFlush = function(slot0)
	slot0:InitData()
	slot0:Hx4Channel()
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateView()
end

slot0_0.InitData = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.table_Top) do
		setText(slot5:Find("on/Text"), i18n(slot0_1.table_local[slot4_1]))
		setText(slot5:Find("off/Text"), i18n(slot0_1.table_local[slot4_1]))
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.pageIndex = slot4_1

				SetActive(slot0_1.bg_1, slot4_1 == 1)
				SetActive(slot0_1.bg_2, slot4_1 ~= 1)
				slot0_1:DataList(slot4_1)
				setActive(slot0_1.table_Top[slot4_1]:Find("off"), false)
			else
				setActive(slot0_1.table_Top[slot4_1]:Find("off"), true)
			end
		end, SFX_PANEL)
	end
end

slot0_0.UpdateView = function(slot0)
	for slot4 = 1, #slot0.table_Top do
		setText(slot0.table_Top[slot4]:Find("on/label"), slot0:OnGetCount(slot4) .. "/" .. slot0:OnCount(slot4))
		setText(slot0.table_Top[slot4]:Find("off/label"), slot0:OnGetCount(slot4) .. "/" .. slot0:OnCount(slot4))
	end

	triggerToggle(slot0.table_Top[slot0.pageIndex or 1], true)
end

slot0_0.DataList = function(slot0, slot1)
	slot0.showDataList = {}

	for slot5, slot6 in ipairs(slot0.dataList) do
		if slot0.guideConfig[slot6.id].type == 4 and slot1 == 1 then
			table.insert(slot0.showDataList, slot6)
		elseif slot0.guideConfig[slot6.id].type == 5 and slot1 == 2 then
			table.insert(slot0.showDataList, slot6)
		elseif slot0.guideConfig[slot6.id].type == 9 and slot1 == 3 then
			table.insert(slot0.showDataList, slot6)
		elseif slot0.guideConfig[slot6.id].type == 21 and slot1 == 4 then
			table.insert(slot0.showDataList, slot6)
		end
	end

	table.sort(slot0.showDataList, CompareFuncs({
		function (slot0)
			return slot0.config.order
		end,
		function (slot0)
			return slot0.id
		end
	}))

	if slot1 == 1 then
		slot0:ShowSitePage()
	elseif slot1 == 2 or slot1 == 3 or slot1 == 4 then
		slot0:ShowCharaPage()
	end
end

slot0_0.OnCount = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.dataList) do
		if slot0.guideConfig[slot7.id].type == 4 and slot1 == 1 then
			table.insert(slot2, slot7)
		elseif slot0.guideConfig[slot7.id].type == 5 and slot1 == 2 then
			table.insert(slot2, slot7)
		elseif slot0.guideConfig[slot7.id].type == 9 and slot1 == 3 then
			table.insert(slot2, slot7)
		elseif slot0.guideConfig[slot7.id].type == 21 and slot1 == 4 then
			table.insert(slot2, slot7)
		end
	end

	return #slot2
end

slot0_0.OnGetCount = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.dataList) do
		if slot0.guideConfig[slot7.id].type == 4 and slot1 == 1 then
			if tobool(getProxy(CollectionProxy):getShipGroup(pg.ship_data_template[Drop.New({
				type = slot7.config.type,
				id = slot7.config.drop_id
			}).id].group_type)) then
				slot2 = slot2 + 1
			end
		elseif slot0.guideConfig[slot7.id].type == 5 and slot1 == 2 then
			if slot7.count == slot7.config.count then
				slot2 = slot2 + 1
			end
		elseif slot0.guideConfig[slot7.id].type == 9 and slot1 == 3 then
			if slot7.count == slot7.config.count then
				slot2 = slot2 + 1
			end
		elseif slot0.guideConfig[slot7.id].type == 21 and slot1 == 4 and slot7.count == slot7.config.count then
			slot2 = slot2 + 1
		end
	end

	return slot2
end

slot0_0.ShowSitePage = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot22
	slot1 = slot0.showDataList[1].config.drop_id
	slot2 = slot0.bg_1:Find("Role_left")
	slot3 = slot2:Find("lock_bg")
	slot4 = slot2:Find("name_bg/mask/name")
	slot5 = slot2:Find("get")
	slot6 = slot2:Find("notget")
	slot7 = Drop.New({
		type = slot0.showDataList[1].config.type,
		id = slot0.showDataList[1].config.drop_id
	})

	warning("yzh---left", slot7.id, slot7:getName())

	slot8 = slot7:getName()
	slot11 = tobool(getProxy(CollectionProxy):getShipGroup(pg.ship_data_template[slot7.id].group_type))

	SetActive(slot3, not slot11)
	SetActive(slot5, slot11)
	SetActive(slot6, not slot11)
	setScrollText(slot4, i18n(slot0_0.roleName1))

	slot12 = slot0.bg_1:Find("Role_right")
	slot13 = slot12:Find("lock_bg")
	slot14 = slot12:Find("name_bg/mask/name")
	slot15 = slot12:Find("get")
	slot16 = slot12:Find("notget")
	slot17 = slot0.showDataList[2].config.drop_id
	slot18 = Drop.New({
		type = slot0.showDataList[2].config.type,
		id = slot0.showDataList[2].config.drop_id
	})
	slot19 = slot18:getName()

	warning("yzh---right", slot18.id, slot18:getName())

	slot22 = tobool(getProxy(CollectionProxy):getShipGroup(pg.ship_data_template[slot18.id].group_type))

	SetActive(slot16, not slot22)
	SetActive(slot15, slot22)
	SetActive(slot13, not slot22)
	setScrollText(slot14, i18n(slot0_0.roleName2))
end

slot0_0.ShowCharaPage = function(slot0_1)
	slot0_1.award = slot0_1.bg_2:Find("tpl")
	slot0_1.count = slot0_1.bg_2:Find("count")
	slot0_1.tabsList = UIItemList.New(slot0_1.count, slot0_1.award)

	slot0_1.tabsList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:OnUpdateItem(slot1, slot2, data)
		end
	end)
	slot0_1.tabsList:align(#slot0_1.showDataList)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot7, slot3_1
	slot3_1 = slot0_1.showDataList[slot1 + 1]
	slot4 = slot2:Find("icon_mask/icon")

	updateDrop(slot4, {
		type = slot3_1.config.type,
		id = slot3_1.config.drop_id
	})
	onButton(slot0_1, slot4, function ()
		slot0_1:updateBoxPanel({
			type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
			show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT,
			drop_type = slot3_1.config.type,
			drop_id = slot3_1.config.drop_id,
			count = slot3_1.count,
			count_limit = slot3_1.config.count,
			skipable_list = slot3_1.config.link_params
		})
		slot0_1:showBoxPanel(true)
	end, SFX_PANEL)

	slot7 = slot2:Find("name_mask/name")

	changeToScrollText(slot7, Drop.New({
		type = slot3_1.config.type,
		id = slot3_1.config.drop_id
	}):getName())
	setText(slot2:Find("owner/number"), slot3_1.count .. "/" .. slot3_1.config.count)

	GetOrAddComponent(slot2:Find("owner"), typeof(CanvasGroup)).alpha = slot3_1.count == slot3_1.config.count and 0.5 or 1

	setActive(slot2:Find("got"), slot3_1.count == slot3_1.config.count)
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
	setText(slot0_1.boxNumTip, i18n("word_got"))

	if slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL then
		setText(slot0_1.boxNumText, slot1_1.count)
	elseif slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT then
		setText(slot0_1.boxNumText, slot1_1.count .. "/" .. (slot1_1.count_limit or 0))
	end

	UIItemList.StaticAlign(slot0_1.boxSrcContent, slot0_1.boxSrcTpl, #slot1_1.skipable_list, function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2, slot5_2
			slot3 = slot1_1.skipable_list[slot1 + 1]
			slot4_2 = slot3[1]
			slot5_2 = slot3[2]

			changeToScrollText(slot2:Find("SrcText"), slot3[3])
			onButton(slot0_1, slot2:Find("GoBtn"), function ()
				if slot4_2 == Msgbox4LinkCollectGuide.SKIP_TYPE_SCENE then
					pg.m02:sendNotification(GAME.GO_SCENE, slot5_2[1], slot5_2[2] or {})
				elseif slot4_2 == Msgbox4LinkCollectGuide.SKIP_TYPE_ACTIVITY then
					slot0_1:emit(ActivityMediator.SELECT_ACTIVITY, slot5_2)
				end

				slot0_1:showBoxPanel(false)
			end, SFX_PANEL)
		end
	end)
end

slot0_0.showBoxPanel = function(slot0, slot1)
	slot0.boxOpen = slot1

	setActive(slot0.boxTF, slot1)
end

slot0_0.IsShowingPopWindow = function(slot0)
	return slot0.boxOpen == true
end

slot0_0.ClosePopWindow = function(slot0)
	if slot0.boxOpen then
		slot0:showBoxPanel(false)
	end
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.boxTF)
	slot0_0.super.OnDestroy(slot0)
end

slot1_0 = function(slot0)
	slot1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()

	return slot0._tf:Find("AD/bg_1/Role_right/hx_ch" .. slot1), slot0._tf:Find("AD/bg_1/Role_left/hx_ch" .. slot1)
end

slot0_0.Hx4Channel = function(slot0)
	local slot1, slot2
	slot1, slot2 = slot1_0(slot0)

	if not IsNil(slot1) then
		setActive(slot1, HXSet.isHx())
	end

	if not IsNil(slot2) then
		setActive(slot2, HXSet.isHx())
	end
end

return slot0_0
