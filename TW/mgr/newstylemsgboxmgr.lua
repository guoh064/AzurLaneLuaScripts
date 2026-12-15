local slot0_0, slot1_0
pg = pg or {}
slot0_0 = pg
slot1_0 = singletonClass("NewStyleMsgboxMgr")
slot0_0.NewStyleMsgboxMgr = slot1_0
slot1_0.TYPE_MSGBOX = 1
slot1_0.TYPE_DROP = 2
slot1_0.TYPE_DROP_CLIENT = 3
slot1_0.TYPE_COMMON_MSGBOX = 4
slot1_0.TYPE_COMMON_HELP = 5
slot1_0.TYPE_COMMON_DROP = 6
slot1_0.TYPE_COMMON_ITEMS = 7
slot1_0.TYPE_SHIP_PREVIEW = 8
slot1_0.TYPE_COMMON_SHOPPING = 9
slot1_0.TYPE_LOVE_LETTER_LEVEL_REWARD = 10
slot1_0.UI_NAME_DIC = {
	[slot1_0.TYPE_MSGBOX] = "DormStyleMsgboxUI",
	[slot1_0.TYPE_DROP] = "DormStyleDropMsgboxUI",
	[slot1_0.TYPE_DROP_CLIENT] = "DormStyleDropMsgboxUI",
	[slot1_0.TYPE_COMMON_MSGBOX] = "NewStyleMsgboxUI",
	[slot1_0.TYPE_COMMON_HELP] = "NewStyleHelpMsgboxUI",
	[slot1_0.TYPE_COMMON_DROP] = "NewStyleDropMsgboxUI",
	[slot1_0.TYPE_COMMON_ITEMS] = "NewStyleItemsMsgboxUI",
	[slot1_0.TYPE_SHIP_PREVIEW] = "ShipPreviewUI",
	[slot1_0.TYPE_COMMON_SHOPPING] = "NewStyleShoppingMsgboxUI",
	[slot1_0.TYPE_LOVE_LETTER_LEVEL_REWARD] = "NewStyleLoveLetterRewardMsgboxUI"
}
slot1_0.BUTTON_TYPE = {
	blue = "btn_confirm",
	shopping = "btn_shopping",
	gray = "btn_cancel",
	confirm = "btn_confirm",
	cancel = "btn_cancel"
}
slot1_0.RES_LIST = {
	diamond = {
		"ui/commonui_atlas",
		"res_diamond"
	},
	gold = {
		"ui/commonui_atlas",
		"res_gold"
	},
	res_oil = {
		"ui/commonui_atlas",
		"res_oil"
	},
	guildicon = {
		"ui/share/msgbox_atlas",
		"res_guildicon"
	},
	world_money = {
		"ui/share/world_common_atlas",
		"res_Whuobi"
	},
	port_money = {
		"ui/share/world_common_atlas",
		"res_Wzhaungbeibi"
	},
	world_boss = {
		"props/100000",
		""
	}
}
slot1_0.COLOR_MAP = {
	["#[Ff][Ff][Dd][Ee]38"] = "#ffa944",
	["#92[Ff][Cc]63"] = "#238c40",
	["#6[Dd][Dd]329"] = "#238c40"
}

slot1_0.GetLoader = function(slot0)
	return slot0_0.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot1_0.Init = function(slot0_1, slot1)
	local slot2
	print("initializing new style msgbox manager...")

	slot0_1.showList = {}
	slot0_1.rtDic = {}
	slot0_1.richTextSprites = {}
	slot2 = {}

	for slot6_1, slot7_1 in pairs(slot1_0.RES_LIST) do
		table.insert(slot2, function (slot0_2)
			slot0_1:GetLoader():GetAsset(slot7_1[1], slot7_1[2], typeof(Sprite), true, function (slot0)
				slot0_1.richTextSprites[slot6_1] = slot0

				slot0_2()
			end)
		end)
	end

	parallelAsync(slot2, slot1)
end

slot1_0.Show = function(slot0, ...)
	table.insert(slot0.showList, packEx(...))

	if #slot0.showList == 1 then
		slot0:DoShow(unpackEx(slot0.showList[1]))
	end
end

slot1_0.DeepShow = function(slot0, ...)
	if #slot0.showList == 0 then
		slot0:Show(...)
	else
		table.insert(slot0.showList, 1, packEx(...))
		slot0:Hide(true)
	end
end

slot1_0.DoShow = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {}

	if not slot0_1.rtDic[slot1_1] then
		table.insert(slot3, function (slot0_2)
			slot0_0.UIMgr.GetInstance():LoadingOn()
			LoadAnyAsync("ui/" .. slot1_0.UI_NAME_DIC[slot1_1], "", typeof(GameObject), function (slot0)
				setParent(slot0, slot0_0.UIMgr.GetInstance().OverlayMain, false)

				slot0_1.rtDic[slot1_1] = slot0.transform

				slot0_0.UIMgr.GetInstance():LoadingOff()
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot3, function ()
		slot0_1._tf = slot0_1.rtDic[slot1_1]

		if slot1_1 == slot1_0.TYPE_SHIP_PREVIEW then
			slot0_0.DelegateInfo.New(slot0_1)
		else
			slot0_1:CommonSetting(slot2_1)
		end

		slot0_1:DisplaySetting(slot1_1, slot2_1)
		slot0_0.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
		setActive(slot0_1._tf, true)
	end)
end

slot1_0.Hide = function(slot0, slot1)
	if slot0.previewer then
		slot0.previewer:Destroy()

		slot0.previewer = nil

		return
	end

	if not slot0._tf then
		return
	end

	setActive(slot0._tf, false)
	slot0:Clear()
	slot0_0.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0_0.UIMgr.GetInstance().OverlayMain)

	slot0._tf = nil

	if not slot1 then
		table.remove(slot0.showList, 1)
	end

	if #slot0.showList > 0 then
		slot0:DoShow(unpackEx(slot0.showList[1]))
	end
end

slot1_0.CommonSetting = function(slot0_1, slot1_1)
	local slot2, slot3, slot9
	slot0_0.DelegateInfo.New(slot0_1)
	setText(slot0_1._tf:Find("window/top/title"), slot1_1.title or i18n("words_information"))

	slot0_1.hideCall = function()
		slot0_1.hideCall = nil

		existCall(slot1_1.onClose)
	end

	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		existCall(slot0_1.hideCall)
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("window/top/btn_close"), function ()
		existCall(slot0_1.hideCall)
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot0_1.confirmCall = function()
		slot0_1.confirmCall = nil

		existCall(slot1_1.onConfirm)
	end

	slot2 = slot1_1.btnList or {
		{
			type = slot1_0.BUTTON_TYPE.cancel,
			name = i18n("msgbox_text_cancel"),
			func = function ()
				existCall(slot0_1.hideCall)
			end,
			sound = SFX_CANCEL
		},
		{
			type = slot1_0.BUTTON_TYPE.confirm,
			name = i18n("msgbox_text_confirm"),
			func = function ()
				existCall(slot0_1.confirmCall)
			end,
			sound = SFX_CONFIRM
		}
	}
	slot3 = slot0_1._tf:Find("window/bottom/button_container")

	eachChild(slot3, function (slot0)
		setActive(slot0, false)
	end)

	for slot7, slot8_1 in ipairs(slot2) do
		slot9 = slot3:Find(slot8_1.type)

		if slot9:GetSiblingIndex() < slot3.childCount - slot7 + 1 then
			slot9:SetAsLastSibling()
			setActive(slot9, true)
		else
			slot9 = cloneTplTo(slot9, slot3, slot9.name)
		end

		setText(slot9:Find("Text"), slot8_1.name)
		onButton(slot0_1, slot9, function ()
			existCall(slot8_1.func)
			slot0_1:Hide()
		end, slot8_1.sound or SFX_CONFIRM)
	end
end

slot1_0.Clear = function(slot0)
	slot0_0.DelegateInfo.Dispose(slot0)

	slot0.hideCall = nil
	slot0.confirmCall = nil
end

slot1_0.DisplaySetting = function(slot0_1, slot1, slot2)
	switch(slot1, {
		[slot1_0.TYPE_MSGBOX] = function (slot0)
			setText(slot0_1._tf:Find("window/middle/content"), slot0.contentText)
		end,
		[slot1_0.TYPE_DROP] = function (slot0)
			local slot1, slot2, slot3, slot4
			slot1 = slot0.drop
			slot2 = slot0_1._tf:Find("window/middle")
			slot4 = slot2:Find("Dorm3dIconTpl")

			updateCustomDrop(slot4, slot0.drop, {
				style = slot0.style
			})
			setText(slot2:Find("info/name"), slot1:getName())
			setText(slot2:Find("info/scroll/desc"), cancelColorRich(slot1.desc))

			slot3, slot4 = slot1:getOwnedCount()

			setActive(slot2:Find("info/count"), slot4)

			if slot4 then
				setText(slot2:Find("info/count"), i18n("dorm3d_item_num") .. string.format("<color=#39bfff>%d</color>", slot3))
			end
		end,
		[slot1_0.TYPE_DROP_CLIENT] = function (slot0)
			local slot1, slot2
			slot1 = slot0_1._tf:Find("window/middle")

			Dorm3dIconHelper.UpdateDorm3dIcon(slot1:Find("Dorm3dIconTpl"), slot0.data)
			setActive(slot1:Find("info/count"), false)
			setActive(slot1:Find("Dorm3dIconTpl/count"), false)

			slot2 = Dorm3dIconHelper.Data2Config(slot0.data)

			setText(slot1:Find("info/name"), slot2.name)
			setText(slot1:Find("info/scroll/desc"), slot2.desc)
		end,
		[slot1_0.TYPE_COMMON_MSGBOX] = function (slot0)
			local slot1
			slot1 = slot0_1._tf:Find("window/middle/content")

			slot0_1:InitRichText(slot1)
			setTextInNewStyleBox(slot1, slot0.contentText)
		end,
		[slot1_0.TYPE_COMMON_HELP] = function (slot0_2)
			local slot1, slot2
			setActive(slot0_1._tf:Find("window/bottom"), false)

			slot1 = slot0_1._tf:Find("window/middle/content")
			slot2 = UIItemList.New(slot1, slot1:Find("tpl"))

			slot2:make(function (slot0, slot1, slot2)
				local slot3
				slot1 = slot1 + 1

				if slot0 == UIItemList.EventUpdate then
					slot3 = slot0_2.helps[slot1]

					setActive(slot2:Find("line"), slot3.line)
					setTextInNewStyleBox(slot2:Find("Text"), HXSet.hxLan(slot3.info and SwitchSpecialChar(slot3.info, true) or ""))
				end
			end)
			slot2:align(#slot0_2.helps)
		end,
		[slot1_0.TYPE_COMMON_DROP] = function (slot0)
			local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot1_2
			slot1_2 = slot0.drop
			slot2 = slot0_1._tf:Find("window/middle")

			updateDrop(slot2:Find("left/IconTpl"), slot1_2)
			setText(slot2:Find("info/name_container/name/Text"), slot1_2:getConfig("name"))

			slot3 = slot2:Find("info/desc/Text")

			slot0_1:InitRichText(slot3)
			slot1_2:MsgboxIntroSet(slot0, slot3)
			setTextInNewStyleBox(slot3, slot3:GetComponent(typeof(Text)).text)
			UpdateOwnDisplay(slot2:Find("left/own"), slot1_2)
			setText(slot2:Find("left/detail/Text"), i18n("technology_detail"))
			RegisterNewStyleDetailButton(slot0_1, slot2:Find("left/detail"), slot1_2)

			slot4 = slot1_2.type == DROP_TYPE_SHIP
			slot5 = slot2:Find("info/name_container/shiptype")
			slot6 = slot2:Find("extra_info/ship")

			setActive(slot5, slot4)
			setActive(slot6, slot4)

			if slot4 then
				GetImageSpriteFromAtlasAsync("shiptype", shipType2print(slot1_2:getConfig("type")), slot5)

				slot7 = tobool(getProxy(CollectionProxy):getShipGroup(slot0_0.ship_data_template[slot1_2.id].group_type))

				setActive(slot6:Find("unlock"), slot7)
				setText(slot6:Find("unlock/Text"), i18n("tag_ship_unlocked"))
				setActive(slot6:Find("lock"), not slot7)
				setText(slot6:Find("lock/Text"), i18n("tag_ship_locked"))
			end

			slot7 = slot1_2.type == DROP_TYPE_EQUIPMENT_SKIN
			slot8 = slot2:Find("extra_info/equip_skin")

			setActive(slot8, slot7)
			setActive(slot2:Find("left/placeholder"), slot7)

			if slot7 then
				local slot9_2
				setTextInNewStyleBox(slot2:Find("info/desc/Text"), slot1_2:getConfig("desc"))

				slot9_2 = slot0_0.equip_skin_template[slot1_2.id]

				setScrollText(slot8:Find("tag/mask/Text"), i18n("word_fit") .. ":" .. table.concat(underscore.map(slot9_2.equip_type, function (slot0)
					return EquipType.Type2Name2(slot0)
				end), ","))
				onButton(slot0_1, slot8:Find("play"), function ()
					local slot4
					slot4 = {
						shipVO = Ship.New({
							id = slot9_2.ship_config_id,
							configId = slot9_2.ship_config_id,
							skin_id = slot9_2.ship_skin_id
						}),
						weaponIds = slot9_2.ship_skin_id == 0 and Clone(slot9_2.weapon_ids) or {},
						equipSkinId = slot9_2.ship_skin_id == 0 and slot1_2.id or 0
					}

					slot0_1:DeepShow(slot0_0.NewStyleMsgboxMgr.TYPE_SHIP_PREVIEW, slot4)
				end, SFX_PANEL)
			end

			slot9 = slot1_2.type == DROP_TYPE_COMBAT_UI_STYLE
			slot10 = slot2:Find("extra_info/combat_skin")

			setActive(slot10, slot9)
			setActive(slot2:Find("left/placeholder"), slot9)

			if slot9 then
				local slot11_2
				slot11_2 = slot0_0.item_data_battleui[slot1_2.id].rare_display
				slot12 = UIItemList.New(slot2:Find("extra_info/combat_skin/elementList"), slot2:Find("extra_info/combat_skin/elementList/main"))

				slot12:make(function (slot0, slot1, slot2)
					if slot0 == UIItemList.EventUpdate then
						GetImageSpriteFromAtlasAsync("ui/combatskinrare", CombatSkinConst.TYPE_ICON_NAME[slot11_2[slot1 + 1]], slot2:Find("icon"), true)
						setScrollText(slot2:Find("TextMask/Text"), i18n("battleui_display" .. slot11_2[slot1 + 1]))
					end
				end)
				slot12:align(#slot11_2)
				onButton(slot0_1, slot10:Find("play"), function ()
					slot0_1.previewer = CombatPreviewLayer.New(slot0_0.UIMgr.GetInstance().OverlayMain)

					slot0_1.previewer:ExecuteAction("Show", slot1_2.id, function ()
						slot0_1.previewer:Destroy()

						slot0_1.previewer = nil
					end)
				end, SFX_PANEL)
			end
		end,
		[slot1_0.TYPE_COMMON_ITEMS] = function (slot0_2)
			local slot1, slot4, slot2_2, slot3_2
			slot1 = slot0_1._tf:Find("window/middle")

			setActive(slot1:Find("info/Text"), slot0_2.content)
			setTextInNewStyleBox(slot1:Find("info/Text"), slot0_2.content or "")

			slot2_2 = slot0_2.items
			slot3_2 = slot0_2.itemFunc
			slot4 = slot1:Find("scrollview/content")

			UIItemList.StaticAlign(slot4, slot4:Find("item"), #slot2_2, function (slot0, slot1, slot2)
				local slot4, slot5
				slot1 = slot1 + 1

				if slot0 == UIItemList.EventUpdate then
					local slot3_3
					slot3_3 = slot2_2[slot1]
					slot5 = slot2:Find("IconTpl")

					updateDrop(slot5, slot3_3, {
						anonymous = slot3_3.anonymous,
						hideName = slot3_3.hideName
					})

					slot4 = slot2:Find("IconTpl/name")

					setText(slot4, shortenString(getText(slot4), 6))
					setActive(slot2:Find("own"), slot0_2.showOwn)

					if slot0_2.showOwn then
						setText(slot2:Find("own/Text"), i18n("equip_skin_detail_count") .. slot3_3:getOwnedCount())
					end

					onButton(slot0_1, slot2, function ()
						if slot3_3.anonymous then
							return
						elseif slot3_2 then
							slot3_2(slot3_3)
						end
					end, SFX_UI_CLICK)
				end
			end)
		end,
		[slot1_0.TYPE_SHIP_PREVIEW] = function (slot0_2)
			local slot1, slot3, slot2_2, slot4_2, slot6_2, slot7_2
			slot1 = slot0_1._tf:Find("left_panel")
			slot2_2 = slot1:Find("sea"):GetComponent("RawImage")

			setActive(slot2_2, false)

			slot3 = GameObject.Find("BarrageCamera"):GetComponent("Camera")
			slot3.enabled = true
			slot3.targetTexture = slot2_2.texture
			slot4_2 = slot0_1._tf:Find("resources/heal")
			slot4_2.transform.localPosition = Vector3(-360, 50, 40)

			setActive(slot4_2, false)
			slot4_2:GetComponent("DftAniEvent"):SetEndEvent(function ()
				setActive(slot4_2, false)
				setText(slot4_2:Find("text"), "")
			end)

			slot6_2 = slot1:Find("bg/loading")
			slot7_2 = nil

			onButton(slot0_1, slot6_2, function ()
				if not slot7_2 then
					slot7_2 = WeaponPreviewer.New(slot2_2)

					slot7_2:configUI(slot4_2)
					slot7_2:setDisplayWeapon(slot0_2.weaponIds, slot0_2.equipSkinId, true)
					slot7_2:load(40000, slot0_2.shipVO, slot0_2.weaponIds, function ()
						setActive(slot6_2, false)
					end)
				end
			end)
			setActive(slot6_2, true)
			onButton(slot0_1, slot0_1._tf, function ()
				setActive(slot6_2, false)

				if slot7_2 then
					slot7_2:clear()

					slot7_2 = nil
				end

				slot0_1:Hide()
			end, SFX_PANEL)
		end,
		[slot1_0.TYPE_COMMON_SHOPPING] = function (slot0)
			local slot1, slot2, slot5, slot6, slot3_2, slot4_2, slot7_2, slot8_2
			slot1 = slot0_1._tf:Find("window/middle")
			slot2 = slot0.drop

			updateDrop(slot1:Find("IconTpl"), slot2)
			setText(slot1:Find("info/name/Text"), slot2:getConfig("name"))
			setText(slot1:Find("IconTpl/own"), i18n("equip_skin_detail_count") .. slot2:getOwnedCount())

			slot3_2 = slot1:Find("info/desc/Text")

			slot0_1:InitRichText(slot3_2)

			slot4_2 = slot0_1._tf:Find("window/bottom/button_container/btn_shopping/price/Text")
			slot5 = slot0_1._tf:Find("window/bottom/count")
			slot6 = PageUtil.New(slot5:Find("reduce"), slot5:Find("increase"), slot5:Find("max"), slot5:Find("Text"))
			slot7_2 = slot0.price
			slot8_2 = slot0.numUpdate

			slot6:setNumUpdate(function (slot0)
				if slot8_2 ~= nil then
					slot8_2(slot3_2, slot0)
				end

				setText(slot4_2, "x" .. slot0 * slot7_2)
			end)
			slot6:setAddNum(slot0.addNum or 1)
			slot6:setMaxNum(slot0.maxNum or -1)
			slot6:setDefaultNum(slot0.defaultNum or 1)
		end,
		[slot1_0.TYPE_LOVE_LETTER_LEVEL_REWARD] = function (slot0)
			local slot1, slot5, slot6, slot2_2, slot3_2, slot4_2
			setText(slot0_1._tf:Find("window/top/title"), i18n("loveactivity_ui_20"))

			slot1 = getProxy(LoveLetterProxy)
			slot2_2 = slot1:GetAllLevel()
			slot3_2 = underscore.first(slot0_0.lover_reward.all, slot1:GetAllLevelAwardDisplayIndex())
			slot4_2 = slot1:GetAllLevelRewardMarkDic()
			slot5 = slot0_1._tf:Find("window/middle/view/content")

			UIItemList.StaticAlign(slot5, slot5:Find("tpl"), math.max(#slot3_2, 3), function (slot0_3, slot1, slot2)
				local slot4
				slot1 = slot1 + 1

				if slot0_3 == UIItemList.EventUpdate then
					local slot3_3, slot5_3
					slot3_3 = slot3_2[slot1]

					setActive(slot2:Find("on"), slot3_3)
					setActive(slot2:Find("empty"), not slot3_3)

					if not slot3_3 then
						return
					end

					slot2 = slot2:Find("on")
					slot4 = slot0_0.lover_reward[slot3_3]

					setActive(slot2:Find("active_bg"), not slot4_2[slot3_3] and slot4.total_level <= slot2_2)
					setActive(slot2:Find("lock"), slot2_2 < slot4.total_level)
					setText(slot2:Find("mark/Text"), slot4.total_level)

					slot5_3 = underscore.map(slot4.show_reward, function (slot0)
						return Drop.Create(slot0)
					end)

					UIItemList.StaticAlign(slot2:Find("awards"), slot2:Find("awards/tpl"), #slot5_3, function (slot0, slot1, slot2)
						slot1 = slot1 + 1

						if slot0_3 == UIItemList.EventUpdate then
							local slot3_4
							slot3_4 = slot5_3[slot1]

							updateDrop(slot2:Find("mask/IconTpl"), slot3_4)
							onButton(slot0_1, slot2, function ()
								slot0_1:emit(BaseUI.ON_DROP, slot3_4)
							end, SFX_PANEL)
							setActive(slot2:Find("got"), slot4_2[slot3_3])
						end
					end)
				end
			end)

			slot6 = slot1:GetAllLevelNextAwardIndex()

			if slot6 then
				scrollToIndex(slot5, slot6)
			else
				scrollToBottom(slot5)
			end
		end
	}, nil, slot2)
end

slot1_0.InitRichText = function(slot0, slot1)
	slot2 = slot1:GetComponent("RichText")

	for slot6, slot7 in pairs(slot0.richTextSprites) do
		slot2:AddSprite(slot6, slot7)
	end
end

slot1_0.emit = function(slot0, slot1, ...)
	if not slot0.analogyMediator then
		slot0.analogyMediator = {
			addSubLayers = function (slot0, slot1)
				slot0_0.m02:sendNotification(GAME.LOAD_LAYERS, {
					parentContext = getProxy(ContextProxy):getCurrentContext(),
					context = slot1
				})
			end,
			sendNotification = function (slot0, ...)
				slot0_0.m02:sendNotification(...)
			end,
			viewComponent = slot0
		}
	end

	return ContextMediator.CommonBindDic[slot1](slot0.analogyMediator, slot1, ...)
end

slot1_0.closeView = function(slot0)
	slot0:hide()
end

return slot1_0
