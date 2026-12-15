local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("InstagramChatLayer", import("...base.BaseUI"))
slot1_0 = pg.activity_ins_ship_group_template
slot2_0 = pg.activity_ins_redpackage
slot3_0 = pg.emoji_template

slot0_0.getUIName = function(slot0)
	return "InstagramChatUI"
end

slot0_0.getGroupName = function(slot0)
	return "InstagramMainUI"
end

slot0_0.ReadType = {
	"all",
	"hasReaded",
	"waitingForRead"
}
slot0_0.TypeType = {
	"all",
	"single",
	"multiple"
}
slot0_0.CampIds = {
	0,
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	10,
	11,
	12,
	13
}
slot0_0.CampNames = {
	"word_shipNation_all",
	"word_shipNation_baiYing",
	"word_shipNation_huangJia",
	"word_shipNation_chongYing",
	"word_shipNation_tieXue",
	"word_shipNation_dongHuang",
	"word_shipNation_saDing",
	"word_shipNation_beiLian",
	"word_shipNation_ziyou",
	"word_shipNation_weixi",
	"word_shipNation_mot",
	"word_shipNation_yujinwangguo",
	"word_shipNation_jinghuanlianmeng",
	"word_shipNation_other"
}

slot0_0.init = function(slot0)
	slot0.leftPanel = slot0._tf:Find("main/leftPanel")
	slot0.filterBtn = slot0.leftPanel:Find("leftTop/filter")
	slot0.isFiltered = slot0.filterBtn:Find("isFiltered")
	slot0.charaScrollrect = slot0.leftPanel:Find("charaScroll"):GetComponent("LScrollRect")
	slot0.charaScrollContent = slot0.leftPanel:Find("charaScroll/Viewport/Content")
	slot0.rightPanel = slot0._tf:Find("main/rightPanel")
	slot0.rightChatPanel = slot0.rightPanel:Find("chat")
	slot0.rightOfficialAccountsPanel = slot0.rightPanel:Find("officialAccounts")
	slot0.characterName = slot0.rightPanel:Find("chat/rightTop/name")
	slot0.careBtn = slot0.rightPanel:Find("chat/rightTop/careBtn")
	slot0.topicBtn = slot0.rightPanel:Find("chat/rightTop/topicBtn")
	slot0.backgroundBtn = slot0.rightPanel:Find("chat/rightTop/backgroundBtn")
	slot0.messageList = UIItemList.New(slot0.rightPanel:Find("chat/messageScroll/Viewport/Content"), slot0.rightPanel:Find("chat/messageScroll/Viewport/Content/messageCard"))
	slot0.optionPanel = slot0.rightPanel:Find("chat/optionPanel")
	slot0.optionList = UIItemList.New(slot0.optionPanel, slot0.optionPanel:Find("option"))
	slot0.filterUI = slot0._tf:Find("subPages/InstagramFilterUI")
	slot0.topicUI = slot0._tf:Find("subPages/InstagramTopicUI")
	slot0.backgroundUI = slot0._tf:Find("subPages/InstagramBackgroundUI")
	slot0.redPacketUI = slot0._tf:Find("subPages/InstagramRedPacketUI")

	setText(slot0.filterBtn:Find("Text"), i18n("juuschat_filter_title"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/read/subTitleFrame/subTitle"), i18n("juuschat_filter_subtitle1"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/type/subTitleFrame/subTitle"), i18n("juuschat_filter_subtitle2"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/subTitleFrame/subTitle"), i18n("juuschat_filter_subtitle3"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/read/option/Text"), i18n("juuschat_filter_tip1"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/read/option_1/Text"), i18n("juuschat_filter_tip2"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/read/option_2/Text"), i18n("juuschat_filter_tip3"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/type/option/Text"), i18n("juuschat_filter_tip1"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/type/option_1/Text"), i18n("juuschat_filter_tip4"))
	setText(slot0.filterUI:Find("panel/filterScroll/Viewport/Content/type/option_2/Text"), i18n("juuschat_filter_tip5"))
	setText(slot0.topicUI:Find("panel/topicScroll/Viewport/Content/self/topic/waiting"), i18n("juuschat_chattip3"))
	setText(slot0.topicUI:Find("panel/topicScroll/Viewport/Content/self/topic/selected/Text"), i18n("juuschat_label2"))
	setText(slot0.topicUI:Find("panel/topicScroll/Viewport/Content/other/topic/waiting"), i18n("juuschat_chattip3"))
	setText(slot0.topicUI:Find("panel/topicScroll/Viewport/Content/other/topic/selected/Text"), i18n("juuschat_label2"))
	setText(slot0.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background/selected/Text"), i18n("juuschat_label1"))
	setText(slot0.redPacketUI:Find("panel/got/detailBtn/Text"), i18n("juuschat_redpacket_show_detail"))
	setText(slot0.redPacketUI:Find("panel/detail/title"), i18n("juuschat_redpacket_detail"))
	setText(slot0._tf:Find("main/noFilteredMessageBg/Text"), i18n("juuschat_filter_empty"))
	setText(slot0.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background/lockFrame/Text"), i18n("juuschat_background_tip1"))

	slot0.redPacketGot = slot0.redPacketUI:Find("panel/got")

	slot0:OverlayPanel(slot0._tf)
	SetActive(slot0.filterUI, false)
	SetActive(slot0.isFiltered, false)
	SetActive(slot0.topicUI, false)
	SetActive(slot0.backgroundUI, false)
	SetActive(slot0.redPacketUI, false)
	SetActive(slot0.rightPanel, false)

	slot0.timerList = {}
	slot0.canFresh = false
	slot1 = slot0.rightPanel:Find("chat/messageScroll/Scrollbar Vertical"):GetComponent(typeof(RectTransform))
	slot0.messageScrollWidth = slot1.rect.width
	slot0.messageScrollHeight = slot1.rect.height

	slot0.filterUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	slot0.topicUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	slot0.backgroundUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	slot0:InitOfficialAccounts()
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:SetData()

	slot0_1.charaScrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.charaScrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1:UpdateCharaList(false, false)
	slot0_1:SetFilterPanel()

	slot0_1.officialAccountsTimerList = {}
	slot0_1.officialAccountsItemList = {}

	slot0_1:AddOfficialAccountsTimer()
end

slot0_0.InsertOfficialAccounts = function(slot0)
	if InstagramTools.ExistOfficialAccounts() then
		table.insert(slot0.chatList, 1, {
			chatType = InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT
		})
	end
end

slot0_0.OnInitItem = function(slot0, slot1)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot7, slot8, slot3_1, slot4_1
	slot3_1 = slot0_1.chatList[slot1 + 1]
	slot4_1 = tf(slot2)

	setActive(slot4_1, true)

	slot5 = slot3_1.chatType == InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT

	setActive(slot4_1:Find("chat"), not slot5)
	setActive(slot4_1:Find("officialAccounts"), slot5)

	if not slot5 then
		slot6 = slot3_1.sculpture

		if slot3_1.currentTopic.isII and slot3_1.sculptureII ~= "" then
			slot6 = slot3_1.sculptureII
		end

		setImageSprite(slot4_1:Find("chat/charaBg/chara"), LoadSprite("qicon/" .. slot6), false)
		setText(slot4_1:Find("chat/name"), slot3_1.name)

		slot7 = slot3_1:GetDisplayWord()

		if not slot0_1.currentChat or slot0_1.currentChat.characterId ~= slot3_1.characterId or not slot0_1.isSlowMsg then
			setText(slot4_1:Find("chat/msg"), slot7)
		end

		setText(slot4_1:Find("chat/displayWord"), slot7)
		SetActive(slot4_1:Find("chat/care"), slot3_1.care == 1)

		if slot3_1.care == 1 and slot0_1.careAniTriggerId and slot0_1.careAniTriggerId == slot3_1.characterId then
			slot0_1.careAniTriggerId = nil

			slot4_1:Find("chat/care"):GetComponent(typeof(Animation)):Play("anim_newinstagram_care")
		end

		SetActive(slot4_1:Find("chat/tip"), slot3_1:GetCharacterEndFlag() == 0)
		setText(slot4_1:Find("chat/id"), slot3_1.characterId)
		onButton(slot0_1, slot4_1, function ()
			local slot0, slot3
			if slot0_1.currentChat and slot0_1.currentChat.characterId ~= slot3_1.characterId then
				slot0_1:ResetCharaTextFunc(slot0_1.currentChat.characterId)
			end

			slot0_1.currentChat = slot3_1

			SetActive(slot0_1.rightPanel, true)
			SetActive(slot0_1._tf:Find("main/rightNoMessageBg"), false)

			slot3 = false

			slot0_1:UpdateChatContent(slot3_1, slot3, false)
			slot0_1:SetTopicPanel(slot3_1)
			slot0_1:SetBackgroundPanel(slot3_1)

			for slot3 = 0, slot0_1.charaScrollContent.childCount - 1 do
				SetActive(slot0_1.charaScrollContent:GetChild(slot3):Find("frame"), false)
			end

			SetActive(slot4_1:Find("frame"), true)

			slot0_1.cancelFrame = function()
				if not IsNil(slot4_1) then
					SetActive(slot4_1:Find("frame"), false)
				end
			end

			slot0 = slot0_1.rightPanel:GetComponent(typeof(Animation))

			slot0:Stop()
			slot0:Play("anim_newinstagram_chat_right_in")
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(0, slot3_1.currentTopicId, 1))
		end, SFX_PANEL)
	else
		slot8 = getProxy(InstagramProxy)

		SetActive(slot4_1:Find("officialAccounts/tip"), slot8:ShouldShowOfficialAccountsTip())
		onButton(slot0_1, slot4_1, function ()
			local slot0, slot3
			SetActive(slot0_1.rightPanel, true)

			slot3 = "main/rightNoMessageBg"

			SetActive(slot0_1._tf:Find(slot3), false)

			for slot3 = 0, slot0_1.charaScrollContent.childCount - 1 do
				SetActive(slot0_1.charaScrollContent:GetChild(slot3):Find("frame"), false)
			end

			SetActive(slot4_1:Find("frame"), true)

			slot0_1.cancelFrame = function()
				if not IsNil(slot4_1) then
					SetActive(slot4_1:Find("frame"), false)
				end
			end

			slot0_1.currentChat = slot3_1

			slot0_1:UpdateOfficialAccounts(slot3_1)

			slot0 = slot0_1.rightPanel:GetComponent(typeof(Animation))

			slot0:Stop()
			slot0:Play("anim_newinstagram_chat_right_in")
		end, SFX_PANEL)
	end

	if slot0_1.currentChat then
		SetActive(slot4_1:Find("frame"), slot0_1.currentChat == slot3_1)
	end
end

slot0_0.UpdateCharaList = function(slot0, slot1, slot2)
	if not slot0.chatList or #slot0.chatList == 0 then
		SetActive(slot0.leftPanel, false)
		SetActive(slot0.rightPanel, false)
		SetActive(slot0._tf:Find("main/noMessageBg"), true)
		SetActive(slot0._tf:Find("main/noFilteredMessageBg"), false)
		SetActive(slot0._tf:Find("main/rightNoMessageBg"), false)

		return
	end

	if not slot0.currentChat then
		SetActive(slot0.rightPanel, false)
		SetActive(slot0._tf:Find("main/rightNoMessageBg"), true)
	else
		SetActive(slot0.rightPanel, true)
		SetActive(slot0._tf:Find("main/rightNoMessageBg"), false)
	end

	slot0.isSlowMsg = slot1

	slot0:SetFilterResult()

	if slot0.currentChat then
		if slot0.currentChat.chatType == InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT then
			slot0:UpdateOfficialAccounts(slot0.currentChat)
		else
			slot0:UpdateChatContent(slot0.currentChat, slot1, slot2)
			slot0:SetTopicPanel(slot0.currentChat)
		end
	end
end

slot0_0.UpdateChatContent = function(slot0_1, slot1_1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot9
	setActive(slot0_1.rightChatPanel, true)
	setActive(slot0_1.rightOfficialAccountsPanel, false)
	SetActive(slot0_1.rightPanel, true)
	setText(slot0_1.characterName, slot1_1.name)
	SetActive(slot0_1.careBtn:Find("care"), slot1_1.care == 1)
	onButton(slot0_1, slot0_1.careBtn, function ()
		slot0_1:emit(InstagramChatMediator.CHANGE_CARE, slot1_1.characterId, slot1_1.care == 0 and 1 or 0)

		slot0_1.careAniTriggerId = slot1_1.characterId
	end, SFX_PANEL)

	slot5 = slot0_1.rightPanel:Find("chat/paintingMask")
	slot6 = slot5:Find("painting")
	slot7 = slot0_1.rightPanel:Find("chat/paintingMask/hx")
	slot8 = slot0_1.rightPanel:Find("chat/groupBackground")

	if slot1_1.type == 1 then
		SetActive(slot5, true)
		SetActive(slot8, false)

		slot9 = "unknown"

		if slot1_1.skinId == 0 then
			slot9 = slot1_1:GetPainting()
		else
			for slot13, slot14 in ipairs(slot1_1.skins) do
				if slot14.id == slot1_1.skinId then
					slot9 = slot14.painting
				end
			end
		end

		if HXSet.isHx() and CUSTOM_HX then
			SetActive(slot6, false)
			SetActive(slot7, true)
		else
			if not slot0_1.paintingName then
				setPaintingPrefabAsync(slot6, slot9, "pifu")

				slot0_1.paintingName = slot9
			elseif slot0_1.paintingName and slot0_1.paintingName ~= slot9 then
				retPaintingPrefab(slot6, slot0_1.paintingName)
				setPaintingPrefabAsync(slot6, slot9, "pifu")

				slot0_1.paintingName = slot9
			end

			SetActive(slot7, false)
		end
	else
		SetActive(slot5, false)
		SetActive(slot8, true)

		if slot0_1.paintingName then
			retPaintingPrefab(slot6, slot0_1.paintingName)

			slot0_1.paintingName = nil
		end

		setImageSprite(slot8, LoadSprite("ui/InstagramChatBackgrounds_atlas", slot1_1.groupBackground), true)
	end

	slot9 = slot1_1.currentTopic:GetDisplayWordList()

	if not slot3 then
		slot0_1:UpdateOptionPanel(slot1_1.currentTopic, slot9)
		slot0_1:UpdateMessageList(slot1_1.currentTopic, slot9, slot2, slot1_1.characterId, slot1_1.type)
	end

	if not slot2 and slot1_1.currentTopic.readFlag == 0 then
		slot0_1:emit(InstagramChatMediator.SET_READED, {
			slot1_1.currentTopic.topicId
		})
	end
end

slot0_0.UpdateMessageList = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1)
	local slot6_1, slot7_1, slot10_1, slot8_1, slot9_1, slot11_1, slot12_1
	slot0_1:RemoveAllTimer()

	slot6_1 = nil

	for slot10_1 = #slot2_1, 1, -1 do
		if slot2_1[slot10_1].ship_group == 0 or slot2_1[slot10_1].type == 3 and slot1_1:RedPacketGotFlag(tonumber(slot2_1[slot10_1].param)) then
			slot6_1 = slot10_1

			break
		end
	end

	slot7_1 = {}

	if slot6_1 then
		for slot11_1 = slot6_1, 1, -1 do
			if slot2_1[slot11_1].ship_group == 0 then
				table.insert(slot7_1, slot11_1)
			else
				break
			end
		end
	end

	if slot0_1.shouldShowOption and slot3_1 then
		slot0_1:SetOptionPanelActive(false)
	end

	if slot3_1 then
		slot10_1 = slot0_1.rightPanel

		onButton(slot0_1, slot10_1:Find("chat/messageScroll"), function ()
			slot0_1:SpeedUpMessage()
		end, SFX_PANEL)
	end

	slot8_1 = GetComponent(slot0_1.rightPanel:Find("chat/messageScroll"), typeof(ScrollRect))

	slot9_1 = function(slot0)
		slot8_1.normalizedPosition = Vector2(0, slot0)
	end

	slot10_1 = pg.gameset.juuschat_dialogue_trigger_time.key_value / 1000
	slot11_1 = pg.gameset.juuschat_entering_time.key_value / 1000
	slot12_1 = slot10_1 - slot11_1

	slot0_1.messageList:make(function (slot0, slot1_2, slot2_2)
		local slot4, slot5, slot6, slot7, slot8, slot10
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1_2 + 1]

			if slot3_2.ship_group == 0 and slot3_2.type == 0 then
				SetActive(slot2_2, false)

				return
			end

			slot4 = slot2_2:Find("charaMessageCard")
			slot5 = slot2_2:Find("playerReplyCard")

			SetActive(slot4, slot3_2.ship_group ~= 0)
			SetActive(slot5, slot3_2.ship_group == 0)

			if slot3_2.ship_group ~= 0 and slot5_1 == 2 and slot3_2.type ~= 5 then
				SetActive(slot2_2:Find("nameBar"), true)
				setText(slot2_2:Find("nameBar/Text"), slot1_0[slot3_2.ship_group].name)
			else
				SetActive(slot2_2:Find("nameBar"), false)
			end

			slot6 = nil

			if slot3_1 and slot6_1 and slot6_1 < slot1_2 + 1 then
				slot6 = (slot1_2 + 1 - slot6_1) * slot10_1 - slot11_1

				if #slot7_1 > 1 then
					slot6 = slot6 + (#slot7_1 - 1) * slot12_1
				end
			end

			if slot3_2.ship_group ~= 0 then
				local slot9_2
				slot7 = "unknown"
				slot8 = slot1_0[slot3_2.ship_group]

				if slot8 then
					slot7 = (slot3_2.ship_group ~= slot4_1 or not slot1_1.isII or slot8.sculpture_ii == "" or slot8.sculpture_ii) and slot8.sculpture
				end

				if slot3_2.type ~= 5 then
					setImageSprite(slot2_2:Find("charaMessageCard/charaBg/chara"), LoadSprite("qicon/" .. slot7), false)
				end

				if slot3_2.type == 1 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						3
					})
					setText(slot2_2:Find("charaMessageCard/msgBox/msg"), slot3_2.param)

					if slot3_1 and slot6_1 and slot6_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/msgBox"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/msgBox"), true)
								slot2_2:Find("charaMessageCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_chat_common_in")

								if slot1_2 + 1 ~= #slot2_1 then
									slot0_1:ChangeCharaTextFunc(slot4_1, slot3_2.param)
								else
									slot0_1:emit(InstagramChatMediator.SET_READED, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/msgBox"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot11_1)
						end, slot6)
					end
				elseif slot3_2.type == 2 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						2,
						7
					})
					pg.CriMgr.GetInstance():GetCueInfo("cv-" .. slot3_2.ship_group, slot3_2.param[1], function (slot0)
						setText(slot2_2:Find("charaMessageCard/voiceBox/time"), tostring(math.ceil(tonumber(tostring(slot0.length)) / 1000)) .. "\"")
					end)
					onButton(slot0_1, slot2_2:Find("charaMessageCard/voiceBox"), function ()
						pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/cv/" .. slot3_2.ship_group .. "/" .. slot3_2.param[1])
					end, SFX_PANEL)
					setText(slot2_2:Find("charaMessageCard/voiceMsgBox/voiceMsg/msg"), slot3_2.param[2])

					if slot3_1 and slot6_1 and slot6_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/voiceBox"), false)
							SetActive(slot2_2:Find("charaMessageCard/voiceMsgBox"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/voiceBox"), true)
								SetActive(slot2_2:Find("charaMessageCard/voiceMsgBox"), true)
								slot2_2:Find("charaMessageCard/voiceBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_chat_common_in")
								slot2_2:Find("charaMessageCard/voiceMsgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_voicetip_in")

								if slot1_2 + 1 ~= #slot2_1 then
									slot0_1:ChangeCharaTextFunc(slot4_1, "<color=#ff6666>" .. i18n("juuschat_chattip1") .. "</color>")
								else
									slot0_1:emit(InstagramChatMediator.SET_READED, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/voiceBox"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot11_1)
						end, slot6)
					end
				elseif slot3_2.type == 3 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						5
					})

					slot9_2 = slot2_0[tonumber(slot3_2.param)]

					setText(slot2_2:Find("charaMessageCard/redPacket/desc"), slot9_2.desc)

					slot10 = slot1_1:RedPacketGotFlag(slot9_2.id)

					SetActive(slot2_2:Find("charaMessageCard/redPacket/got"), slot10)
					slot0_1:SetRedPacketPanel(slot2_2:Find("charaMessageCard/redPacket"), slot9_2, slot10, slot7, slot1_1.topicId, slot3_2.id)

					if slot3_1 and slot6_1 and slot1_2 + 1 == slot6_1 then
						slot0_1:ChangeCharaTextFunc(slot4_1, "<color=#ff6666>" .. i18n("juuschat_chattip2") .. "</color>" .. pg.activity_ins_redpackage[tonumber(slot3_2.param)].desc)
					end

					if slot3_1 and slot6_1 and slot6_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/redPacket"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/redPacket"), true)
								slot2_2:Find("charaMessageCard/redPacket"):GetComponent(typeof(Animation)):Play("anim_newinstagram_redpacket_in")

								if slot1_2 + 1 ~= #slot2_1 then
									slot0_1:ChangeCharaTextFunc(slot4_1, "<color=#ff6666>" .. i18n("juuschat_chattip2") .. "</color>" .. pg.activity_ins_redpackage[tonumber(slot3_2.param)].desc)
								else
									slot0_1:emit(InstagramChatMediator.SET_READED, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/redPacket"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot11_1)
						end, slot6)
					end
				elseif slot3_2.type == 4 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						4
					})
					slot0_1:ClearEmoji(slot2_2:Find("charaMessageCard/emoji/emoticon"))
					slot0_1:SetEmoji(slot2_2:Find("charaMessageCard/emoji/emoticon"), slot3_0[tonumber(slot3_2.param)].pic)

					if slot3_1 and slot6_1 and slot6_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/emoji"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/emoji"), true)
								slot2_2:Find("charaMessageCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")

								if slot1_2 + 1 ~= #slot2_1 then
									slot0_1:ChangeCharaTextFunc(slot4_1, string.gsub(slot3_0[tonumber(slot3_2.param)].desc, "#%w+>", "#28af6e>"))
								else
									slot0_1:emit(InstagramChatMediator.SET_READED, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/emoji"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot11_1)
						end, slot6)
					end
				elseif slot3_2.type == 5 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						6
					})

					slot9_2 = slot3_2.param

					for slot13 in string.gmatch(slot3_2.param, "'%d+'") do
						slot9_2 = string.gsub(slot9_2, slot13, "<color=#93e9ff>" .. slot1_0[tonumber(string.sub(slot13, 2, #slot13 - 1))].name .. "</color>")
					end

					setText(slot2_2:Find("charaMessageCard/systemTip/systemTipPanel/panel/Text"), slot9_2)

					if slot3_1 and slot6_1 and slot6_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/systemTip/systemTipPanel"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")

							if slot1_2 + 1 ~= #slot2_1 then
								slot0_1:ChangeCharaTextFunc(slot4_1, slot9_2)
							else
								slot0_1:emit(InstagramChatMediator.SET_READED, {
									slot1_1.topicId
								})
							end

							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/systemTip/systemTipPanel"), function ()
								if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
									slot0_1:SetOptionPanelActive(true)
								end
							end)
						end, slot6)
					end
				end
			else
				if slot3_2.type == 1 then
					slot0_1:SetPlayerMessageCardActive(slot5, {
						0
					})
					setText(slot2_2:Find("playerReplyCard/msgBox/msg"), slot3_2.param)
				elseif slot3_2.type == 4 then
					slot0_1:SetPlayerMessageCardActive(slot5, {
						1
					})
					slot0_1:ClearEmoji(slot2_2:Find("playerReplyCard/emoji/emoticon"))
					slot0_1:SetEmoji(slot2_2:Find("playerReplyCard/emoji/emoticon"), slot3_0[tonumber(slot3_2.param)].pic)
				elseif slot3_2.type == 5 then
					slot0_1:SetPlayerMessageCardActive(slot5, {
						2
					})

					slot7 = slot3_2.param

					for slot11 in string.gmatch(slot3_2.param, "'%d+'") do
						slot7 = string.gsub(slot7, slot11, "<color=#93e9ff>" .. slot1_0[tonumber(string.sub(slot11, 2, #slot11 - 1))].name .. "</color>")
					end

					setText(slot2_2:Find("playerReplyCard/systemTip/panel/Text"), slot7)
				end

				if slot3_1 and slot6_1 and _.contains(slot7_1, slot1_2 + 1) then
					if table.indexof(slot7_1, slot1_2 + 1) < #slot7_1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							local slot0
							SetActive(slot2_2, true)

							if slot3_2.type == 1 then
								slot2_2:Find("playerReplyCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_playerchat_common_in")
								slot0_1:ChangeCharaTextFunc(slot4_1, slot3_2.param)
							elseif slot3_2.type == 4 then
								slot2_2:Find("playerReplyCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")
								slot0_1:ChangeCharaTextFunc(slot4_1, string.gsub(slot3_0[tonumber(slot3_2.param)].desc, "#%w+>", "#28af6e>"))
							elseif slot3_2.type == 5 then
								slot2_2:Find("playerReplyCard/systemTip"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")

								slot0 = slot3_2.param

								for slot4 in string.gmatch(slot3_2.param, "'%d+'") do
									slot0 = string.gsub(slot0, slot4, "<color=#93e9ff>" .. slot1_0[tonumber(string.sub(slot4, 2, #slot4 - 1))].name .. "</color>")
								end

								slot0_1:ChangeCharaTextFunc(slot4_1, slot0)
							end

							if slot1_2 + 1 == #slot2_1 then
								slot0_1:emit(InstagramChatMediator.SET_READED, {
									slot1_1.topicId
								})
							end

							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
						end, (#slot7_1 - table.indexof(slot7_1, slot1_2 + 1)) * slot12_1)
					else
						if slot3_2.type == 1 then
							slot2_2:Find("playerReplyCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_playerchat_common_in")
							slot0_1:ChangeCharaTextFunc(slot4_1, slot3_2.param)
						elseif slot3_2.type == 4 then
							slot2_2:Find("playerReplyCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")
							slot0_1:ChangeCharaTextFunc(slot4_1, string.gsub(slot3_0[tonumber(slot3_2.param)].desc, "#%w+>", "#28af6e>"))
						elseif slot3_2.type == 5 then
							slot2_2:Find("playerReplyCard/systemTip"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")

							slot7 = slot3_2.param

							for slot11 in string.gmatch(slot3_2.param, "'%d+'") do
								slot7 = string.gsub(slot7, slot11, "<color=#93e9ff>" .. slot1_0[tonumber(string.sub(slot11, 2, #slot11 - 1))].name .. "</color>")
							end

							slot0_1:ChangeCharaTextFunc(slot4_1, slot7)
						end

						if slot1_2 + 1 == #slot2_1 then
							slot0_1:emit(InstagramChatMediator.SET_READED, {
								slot1_1.topicId
							})
						end
					end
				end
			end

			if not slot1_1:isWaiting() and slot1_2 + 1 == #slot2_1 then
				if slot3_1 then
					if slot3_2.ship_group ~= 0 then
						slot0_1:StartTimer(function ()
							setActive(slot2_2:Find("end"), true)
						end, slot6 + slot10_1)
					else
						slot0_1:StartTimer(function ()
							setActive(slot2_2:Find("end"), true)
						end, (#slot7_1 - table.indexof(slot7_1, slot1_2 + 1)) * slot12_1 + slot12_1)
					end
				else
					setActive(slot2_2:Find("end"), true)
				end
			else
				setActive(slot2_2:Find("end"), false)
			end
		end
	end)
	slot0_1.messageList:align(#slot2_1)

	if slot3_1 then
		Canvas.ForceUpdateCanvases()
		LeanTween.value(go(slot0_1.rightPanel:Find("chat/messageScroll")), slot8_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot9_1)):setEase(LeanTweenType.easeInOutCubic)
	else
		scrollToBottom(slot0_1.rightPanel:Find("chat/messageScroll"))
	end
end

slot0_0.SetCharaMessageCardActive = function(slot0, slot1, slot2)
	if _.contains(slot2, 6) then
		SetActive(slot1:GetChild(0), false)
	else
		SetActive(slot1:GetChild(0), true)
	end

	for slot6 = 1, slot1.childCount - 1 do
		if _.contains(slot2, slot6) then
			SetActive(slot1:GetChild(slot6), true)
		else
			SetActive(slot1:GetChild(slot6), false)
		end
	end
end

slot0_0.SetPlayerMessageCardActive = function(slot0, slot1, slot2)
	for slot6 = 0, slot1.childCount - 1 do
		if _.contains(slot2, slot6) then
			SetActive(slot1:GetChild(slot6), true)
		else
			SetActive(slot1:GetChild(slot6), false)
		end
	end
end

slot0_0.SetEmoji = function(slot0, slot1_1, slot2_1)
	local slot3
	slot3 = PoolMgr.GetInstance()

	slot3:GetPrefab("emoji/" .. slot2_1, slot2_1, true, function (slot0)
		local slot1
		if not IsNil(slot1_1) then
			slot0.name = slot2_1
			tf(slot0).sizeDelta = slot1_1.sizeDelta
			tf(slot0).anchoredPosition = Vector2.zero
			slot1 = slot0:GetComponent("Animator")

			if slot1 then
				slot1.enabled = true
			end

			setParent(slot0, slot1_1, false)
		else
			PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot2_1, slot2_1, slot0)
		end
	end)
end

slot0_0.ClearEmoji = function(slot0, slot1)
	eachChild(slot1, function (slot0)
		slot1 = go(slot0)

		PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot1.name, slot1.name, slot1)
	end)
end

slot0_0.UpdateOptionPanel = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot2_1[#slot2_1].option

	if slot3_1 and type(slot3_1) == "table" then
		slot0_1.shouldShowOption = true
		slot0_1.optionCount = #slot3_1

		slot0_1:SetOptionPanelActive(true)
		slot0_1.optionList:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				local slot3_2
				slot3_2 = slot3_1[slot1 + 1]

				setText(slot2:Find("Text"), HXSet.hxLan(slot3_2[2]))
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(InstagramChatMediator.REPLY, slot1_1.topicId, slot2_1[#slot2_1].id, slot3_2[1])
					pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(1, slot1_1.topicId, 1))
				end, SFX_PANEL)
			end
		end)
		slot0_1.optionList:align(#slot3_1)
	else
		slot0_1:SetOptionPanelActive(false)

		slot0_1.shouldShowOption = false
	end
end

slot0_0.SetOptionPanelActive = function(slot0, slot1)
	local slot3, slot4
	SetActive(slot0.optionPanel, slot1)

	slot2 = slot0.rightPanel:Find("chat/messageScroll/Viewport/Content"):GetComponent(typeof(VerticalLayoutGroup))
	slot3 = UnityEngine.RectOffset.New()
	slot3.left = 0
	slot3.right = 0
	slot3.top = 0
	slot4 = slot0.rightPanel:Find("chat/messageScroll/Scrollbar Vertical"):GetComponent(typeof(RectTransform))

	if slot1 then
		slot3.bottom = 42 + 88 * slot0.optionCount
		slot4.sizeDelta = Vector2(slot0.messageScrollWidth, -slot3.bottom)
	else
		slot3.bottom = 50
		slot4.sizeDelta = Vector2(slot0.messageScrollWidth, 0)
	end

	slot2.padding = slot3

	scrollToBottom(slot0.rightPanel:Find("chat/messageScroll"))
end

slot0_0.SetFilterPanel = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1
	slot0_1.readFilter = slot0_1.readFilter or slot0_0.ReadType[1]
	slot0_1.typeFilter = slot0_1.typeFilter or slot0_0.TypeType[1]
	slot0_1.campFilter = slot0_1.campFilter or {
		slot0_0.CampIds[1]
	}
	slot1_1 = slot0_1.filterUI:Find("panel/filterScroll/Viewport/Content/read")
	slot2_1 = slot0_1.filterUI:Find("panel/filterScroll/Viewport/Content/type")
	slot3_1 = slot0_1.filterUI:Find("panel/filterScroll/Viewport/Content/camp")
	slot4_1 = UIItemList.New(slot3_1, slot3_1:Find("option"))

	onButton(slot0_1, slot0_1.filterBtn, function ()
		local slot5
		SetActive(slot0_1.filterUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.filterUI)

		for slot3, slot4 in ipairs(slot0_0.ReadType) do
			local slot6_2
			slot5 = slot1_1:GetChild(slot3)
			slot6_2 = slot5:Find("selectedFrame")

			SetActive(slot6_2, slot0_1.readFilter == slot4)
			onButton(slot0_1, slot5, function ()
				for slot3, slot4 in ipairs(slot0_0.ReadType) do
					SetActive(slot1_1:GetChild(slot3):Find("selectedFrame"), false)
				end

				SetActive(slot6_2, true)
			end, SFX_PANEL)
		end

		for slot3, slot4 in ipairs(slot0_0.TypeType) do
			local slot6_2_1
			slot5 = slot2_1:GetChild(slot3)
			slot6_2_1 = slot5:Find("selectedFrame")

			SetActive(slot6_2_1, slot0_1.typeFilter == slot4)
			onButton(slot0_1, slot5, function ()
				for slot3, slot4 in ipairs(slot0_0.TypeType) do
					SetActive(slot2_1:GetChild(slot3):Find("selectedFrame"), false)
				end

				SetActive(slot6_2_1, true)
			end, SFX_PANEL)
		end

		slot4_1:make(function (slot0, slot1_3, slot2)
			if slot0 == UIItemList.EventUpdate then
				local slot3_3
				setText(slot2:Find("Text"), i18n(slot0_0.CampNames[slot1_3 + 1]))

				slot3_3 = slot2:Find("selectedFrame")

				SetActive(slot3_3, _.contains(slot0_1.campFilter, slot0_0.CampIds[slot1_3 + 1]))
				onButton(slot0_1, slot2, function ()
					local slot0, slot1, slot5
					if slot1_3 == 0 then
						SetActive(slot3_3, true)

						for slot3 = 2, #slot0_0.CampIds do
							SetActive(slot3_1:GetChild(slot3 - 1):Find("selectedFrame"), false)
						end
					else
						SetActive(slot3_3, not isActive(slot3_3))

						slot0 = true
						slot1 = true

						for slot5 = 2, #slot0_0.CampIds do
							if not isActive(slot3_1:GetChild(slot5 - 1):Find("selectedFrame")) then
								slot0 = false
							end

							if isActive(slot3_1:GetChild(slot5 - 1):Find("selectedFrame")) then
								slot1 = false
							end
						end

						if slot0 then
							slot5 = "selectedFrame"

							SetActive(slot3_1:GetChild(0):Find(slot5), true)

							for slot5 = 2, #slot0_0.CampIds do
								SetActive(slot3_1:GetChild(slot5 - 1):Find("selectedFrame"), false)
							end
						elseif slot1 then
							SetActive(slot3_1:GetChild(0):Find("selectedFrame"), true)
						else
							SetActive(slot3_1:GetChild(0):Find("selectedFrame"), false)
						end
					end
				end, SFX_PANEL)
			end
		end)
		slot4_1:align(#slot0_0.CampIds)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterUI:Find("bg"), function ()
		slot0_1:CloseFilterPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterUI:Find("panel/bottom/close"), function ()
		slot0_1:CloseFilterPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterUI:Find("panel/bottom/ok"), function ()
		for slot3, slot4 in ipairs(slot0_0.ReadType) do
			if isActive(slot1_1:GetChild(slot3):Find("selectedFrame")) then
				slot0_1.readFilter = slot4
			end
		end

		for slot3, slot4 in ipairs(slot0_0.TypeType) do
			if isActive(slot2_1:GetChild(slot3):Find("selectedFrame")) then
				slot0_1.typeFilter = slot4
			end
		end

		slot0_1.campFilter = {}

		for slot3, slot4 in ipairs(slot0_0.CampIds) do
			if isActive(slot3_1:GetChild(slot3 - 1):Find("selectedFrame")) then
				table.insert(slot0_1.campFilter, slot4)
			end
		end

		slot0_1:CloseFilterPanel()
		slot0_1:SetFilterResult()
	end, SFX_PANEL)
end

slot0_0.SetFilterResult = function(slot0)
	local slot1, slot2, slot3, slot7, slot8
	slot1 = true
	slot2 = false

	if not slot0.readFilter then
		slot0.readFilter = slot0_0.ReadType[1]
		slot0.typeFilter = slot0_0.TypeType[1]
		slot0.campFilter = {
			slot0_0.CampIds[1]
		}
	end

	slot0.chatList = table.insertto({}, slot0.allChatList)

	for slot6 = #slot0.chatList, 1, -1 do
		slot7 = slot0.chatList[slot6]
		slot8 = true

		if slot0.readFilter ~= "all" and slot7:GetCharacterEndFlag() ~= (slot0.readFilter == "hasReaded" and 1 or 0) then
			slot8 = false
		end

		if slot0.typeFilter ~= "all" and slot7.type ~= (slot0.typeFilter == "single" and 1 or 2) then
			slot8 = false
		end

		if not _.contains(slot0.campFilter, 0) and not _.contains(slot0.campFilter, slot7.nationality) then
			slot8 = false
		end

		if not slot8 then
			table.remove(slot0.chatList, slot6)
		end

		if slot8 then
			slot1 = false
		end

		if slot0.currentChat and slot0.currentChat.characterId == slot7.characterId and slot8 then
			slot2 = true
		end
	end

	slot3 = slot0.readFilter == "all" and slot0.typeFilter == "all" and _.contains(slot0.campFilter, 0)

	SetActive(slot0.isFiltered, not slot3)

	if slot3 then
		slot0:InsertOfficialAccounts()
	end

	if slot1 then
		SetActive(slot0.leftPanel:Find("charaScroll"), false)
		SetActive(slot0._tf:Find("main/noFilteredMessageBg"), true)
		SetActive(slot0.rightPanel, false)
		SetActive(slot0._tf:Find("main/rightNoMessageBg"), false)
	else
		SetActive(slot0.leftPanel:Find("charaScroll"), true)
		slot0.charaScrollrect:SetTotalCount(#slot0.chatList)
		SetActive(slot0._tf:Find("main/noFilteredMessageBg"), false)

		if slot2 then
			SetActive(slot0.rightPanel, true)
			SetActive(slot0._tf:Find("main/rightNoMessageBg"), false)
		else
			SetActive(slot0.rightPanel, false)
			SetActive(slot0._tf:Find("main/rightNoMessageBg"), true)

			slot0.currentChat = nil

			if slot0.cancelFrame then
				slot0.cancelFrame()

				slot0.cancelFrame = nil
			end
		end
	end
end

slot0_0.CloseFilterPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.filterUI, slot0._tf:Find("subPages"))
	SetActive(slot0.filterUI, false)
end

slot0_0.SetTopicPanel = function(slot0_1, slot1_1)
	SetActive(slot0_1.topicBtn:Find("tip"), slot1_1:GetCharacterEndFlagExceptCurrent() == 0)
	onButton(slot0_1, slot0_1.topicBtn, function ()
		local slot2, slot0_2, slot1_2
		SetActive(slot0_1.topicUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.topicUI)

		slot0_1.currentTopic = nil

		slot1_1:SortTopicList()

		slot0_2 = {}
		slot1_2 = {}

		for slot5, slot6 in ipairs(slot1_1.topics) do
			if slot6.active then
				if slot6.isII then
					table.insert(slot1_2, slot6)
				else
					table.insert(slot0_2, slot6)
				end
			end
		end

		setActive(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/self"), #slot0_2 > 0)
		setActive(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/other"), #slot1_2 > 0)
		setActive(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/line"), #slot0_2 > 0 and #slot1_2 > 0)

		if #slot0_2 > 0 then
			slot2 = UIItemList.New(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/self"), slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/self/topic"))

			slot2:make(function (slot0, slot1, slot2)
				if slot0 == UIItemList.EventUpdate then
					slot0_1:SetTopic(slot2, slot1_1, slot0_2[slot1 + 1], slot0_2, slot1_2)
				end
			end)
			slot2:align(#slot0_2)
		end

		if #slot1_2 > 0 then
			slot2 = UIItemList.New(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/other"), slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/other/topic"))

			slot2:make(function (slot0, slot1, slot2)
				if slot0 == UIItemList.EventUpdate then
					slot0_1:SetTopic(slot2, slot1_1, slot1_2[slot1 + 1], slot0_2, slot1_2)
				end
			end)
			slot2:align(#slot1_2)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topicUI:Find("bg"), function ()
		slot0_1:CloseTopicPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topicUI:Find("panel/bottom/close"), function ()
		slot0_1:CloseTopicPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topicUI:Find("panel/bottom/ok"), function ()
		local slot0
		slot0_1:emit(InstagramChatMediator.SET_CURRENT_TOPIC, slot0_1.currentTopic.topicId)
		slot0_1:CloseTopicPanel()

		slot0 = slot0_1.rightPanel:GetComponent(typeof(Animation))

		slot0:Stop()
		slot0:Play("anim_newinstagram_chat_right_in")
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(0, slot0_1.currentTopic.topicId, 1))
	end, SFX_PANEL)
end

slot0_0.SetTopic = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1, slot5_1)
	setScrollText(slot1_1:Find("mask/name"), HXSet.hxLan(slot3_1.name))
	SetActive(slot1_1:Find("lock"), not slot3_1.active)
	SetActive(slot1_1:Find("waiting"), slot3_1.active and slot3_1:isWaiting())
	SetActive(slot1_1:Find("complete"), slot3_1.active and slot3_1:IsCompleted())
	SetActive(slot1_1:Find("selectedFrame"), slot2.currentTopicId == slot3_1.topicId)
	SetActive(slot1_1:Find("selected"), slot2.currentTopicId == slot3_1.topicId)
	SetActive(slot1_1:Find("tip"), slot3_1.active and not slot3_1:IsCompleted())

	if slot2.currentTopicId == slot3_1.topicId then
		slot0_1.currentTopic = slot3_1
	end

	SetActive(slot1_1, slot3_1.active)

	if slot3_1.active then
		onButton(slot0_1, slot1_1, function ()
			for slot3 = 1, #slot4_1 do
				SetActive(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/self"):GetChild(slot3 - 1):Find("selectedFrame"), false)
			end

			for slot3 = 1, #slot5_1 do
				SetActive(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/other"):GetChild(slot3 - 1):Find("selectedFrame"), false)
			end

			SetActive(slot1_1:Find("selectedFrame"), true)

			slot0_1.currentTopic = slot3_1
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot1_1, function ()
			pg.TipsMgr.GetInstance():ShowTips(slot3_1.unlockDesc)
		end, SFX_PANEL)
	end
end

slot0_0.CloseTopicPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.topicUI, slot0._tf:Find("subPages"))
	SetActive(slot0.topicUI, false)
end

slot0_0.SetBackgroundPanel = function(slot0_1, slot1_1)
	local slot4
	if slot1_1.type == 2 then
		SetActive(slot0_1.backgroundBtn, false)

		return
	end

	SetActive(slot0_1.backgroundBtn, true)
	onButton(slot0_1, slot0_1.backgroundBtn, function ()
		local slot1, slot0_2
		SetActive(slot0_1.backgroundUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.backgroundUI)

		slot0_1.currentBgId = nil
		slot0_2 = slot1_1:GetSkins()
		slot1 = UIItemList.New(slot0_1.backgroundUI:Find("panel/backgroundScroll/Viewport/Content"), slot0_1.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background"))

		slot1:make(function (slot0, slot1_3, slot2_3)
			local slot3, slot7
			if slot0 == UIItemList.EventUpdate then
				local slot4_3, slot6_3
				slot3 = slot0_2[slot1_3 + 1]
				slot4_3 = slot3.id

				LoadImageSpriteAsync("herohrzicon/" .. slot3.painting, slot2_3:Find("skinMask/skin"), false)
				setScrollText(slot2_3:Find("skinMask/Panel/mask/Text"), slot3.name)

				slot6_3 = getProxy(ShipSkinProxy):hasSkin(slot3.id)
				slot6_3 = slot6_3 or slot3.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or slot3.skin_type == ShipSkin.SKIN_TYPE_PROPOSE or slot3.skin_type == ShipSkin.SKIN_TYPE_REMAKE

				SetActive(slot2_3:Find("lockFrame"), not slot6_3)

				if slot1_1.skinId ~= 0 then
					SetActive(slot2_3:Find("selectedFrame"), slot1_1.skinId == slot4_3)
					SetActive(slot2_3:Find("selected"), slot1_1.skinId == slot4_3)

					if slot1_1.skinId == slot4_3 then
						slot0_1.currentBgId = slot4_3
					end
				else
					slot7 = slot1_1:GetPaintingId()

					SetActive(slot2_3:Find("selectedFrame"), slot7 == slot4_3)
					SetActive(slot2_3:Find("selected"), slot7 == slot4_3)

					if slot7 == slot4_3 then
						slot0_1.currentBgId = slot4_3
					end
				end

				onButton(slot0_1, slot2_3, function ()
					local slot3
					if slot6_3 then
						slot3 = "selectedFrame"

						SetActive(slot2_3:Find(slot3), true)

						for slot3 = 1, #slot0_2 do
							if slot3 ~= slot1_3 + 1 then
								SetActive(slot0_1.backgroundUI:Find("panel/backgroundScroll/Viewport/Content"):GetChild(slot3 - 1):Find("selectedFrame"), false)
							end
						end

						slot0_1.currentBgId = slot4_3
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("juuschat_background_tip2"))
					end
				end, SFX_PANEL)
			end
		end)
		slot1:align(#slot0_2)
	end, SFX_PANEL)

	slot4 = slot0_1.backgroundUI

	onButton(slot0_1, slot4:Find("bg"), function ()
		slot0_1:CloseBackgroundPanel()
	end, SFX_PANEL)

	slot4 = slot0_1.backgroundUI

	onButton(slot0_1, slot4:Find("panel/bottom/close"), function ()
		slot0_1:CloseBackgroundPanel()
	end, SFX_PANEL)

	slot4 = slot0_1.backgroundUI

	onButton(slot0_1, slot4:Find("panel/bottom/ok"), function ()
		slot0_1:emit(InstagramChatMediator.SET_CURRENT_BACKGROUND, slot1_1.characterId, slot0_1.currentBgId)
		slot0_1:CloseBackgroundPanel()
	end, SFX_PANEL)
end

slot0_0.CloseBackgroundPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.backgroundUI, slot0._tf:Find("subPages"))
	SetActive(slot0.backgroundUI, false)
end

slot0_0.SetRedPacketPanel = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	local slot9
	onButton(slot0_1, slot1, function ()
		local slot1, slot2
		SetActive(slot0_1.redPacketUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.redPacketUI)
		setImageSprite(slot0_1.redPacketUI:Find("panel/charaBg/chara"), LoadSprite("qicon/" .. slot4_1), false)

		if not slot3_1 then
			slot1 = slot0_1.redPacketUI

			SetActive(slot1:Find("panel/panelBg"), true)

			slot1 = slot0_1.redPacketUI

			SetActive(slot1:Find("panel/openImg"), false)

			slot1 = slot0_1.redPacketUI

			SetActive(slot1:Find("panel/get"), true)

			slot1 = slot0_1.redPacketUI

			SetActive(slot1:Find("panel/got"), false)

			slot1 = slot0_1.redPacketUI

			SetActive(slot1:Find("panel/detail"), false)

			slot1 = slot0_1.redPacketUI

			setText(slot1:Find("panel/get/titleBg/title"), slot2_1.desc)

			slot2 = slot0_1.redPacketUI

			onButton(slot0_1, slot2:Find("panel/get/getBtn"), function ()
				slot0_1:emit(InstagramChatMediator.GET_REDPACKET, slot5_1, slot6_1, slot2_1.id)
			end, SFX_PANEL)
		else
			slot0_1:UpdateRedPacketUI(slot2_1.id)
		end
	end, SFX_PANEL)

	slot9 = slot0_1.redPacketUI

	onButton(slot0_1, slot9:Find("bg"), function ()
		local slot0
		slot0_1:CloseRedPacketPanel()

		if slot0_1.canFresh then
			slot0_1.canFresh = false
			slot0 = slot0_1.currentChat.currentTopic:GetDisplayWordList()

			if slot0[#slot0].type == 0 then
				slot0_1:UpdateCharaList(false, false)
			else
				slot0_1:UpdateCharaList(true, false)
			end
		end
	end, SFX_PANEL)
end

slot0_0.UpdateRedPacketUI = function(slot0_1, slot1)
	local slot5, slot6, slot2_1, slot3_1
	slot2_1 = slot2_0[slot1]

	SetActive(slot0_1.redPacketUI:Find("panel/panelBg"), true)
	SetActive(slot0_1.redPacketUI:Find("panel/openImg"), false)
	SetActive(slot0_1.redPacketUI:Find("panel/get"), false)
	SetActive(slot0_1.redPacketUI:Find("panel/got"), true)
	SetActive(slot0_1.redPacketUI:Find("panel/detail"), false)

	slot3_1 = Drop.Create(slot2_1.content)
	slot3_1.count = 0

	updateDrop(slot0_1.redPacketUI:Find("panel/got/item"), slot3_1)
	onButton(slot0_1, slot0_1.redPacketUI:Find("panel/got/item"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot0_1.redPacketUI:Find("panel/got/item/icon_bg"):GetComponent(typeof(Image)).enabled = false
	slot0_1.redPacketUI:Find("panel/got/item/icon_bg/frame"):GetComponent(typeof(Image)).enabled = false

	setText(slot0_1.redPacketUI:Find("panel/got/awardCount"), slot2_1.content[3])

	if slot2_1.type == 1 then
		SetActive(slot0_1.redPacketUI:Find("panel/got/detailBtn"), false)
	else
		slot5 = slot0_1.redPacketUI

		SetActive(slot5:Find("panel/got/detailBtn"), true)

		slot6 = slot0_1.redPacketUI

		onButton(slot0_1, slot6:Find("panel/got/detailBtn"), function ()
			local slot2, slot6, slot0_2, slot1_2
			SetActive(slot0_1.redPacketUI:Find("panel/panelBg"), false)
			SetActive(slot0_1.redPacketUI:Find("panel/openImg"), true)
			SetActive(slot0_1.redPacketUI:Find("panel/got"), false)
			SetActive(slot0_1.redPacketUI:Find("panel/detail"), true)

			slot0_2 = 0
			slot1_2 = 0
			slot6 = "panel/detail/detailScroll/Viewport/Content/charaGetCard"
			slot2 = UIItemList.New(slot0_1.redPacketUI:Find("panel/detail/detailScroll/Viewport/Content"), slot0_1.redPacketUI:Find(slot6))

			slot2:make(function (slot0, slot1, slot2)
				local slot3, slot4, slot5
				if slot0 == UIItemList.EventUpdate then
					local slot6_3
					slot3 = slot2_1.group_receive[slot1 + 1]
					slot4 = slot3[1]
					slot5 = {
						slot3[2],
						slot3[3],
						slot3[4]
					}

					if slot3[1] ~= 0 then
						slot6_3 = "unknown"

						if slot1_0[slot4] then
							slot6_3 = slot1_0[slot4].sculpture
						end

						setImageSprite(slot2:Find("charaBg/chara"), LoadSprite("qicon/" .. slot6_3), false)
					else
						setImageSprite(slot2:Find("charaBg/chara"), GetSpriteFromAtlas("ui/InstagramUI_atlas", "txdi_3"), false)
					end

					slot6_3 = Drop.Create(slot5)
					slot6_3.count = 0

					updateDrop(slot2:Find("item"), slot6_3)
					onButton(slot0_1, slot2:Find("item"), function ()
						slot0_1:emit(BaseUI.ON_DROP, slot6_3)
					end, SFX_PANEL)

					slot2:Find("item/icon_bg"):GetComponent(typeof(Image)).enabled = false
					slot2:Find("item/icon_bg/frame"):GetComponent(typeof(Image)).enabled = false

					setText(slot2:Find("awardCount"), slot3[4])

					if slot1_2 < slot3[4] then
						slot0_2 = slot1
						slot1_2 = slot3[4]
					end
				end
			end)
			slot2:align(#slot2_1.group_receive)

			for slot6 = 1, #slot2_1.group_receive do
				SetActive(slot0_1.redPacketUI:Find("panel/detail/detailScroll/Viewport/Content"):GetChild(slot6 - 1):Find("charaBg/king"), slot0_2 == slot6 - 1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.CloseRedPacketPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.redPacketUI, slot0._tf:Find("subPages"))
	SetActive(slot0.redPacketUI, false)
end

slot0_0.SetData = function(slot0)
	slot1 = getProxy(InstagramChatProxy)
	slot0.allChatList = slot1:GetChatList()
	slot0.chatList = table.insertto({}, slot0.allChatList)

	slot1:SortChatList()
end

slot0_0.willExit = function(slot0)
	slot1 = slot0.rightPanel:Find("chat/paintingMask/painting")

	if slot0.paintingName then
		retPaintingPrefab(slot1, slot0.paintingName)

		slot0.paintingName = nil
	end

	slot0:RemoveAllTimer()
	slot0:EixtOfficialAccounts()
end

slot0_0.StartTimer = function(slot0, slot1, slot2)
	slot3 = Timer.New(slot1, slot2, 1)

	slot3:Start()
	table.insert(slot0.timerList, slot3)
end

slot0_0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in ipairs(slot0.timerList) do
		slot5:Stop()
	end

	slot0.timerList = {}
end

slot0_0.StartTimer2 = function(slot0, slot1, slot2)
	slot0.timer = Timer.New(slot1, slot2, 1)

	slot0.timer:Start()
end

slot0_0.SpeedUpMessage = function(slot0_1)
	local slot1, slot2
	slot1 = pg.gameset.juuschat_dialogue_trigger_time.key_value / 1000
	slot2 = pg.gameset.juuschat_entering_time.key_value / 1000

	for slot6, slot7 in ipairs(slot0_1.timerList) do
		if slot7.running then
			if slot7.duration == slot2 then
				slot7.time = 0.05
			elseif slot7.time - slot1 < 0.05 then
				slot7.time = 0.05

				slot0_1:StartTimer2(function ()
					slot0_1:SpeedUpWaiting()
				end, 0.05)
			else
				slot7.time = slot7.time - slot1
			end
		end
	end
end

slot0_0.SpeedUpWaiting = function(slot0)
	slot1 = pg.gameset.juuschat_entering_time.key_value / 1000

	for slot5, slot6 in ipairs(slot0.timerList) do
		if slot6.running and slot6.duration == slot1 then
			slot6.time = 0.05

			break
		end
	end
end

slot0_0.ChangeFresh = function(slot0)
	slot0.canFresh = true
end

slot0_0.ChangeCharaTextFunc = function(slot0, slot1_1, slot2_1)
	local slot3
	slot3 = function(slot0)
		if slot0:Find("chat/id"):GetComponent(typeof(Text)).text == tostring(slot1_1) then
			setText(slot0:Find("chat/msg"), slot2_1)
		end
	end

	for slot7 = 0, slot0.charaScrollContent.childCount - 1 do
		slot3(slot0.charaScrollContent:GetChild(slot7))
	end
end

slot0_0.ResetCharaTextFunc = function(slot0, slot1_1)
	local slot2
	slot2 = function(slot0)
		if slot0:Find("chat/id"):GetComponent(typeof(Text)).text == tostring(slot1_1) then
			setText(slot0:Find("chat/msg"), slot0:Find("chat/displayWord"):GetComponent(typeof(Text)).text)
		end
	end

	for slot6 = 0, slot0.charaScrollContent.childCount - 1 do
		slot2(slot0.charaScrollContent:GetChild(slot6))
	end
end

slot0_0.SetEndAniEvent = function(slot0, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetComponent(typeof(DftAniEvent))

	if slot3_1 then
		slot3_1:SetEndEvent(function ()
			slot2_1()
			slot3_1:SetEndEvent(nil)
		end)
	end
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.filterUI) then
		slot0:CloseFilterPanel()

		return
	end

	if isActive(slot0.topicUI) then
		slot0:CloseTopicPanel()

		return
	end

	if isActive(slot0.backgroundUI) then
		slot0:CloseBackgroundPanel()

		return
	end

	if isActive(slot0.redPacketUI) then
		slot0:CloseRedPacketPanel()

		return
	end

	if isActive(slot0.rightOfficialAccountsPanel) and isActive(slot0.rightOfficialAccountsInfoPanel) then
		slot0:ExitOfficialAccountsInfo()

		return
	end

	slot0:emit(InstagramChatMediator.CLOSE_ALL)
end

slot0_0.InitOfficialAccounts = function(slot0)
	slot0.rightOfficialAccountsListPanel = slot0.rightOfficialAccountsPanel:Find("officialAccountsPanel")
	slot0.rightOfficialAccountsInfoPanel = slot0.rightOfficialAccountsPanel:Find("officialAccountsInfoPanel")

	setText(slot0.rightOfficialAccountsListPanel:Find("topBg/Text"), i18n("juusoa_title"))
	setText(slot0.rightOfficialAccountsInfoPanel:Find("topBg/Text"), i18n("juusoa_title"))

	slot0.officialAccountsScroll = slot0.rightOfficialAccountsListPanel:Find("charaScroll"):GetComponent("LScrollRect")
	slot0.officialAccountsScroll.onInitItem = handler(slot0, slot0.OfficialAccountsInitItem)
	slot0.officialAccountsScroll.onUpdateItem = handler(slot0, slot0.OfficialAccountsUpdateItem)
	slot0.downloadmgr = BulletinBoardMgr.Inst
	slot0.sprites = {}
	slot0.toDownloadList = {}
	slot0.officialAccountsInfoScroll = slot0.rightOfficialAccountsInfoPanel:Find("scroll"):GetComponent(typeof(ScrollRect))
	slot0.officialAccountsInfoItem = slot0.rightOfficialAccountsInfoPanel:Find("scroll/content/infoItem")
	slot0.commentList = UIItemList.New(slot0.rightOfficialAccountsInfoPanel:Find("scroll/content/commentPanel"), slot0.rightOfficialAccountsInfoPanel:Find("scroll/content/commentPanel/tpl"))
	slot0.commentPanel = slot0.rightOfficialAccountsInfoPanel:Find("last/bg2")
	slot0.optionalPanel = slot0.rightOfficialAccountsInfoPanel:Find("last/bg2/option")

	setActive(slot0.rightOfficialAccountsPanel, false)
	setActive(slot0.rightOfficialAccountsInfoPanel, false)
end

slot0_0.UpdateOfficialAccounts = function(slot0, slot1)
	setActive(slot0.rightChatPanel, false)
	setActive(slot0.rightOfficialAccountsPanel, true)
	setActive(slot0.rightOfficialAccountsListPanel, true)
	setActive(slot0.rightOfficialAccountsInfoPanel, false)

	slot0.currentChat = slot1
	slot0.instagramOfficialAccounts = {}

	for slot5, slot6 in pairs(getProxy(InstagramProxy):GetOfficialAccounts()) do
		table.insert(slot0.instagramOfficialAccounts, slot6)
	end

	table.sort(slot0.instagramOfficialAccounts, function (slot0, slot1)
		return slot1.id < slot0.id
	end)
	slot0.officialAccountsScroll:SetTotalCount(#slot0.instagramOfficialAccounts)
end

slot0_0.OfficialAccountsInitItem = function(slot0, slot1)
	slot0.officialAccountsItemList[slot1] = InstagramOfficialAccountsItem.New(tf(slot1), slot0)
end

slot0_0.OfficialAccountsUpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot9, slot4_1
	slot3 = slot0_1.officialAccountsItemList[slot2]

	if slot3 == nil then
		slot0_1:OfficialAccountsInitItem(slot2)

		slot3 = slot0_1.officialAccountsItemList[slot2]
	end

	slot4_1 = slot0_1.instagramOfficialAccounts[slot1 + 1]
	slot5 = tf(slot2)

	slot3:SetData(slot4_1.id)

	slot9 = slot5:Find("Image")

	slot0_1:SetImageByUrl(slot4_1.oaListPic, slot9:GetComponent(typeof(RawImage)))
	onButton(slot0_1, slot5, function ()
		slot0_1.currentOfficalID = slot4_1.id

		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(0, slot4_1.id, 2))
		slot0_1:ShowOfficialAccountsInfo(slot4_1)
		slot0_1:ReadOfficialAccountComment()

		slot0_1.officialAccountsInfoScroll.verticalNormalizedPosition = 1
	end, SFX_PANEL)
end

slot0_0.ShowOfficialAccountsInfo = function(slot0_1, slot1_1)
	local slot2, slot3
	setActive(slot0_1.rightOfficialAccountsListPanel, false)
	setActive(slot0_1.rightOfficialAccountsInfoPanel, true)
	slot0_1:CloseCommentPanel()
	onButton(slot0_1, slot0_1.rightOfficialAccountsInfoPanel:Find("topBg"), function ()
		slot0_1:ExitOfficialAccountsInfo()
	end, SFX_PANEL)
	setScrollText(slot0_1.officialAccountsInfoItem:Find("title/Text"), HXSet.hxLan(slot1_1:getConfig("title")))
	setText(slot0_1.officialAccountsInfoItem:Find("content"), slot1_1:GetContent())
	slot0_1:SetImageByUrl(slot1_1:GetImage(), slot0_1.officialAccountsInfoItem:Find("Image/Image"):GetComponent(typeof(RawImage)))
	setText(slot0_1.officialAccountsInfoItem:Find("bottom/time"), slot1_1:GetPushTime())
	slot0_1:UpdateLinkBtn(slot1_1.id)
	onButton(slot0_1, slot0_1.officialAccountsInfoItem:Find("bottom/time/share"), function ()
		slot0_1:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_SHARE, slot1_1.id)
	end, SFX_PANEL)
	slot0_1:UpdateCommentList(slot1_1.id)
	Canvas.ForceUpdateCanvases()
	onToggle(slot0_1, slot0_1.commentPanel, function (slot0)
		if slot0 then
			slot0_1:OpenCommentPanel(slot1_1.id)
		else
			slot0_1:CloseCommentPanel()
		end
	end, SFX_PANEL)

	slot2 = slot1_1:getConfig("official_type") == InstagramConst.OFFICIAL_TYPE.STORY
	slot3 = EasterEggTools.GetActivity()

	if slot3 then
		slot2 = slot2 and not EasterEggTools.IsEnabled(slot3, EasterEggConst.SCENE.InstagramMainUI)
	end

	setActive(slot0_1.officialAccountsInfoItem:Find("easterEgg"), slot2)
end

slot0_0.ExitOfficialAccountsInfo = function(slot0)
	setActive(slot0.rightOfficialAccountsListPanel, true)
	setActive(slot0.rightOfficialAccountsInfoPanel, false)

	slot0.currentOfficalID = nil
end

slot0_0.UpdateLinkBtn = function(slot0_1, slot1)
	local slot3, slot4, slot2_1
	slot2_1 = getProxy(InstagramProxy):GetOfficialAccounts()[slot1]
	slot3 = slot2_1:IsLiking()
	slot4 = slot0_1.officialAccountsInfoItem:Find("bottom/notCare")

	if not slot3 then
		onButton(slot0_1, slot4, function ()
			slot0_1:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_LIKE, slot2_1.id)
		end, SFX_PANEL)
	else
		removeOnButton(slot4)
	end

	setActive(slot4, not slot3)
	setActive(slot0_1.officialAccountsInfoItem:Find("bottom/care"), slot3)
	setText(slot0_1.officialAccountsInfoItem:Find("bottom/careText"), i18n("ins_word_like", slot2_1:GetLikeCnt()))
end

slot0_0.UpdateCommentList = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	if slot0_1.currentOfficalID ~= slot1 then
		return
	end

	slot2 = getProxy(InstagramProxy):GetOfficialAccounts()[slot1]

	if not slot2 then
		return
	end

	slot3_1, slot4 = slot2:GetCanDisplayComments()

	table.sort(slot3_1, function (slot0, slot1)
		return slot0.time < slot1.time
	end)
	slot0_1.commentList:make(function (slot0, slot1, slot2_2)
		local slot3, slot4, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]
			slot4 = slot3:HasReply()

			setText(slot2_2:Find("main/reply"), slot3:GetReplyBtnTxt())
			setText(slot2_2:Find("main/content"), HXSet.hxLan(SwitchSpecialChar(slot3:GetContent())))
			setText(slot2_2:Find("main/bubble/Text"), slot3:GetReplyCnt())
			setText(slot2_2:Find("main/time"), slot3:GetTime())

			if slot3:GetType() == Instagram.TYPE_PLAYER_COMMENT then
				slot6, slot7 = slot3:GetIcon()

				setImageSprite(slot2_2:Find("main/head/icon"), GetSpriteFromAtlas(slot6, slot7))
			else
				setImageSprite(slot2_2:Find("main/head/icon"), LoadSprite("qicon/" .. slot3:GetIcon()), false)
			end

			if slot4 then
				onToggle(slot0_1, slot2_2:Find("main/bubble"), function (slot0)
					setActive(slot2_2:Find("replys"), slot0)
				end, SFX_PANEL)
				slot0_1:UpdateReplys(slot2_2, slot3)
				triggerToggle(slot2_2:Find("main/bubble"), true)
			else
				setActive(slot2_2:Find("replys"), false)
				triggerToggle(slot2_2:Find("main/bubble"), false)
			end

			slot2_2:Find("main/bubble"):GetComponent(typeof(Toggle)).enabled = slot4
		end
	end)
	Canvas.ForceUpdateCanvases()
	slot0_1.commentList:align(#slot3_1)
end

slot0_0.UpdateReplys = function(slot0, slot1, slot2)
	local slot4, slot5, slot3_1
	slot3_1, slot4 = slot2:GetCanDisplayReply()
	slot5 = UIItemList.New(slot1:Find("replys"), slot1:Find("replys/sub"))

	table.sort(slot3_1, function (slot0, slot1)
		if slot0.level == slot1.level then
			if slot0.time == slot1.time then
				return slot0.id < slot1.id
			else
				return slot0.time < slot1.time
			end
		else
			return slot0.level < slot1.level
		end
	end)
	slot5:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			setImageSprite(slot2:Find("head/icon"), LoadSprite("qicon/" .. slot3:GetIcon()), false)
			setText(slot2:Find("content"), HXSet.hxLan(SwitchSpecialChar(slot3:GetContent())))
		end
	end)
	slot5:align(#slot3_1)
end

slot0_0.OpenCommentPanel = function(slot0_1, slot1_1)
	local slot2, slot4, slot3_1
	slot2 = getProxy(InstagramProxy):GetOfficialAccounts()[slot1_1]

	if not slot2:CanOpenComment() then
		return
	end

	setActive(slot0_1.optionalPanel, true)

	slot3_1 = slot2:GetOptionComment()
	slot0_1.commentPanel.sizeDelta = Vector2(0, #slot3_1 * 120 + 40)
	slot4 = UIItemList.New(slot0_1.optionalPanel, slot0_1.optionalPanel:Find("option1"))

	slot4:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot5_2, slot6_2
			slot3 = slot1 + 1
			slot5_2 = slot3_1[slot3].id
			slot6_2 = slot3_1[slot3].index

			setText(slot2:Find("Text"), HXSet.hxLan(slot3_1[slot3].text))
			onButton(slot0_1, slot2, function ()
				pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildJuusOfficialAccountsClick(1, slot1_1, 2))
				slot0_1:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_COMMENT, slot1_1, slot5_2, slot6_2)
				slot0_1:CloseCommentPanel()
			end, SFX_PANEL)
		end
	end)
	slot4:align(#slot3_1)
end

slot0_0.CloseCommentPanel = function(slot0)
	slot0.commentPanel.sizeDelta = Vector2(0, 0)

	setActive(slot0.optionalPanel, false)
end

slot0_0.ReadOfficialAccountComment = function(slot0)
	local slot1
	if slot0.currentChat and slot0.currentChat.chatType == InstagramConst.INSTAGRAM_CHAT_TYPE.OFFICIAL_ACCOUNT and slot0.currentOfficalID then
		slot1 = getProxy(InstagramProxy):GetOfficialAccounts()[slot0.currentOfficalID]

		if slot1 and not slot1:IsReaded() then
			slot0:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_MARK_READ, slot0.currentOfficalID)
		end
	end
end

slot0_0.RefreshOfficialAccountTips = function(slot0)
	for slot4, slot5 in pairs(slot0.officialAccountsItemList) do
		slot5:RefreshTip()
	end

	slot0.charaScrollrect:SetTotalCount(#slot0.chatList)
end

slot0_0.SetImageByUrl = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot5
	if not slot1_1 or slot1_1 == "" then
		setActive(slot2_1.gameObject, false)

		if slot3_1 then
			slot3_1()
		end
	else
		setActive(slot2_1.gameObject, true)

		slot4 = slot0_1.sprites[slot1_1]

		if slot4 then
			slot2_1.texture = slot4

			if slot3_1 then
				slot3_1()
			end
		else
			slot2_1.enabled = false
			slot5 = slot0_1.downloadmgr

			slot5:GetTexture("ins", "1", slot1_1, UnityEngine.Events.UnityAction_UnityEngine_Texture(function (slot0)
				if slot0_1.exited then
					return
				end

				if not slot0_1.sprites then
					return
				end

				slot0_1.sprites[slot1_1] = slot0
				slot2_1.texture = slot0
				slot2_1.enabled = true

				if slot3_1 then
					slot3_1()
				end
			end))
			table.insert(slot0_1.toDownloadList, slot1_1)
		end
	end
end

slot0_0.AddOfficialAccountsTimer = function(slot0_1)
	local slot2, slot8, slot9
	slot0_1:StopOfficialAccountsTimer()

	slot2 = pg.TimeMgr.GetInstance():GetServerTime()

	for slot6, slot7_1 in pairs(getProxy(InstagramProxy):GetOfficialAccounts()) do
		slot8 = slot7_1:GetFastestRefreshTime()

		if slot8 then
			slot9 = slot8 - slot2

			if slot9 <= 0 then
				slot0_1:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_UPDATE, slot7_1.id)
			else
				slot0_1.officialAccountsTimerList[slot7_1.id] = Timer.New(function ()
					slot0_1:emit(InstagramChatMediator.ON_OFFICIAL_ACCOUNTS_OPERATE, ActivityConst.INSTAGRAM_OP_UPDATE, slot7_1.id)
				end, slot9, 1)

				slot0_1.officialAccountsTimerList[slot7_1.id]:Start()
			end
		end
	end
end

slot0_0.StopOfficialAccountsTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.officialAccountsTimerList) do
		slot0.officialAccountsTimerList[slot4]:Stop()
	end

	slot0.officialAccountsTimerList = {}
end

slot0_0.EixtOfficialAccounts = function(slot0)
	slot0:StopOfficialAccountsTimer()

	slot0.officialAccountsItemList = nil
	slot0.exited = true
	slot0.sprites = nil
	slot1 = ipairs
	slot2 = slot0.toDownloadList or {}

	for slot4, slot5 in slot1(slot2) do
		slot0.downloadmgr:StopLoader(slot5)
	end

	slot0.toDownloadList = {}
end

return slot0_0
