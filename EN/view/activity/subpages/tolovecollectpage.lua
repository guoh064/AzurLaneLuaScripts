local slot0_0
slot0_0 = class("ToloveCollectPage", import(".TemplatePage.LinkCollectTemplatePage"))
slot0_0.SKIP_TYPE_MINIGAME = 7

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	slot0:findUI()
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	slot0:rewriteEquipSkinBtn()
end

slot0_0.findUI = function(slot0_1)
	setImageRaycastTarget(slot0_1.content:Find("tpl/Frame"), false)

	slot0_1.boxTF = slot0_1._tf:Find("Box")
	slot0_1.boxBG = slot0_1.boxTF:Find("BG")
	slot0_1.panel = slot0_1.boxTF:Find("Panel")
	slot0_1.infoTF = slot0_1.panel:Find("Info")
	slot0_1.boxCloseBtn = slot0_1.infoTF:Find("CloseBtn")
	slot0_1.boxIconTF = slot0_1.infoTF:Find("Icon/Mask/IconTpl")
	slot0_1.boxNameText = slot0_1.infoTF:Find("NameText")
	slot0_1.boxNumTF = slot0_1.infoTF:Find("Num")
	slot0_1.boxNumTip = slot0_1.boxNumTF:Find("Text")
	slot0_1.boxNumText = slot0_1.boxNumTF:Find("NumText")
	slot0_1.boxDescText = slot0_1.infoTF:Find("DescText")
	slot0_1.boxSrcText = slot0_1.infoTF:Find("SrcText")

	onButton(slot0_1, slot0_1.boxBG, function ()
		slot0_1:showBoxPanel(false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.boxCloseBtn, function ()
		slot0_1:showBoxPanel(false)
	end, SFX_PANEL)

	slot0_1.boxSrcContent = slot0_1.panel:Find("Content")
	slot0_1.boxSrcTpl = slot0_1.boxSrcContent:Find("SrcTpl")

	GetComponent(slot0_1.btnList:Find("furniture_theme/Title"), "Image"):SetNativeSize()
	GetComponent(slot0_1.btnList:Find("equip_skin_box/Title"), "Image"):SetNativeSize()
	GetComponent(slot0_1.btnList:Find("medal/Title"), "Image"):SetNativeSize()
end

slot0_0.rewriteEquipSkinBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.equipSkinBoxBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.activity:getConfig("config_client")
		slot1 = Drop.New({
			type = slot0.equipskin_box_link.drop_type,
			id = slot0.equipskin_box_link.drop_id
		}):getOwnedCount()

		slot0_1:updateBoxPanel({
			type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
			show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_NORMAL,
			drop_type = slot0.equipskin_box_link.drop_type,
			drop_id = slot0.equipskin_box_link.drop_id,
			count = slot1,
			skipable_list = slot0.equipskin_box_link.list
		})
		slot0_1:showBoxPanel(true)
	end, SFX_PANEL)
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
	setText(slot0_1.boxNumTip, i18n("word_own1"))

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
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
						id = slot5_2
					})
				elseif slot4_2 == slot0_0.SKIP_TYPE_MINIGAME then
					pg.m02:sendNotification(GAME.GO_MINI_GAME, slot5_2[1])
				end

				slot0_1:showBoxPanel(false)
			end, SFX_PANEL)
			Canvas.ForceUpdateCanvases()
		end
	end)
end

slot0_0.showBoxPanel = function(slot0, slot1)
	setActive(slot0.boxTF, slot1)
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
	setText(slot2:Find("owner/number"), slot3_1.count .. "/" .. slot3_1.config.count)

	slot6 = slot3_1.count > 0 and slot3_1.config.count <= slot3_1.count
	GetOrAddComponent(slot2:Find("owner"), typeof(CanvasGroup)).alpha = slot6 and 0.5 or 1

	setActive(slot2:Find("got"), slot6)
	setActive(slot2:Find("new"), slot3_1.config.is_new == "1")
end

return slot0_0
