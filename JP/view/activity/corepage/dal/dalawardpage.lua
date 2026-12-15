local slot0_0
slot0_0 = class("DALAwardPage", import("view.activity.CorePage.BRS.HeiYanAwardPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.AD = slot0._tf:Find("AD")
	slot0.furmiturebtn = slot0.AD:Find("btn/furmiturebtn")
	slot0.commemoratebtn = slot0.AD:Find("btn/commemoratebtn")
	slot0.equipmentbtn = slot0.AD:Find("btn/equipmentbtn")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1_1
	slot0_1:InitData()

	slot1_1 = slot0_1.activity
	slot1_1 = slot1_1:getConfig("config_client")

	onButton(slot0_1, slot0_1.furmiturebtn, function ()
		slot0_1:DoSkip(slot1_1.furniture_theme_link[1], slot1_1.furniture_theme_link[2])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.commemoratebtn, function ()
		slot0_1:DoSkip(slot1_1.medal_link[1], slot1_1.medal_link[2])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.equipmentbtn, function ()
		local slot0, slot1
		slot0 = Drop.New({
			type = slot1_1.equipskin_box_link.drop_type,
			id = slot1_1.equipskin_box_link.drop_id
		}):getOwnedCount()
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
			show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL,
			drop_type = slot1_1.equipskin_box_link.drop_type,
			drop_id = slot1_1.equipskin_box_link.drop_id,
			count = slot0,
			skipable_list = slot1_1.equipskin_box_link.list
		})
	end, SFX_PANEL)
end

slot0_0.InitData = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.table_Top) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.pageIndex = slot4_1

				SetActive(slot0_1.bg_1, false)
				SetActive(slot0_1.bg_2, true)
				slot0_1:DataList(slot4_1 + 1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.DataList = function(slot0, slot1)
	slot0.showDataList = {}

	for slot5, slot6 in ipairs(slot0.dataList) do
		if slot0.guideConfig[slot6.id].type == 3 and slot1 == 2 then
			table.insert(slot0.showDataList, slot6)
		elseif slot0.guideConfig[slot6.id].type == 21 and slot1 == 3 then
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
	slot0:ShowCharaPage()
end

slot0_0.OnAnimation = function(slot0, slot1)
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
		local slot0
		slot0 = {
			type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
			show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT,
			drop_type = slot3_1.config.type,
			drop_id = slot3_1.config.drop_id,
			count = slot3_1.count,
			count_limit = slot3_1.config.count,
			skipable_list = slot3_1.config.link_params
		}

		slot0_1:selectBoxbg(slot0)
		slot0_1:updateBoxPanel(slot0)
		slot0_1:showBoxPanel(true)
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
end

slot0_0.UpdateView = function(slot0)
	for slot4 = 1, #slot0.table_Top do
		if slot4 == 1 then
			setText(slot0.table_Top[slot4]:Find("type_image/name"), i18n("yumia_award_1"))
			setText(slot0.table_Top[slot4]:Find("on/name"), i18n("yumia_award_1"))
			setText(slot0.table_Top[slot4]:Find("on/name2"), i18n("dal_AwardPage_name_1"))
		elseif slot4 == 2 then
			setText(slot0.table_Top[slot4]:Find("type_image/name"), i18n("yumia_award_4"))
			setText(slot0.table_Top[slot4]:Find("on/name"), i18n("yumia_award_4"))
			setText(slot0.table_Top[slot4]:Find("on/name2"), i18n("dal_AwardPage_name_2"))
		end
	end

	triggerToggle(slot0.table_Top[slot0.pageIndex or 1], true)
end

slot0_0.selectBoxbg = function(slot0, slot1)
	if table.getCount(slot1.skipable_list) > 1 then
		setImageSprite(slot0.boxTF:Find("Panel/BG"), LoadSprite("ui/DALAwardPage_atlas", "box_bg2"), true)
	elseif table.getCount(slot1.skipable_list) == 1 then
		setImageSprite(slot0.boxTF:Find("Panel/BG"), LoadSprite("ui/DALAwardPage_atlas", "box_bg1"), true)
	end
end

slot0_0.RefreshCountText = function(slot0, slot1, slot2)
	setText(slot2:Find("owner/number"), slot1.count .. "/" .. slot1.config.count)
end

slot0_0.showBoxPanel = function(slot0, slot1)
	setActive(slot0.boxTF, slot1)

	if slot1 == true then
		pg.UIMgr.GetInstance():BlurPanel(slot0.boxTF)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.boxTF, slot0._tf)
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

slot0_0.OnDestroy = function(slot0)
	slot0:showBoxPanel(false)
end

return slot0_0
