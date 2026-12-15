local slot0_0
slot0_0 = class("ALYAwardPage", import("..CoreActivityPage"))

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.AD = slot1:Find("AD")
	slot2 = slot0_1.AD
	slot2 = slot0_1.AD
	slot2 = slot0_1.AD
	slot2 = slot0_1.AD
	slot0_1.table_Top = {
		slot2:Find("tabs/top_1"),
		slot2:Find("tabs/top_2"),
		slot2:Find("tabs/top_3"),
		slot2:Find("tabs/top_4")
	}
	slot1 = slot0_1.AD
	slot0_1.btn = slot1:Find("btn")
	slot1 = slot0_1.btn
	slot0_1.furmiturebtn = slot1:Find("furmiturebtn")
	slot1 = slot0_1.btn
	slot0_1.commemoratebtn = slot1:Find("commemoratebtn")
	slot1 = slot0_1.btn
	slot0_1.equipmentbtn = slot1:Find("equipmentbtn")
	slot1 = slot0_1.furmiturebtn
	slot1 = slot1:Find("left/Title")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()

	slot1 = slot0_1.commemoratebtn
	slot1 = slot1:Find("left/Title")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()

	slot1 = slot0_1.equipmentbtn
	slot1 = slot1:Find("left/Title")
	slot1 = slot1:GetComponent(typeof(Image))

	slot1:SetNativeSize()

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

	setText(slot0_1.Title, i18n("brs_reward_tip_1"))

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

slot0_0.OnDataSetting = function(slot0)
	slot0.guideConfig = pg.activity_limit_item_guide

	slot0:BuildDatas()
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
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
			show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL,
			drop_type = slot1_1.equipskin_box_link.drop_type,
			drop_id = slot1_1.equipskin_box_link.drop_id,
			count = count,
			skipable_list = slot1_1.equipskin_box_link.list
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	triggerToggle(slot0.table_Top[slot0.pageIndex or 1], true)
end

slot0_0.ResetTop = function(slot0)
	for slot4 = 1, #slot0.table_Top do
		setText(slot0.AD:Find("tabs/top_" .. slot4 .. "/Label"), i18n("yumia_award_" .. slot4))
		setTextColor(slot0.AD:Find("tabs/top_" .. slot4 .. "/Label"), Color.NewHex("cfcfcf"))
	end
end

slot0_0.InitData = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.table_Top) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.pageIndex = slot4_1

				onDelayTick(function ()
					slot0_1:DataList(slot4_1)
				end, 0.08)
				slot0_1:ResetTop()
				setTextColor(slot0_1.AD:Find("tabs/top_" .. slot4_1 .. "/Label"), Color.NewHex("0a2e31"))
			end
		end, SFX_PANEL)
	end
end

slot0_0.DataList = function(slot0, slot1)
	slot0.showDataList = {}

	for slot5, slot6 in ipairs(slot0.dataList) do
		if slot0.guideConfig[slot6.id].type == 3 and slot1 == 1 then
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
			return slot0.count < slot0.config.count and 0 or 1
		end,
		function (slot0)
			return slot0.config.order
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0:ShowCharaPage()
end

slot0_0.ShowCharaPage = function(slot0_1)
	slot0_1.award = slot0_1.AD:Find("tpl")
	slot0_1.count = slot0_1.AD:Find("item_list/content")
	slot0_1.tabsList = UIItemList.New(slot0_1.count, slot0_1.award)

	slot0_1.tabsList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:OnUpdateItem(slot1, slot2)
		end
	end)
	slot0_1.tabsList:align(#slot0_1.showDataList)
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
	setText(slot2:Find("owner/title"), i18n("collect_page_got"))
	setText(slot2:Find("owner/Text"), slot3_1.count)
	setText(slot2:Find("owner/number"), "/" .. slot3_1.config.count)

	slot6 = slot3_1.count > 0 and slot3_1.config.count <= slot3_1.count
	GetOrAddComponent(slot2:Find("owner"), typeof(CanvasGroup)).alpha = slot6 and 0.5 or 1

	setActive(slot2:Find("got"), slot6)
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
	setText(slot0_1.boxNumTip, i18n("word_got") .. "：")

	if slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL then
		setText(slot0_1.boxNumText, "<color=#FCFCE8>" .. slot1_1.count .. "</color>")
	elseif slot1_1.show_type == Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT then
		setText(slot0_1.boxNumText, "<color=#FCFCE8>" .. slot1_1.count .. "</color>/" .. (slot1_1.count_limit or 0))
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

slot0_0.DoSkip = function(slot0, slot1, slot2)
	if slot1 == Msgbox4LinkCollectGuide.SKIP_TYPE_SCENE then
		pg.m02:sendNotification(GAME.GO_SCENE, slot2[1], slot2[2] or {})
	elseif slot1 == Msgbox4LinkCollectGuide.SKIP_TYPE_ACTIVITY then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = slot2
		})
	end
end

slot0_0.showBoxPanel = function(slot0, slot1)
	setActive(slot0.boxTF, slot1)

	if slot1 == true then
		pg.UIMgr.GetInstance():BlurPanel(slot0.boxTF)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.boxTF, slot0._tf)
	end
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.boxTF, slot0._tf)
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
