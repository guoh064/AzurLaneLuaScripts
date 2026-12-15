local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("Dorm3dChatLayer", import("view.base.BaseUI"))
slot1_0 = pg.dorm3d_ins_ship_group_template
slot2_0 = pg.dorm3d_ins_redpackage
slot3_0 = pg.emoji_template

slot0.getUIName = function(slot0)
	return "Dorm3dChatUI"
end

slot0.init = function(slot0_1)
	local slot1
	slot0_1.rightPanel = slot0_1._tf:Find("main/rightPanel")
	slot0_1.characterName = slot0_1.rightPanel:Find("rightTop/name")
	slot0_1.careBtn = slot0_1.rightPanel:Find("rightTop/careBtn")
	slot0_1.topicBtn = slot0_1.rightPanel:Find("rightTop/topicBtn")
	slot0_1.backgroundBtn = slot0_1.rightPanel:Find("rightTop/backgroundBtn")
	slot0_1.messageList = UIItemList.New(slot0_1.rightPanel:Find("messageScroll/Viewport/Content"), slot0_1.rightPanel:Find("messageScroll/Viewport/Content/messageCard"))
	slot0_1.optionPanel = slot0_1.rightPanel:Find("optionPanel")
	slot0_1.optionList = UIItemList.New(slot0_1.optionPanel, slot0_1.optionPanel:Find("option"))
	slot0_1.topicUI = slot0_1._tf:Find("subPages/InstagramTopicUI")
	slot0_1.backgroundUI = slot0_1._tf:Find("subPages/InstagramBackgroundUI")
	slot0_1.redPacketUI = slot0_1._tf:Find("subPages/InstagramRedPacketUI")
	slot0_1.pictureUI = slot0_1._tf:Find("subPages/PictureUI")

	setText(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/topic/waiting"), i18n("juuschat_chattip3"))
	setText(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/topic/selected/Text"), i18n("juuschat_label2"))
	setText(slot0_1.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background/selected/Text"), i18n("juuschat_label1"))
	setText(slot0_1.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background/lockFrame/Text"), i18n("juuschat_background_tip1"))

	slot0_1.redPacketGot = slot0_1.redPacketUI:Find("panel/got")
	slot0_1.noMessage = slot0_1.rightPanel:Find("noMessage")

	setText(slot0_1.noMessage:Find("Text"), i18n("dorm3d_ins_no_topics"))
	SetActive(slot0_1.topicUI, false)
	SetActive(slot0_1.backgroundUI, false)
	SetActive(slot0_1.redPacketUI, false)
	SetActive(slot0_1.pictureUI, false)

	slot0_1.timerList = {}
	slot0_1.canFresh = false
	slot1 = slot0_1.rightPanel:Find("messageScroll/Scrollbar Vertical"):GetComponent(typeof(RectTransform))
	slot0_1.messageScrollWidth = slot1.rect.width
	slot0_1.messageScrollHeight = slot1.rect.height

	slot0_1.topicUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	slot0_1.backgroundUI:Find("panel/title"):GetComponent(typeof(Image)):SetNativeSize()
	onButton(slot0_1, slot0_1.rightPanel:Find("closeBtn"), function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	slot0_1:OverlayPanel(slot0_1._tf)
end

slot0.didEnter = function(slot0)
	slot0:SetData()
	slot0:UpdateChat(false, false)
end

slot0.UpdateChat = function(slot0, slot1, slot2)
	SetActive(slot0.rightPanel, true)
	slot0:UpdateChatContent(slot1, slot2)
	slot0:SetTopicPanel(slot0.currentChat)
	slot0:SetBackgroundPanel(slot0.currentChat)

	if not slot1 then
		slot3 = slot0.rightPanel:GetComponent(typeof(Animation))

		slot3:Stop()
		slot3:Play("anim_newinstagram_chat_right_in")
	end
end

slot0.UpdateChatContent = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7
	SetActive(slot0_1.rightPanel, true)
	setText(slot0_1.characterName, slot0_1.currentChat.name)
	SetActive(slot0_1.careBtn:Find("care"), slot0_1.currentChat.care == 1)
	onButton(slot0_1, slot0_1.careBtn, function ()
		slot0_1:emit(Dorm3dChatMediator.CHANGE_CARE, slot0_1.currentChat.characterId, slot0_1.currentChat.care == 0 and 1 or 0)
	end, SFX_PANEL)

	slot4 = slot0_1.rightPanel:Find("paintingMask")
	slot5 = slot4:Find("painting")
	slot6 = slot0_1.rightPanel:Find("groupBackground")

	if not slot0_1.currentChat.groupBackground or slot0_1.currentChat.groupBackground == "" then
		SetActive(slot4, true)
		SetActive(slot6, false)

		slot7 = "unknown"

		if slot0_1.currentChat.skinId == 0 then
			slot7 = slot0_1.currentChat:GetPainting()
		else
			for slot11, slot12 in ipairs(slot0_1.currentChat.skins) do
				if slot12.id == slot0_1.currentChat.skinId then
					slot7 = slot12.painting
				end
			end
		end

		if not slot0_1.paintingName then
			setPaintingPrefabAsync(slot5, slot7, "pifu")

			slot0_1.paintingName = slot7
		elseif slot0_1.paintingName and slot0_1.paintingName ~= slot7 then
			retPaintingPrefab(slot5, slot0_1.paintingName)
			setPaintingPrefabAsync(slot5, slot7, "pifu")

			slot0_1.paintingName = slot7
		end
	else
		SetActive(slot4, false)
		SetActive(slot6, true)

		if slot0_1.paintingName then
			retPaintingPrefab(slot5, slot0_1.paintingName)

			slot0_1.paintingName = nil
		end

		setImageSprite(slot6, LoadSprite("ui/" .. slot0_1.currentChat.groupBackground), true)
	end

	setActive(slot0_1.rightPanel:Find("messageScroll"), slot0_1.currentChat.currentTopic)
	setActive(slot4, slot0_1.currentChat.currentTopic)
	setActive(slot0_1.noMessage, not slot0_1.currentChat.currentTopic)

	if not slot0_1.currentChat.currentTopic then
		return
	end

	slot7 = slot0_1.currentChat.currentTopic:GetDisplayWordList()

	if not slot2 then
		slot0_1:UpdateOptionPanel(slot0_1.currentChat.currentTopic, slot7)
		slot0_1:UpdateMessageList(slot0_1.currentChat.currentTopic, slot7, slot1, slot0_1.currentChat.characterId)
	end

	if not slot1 and slot0_1.currentChat.currentTopic.readFlag == 0 then
		slot0_1:emit(Dorm3dChatMediator.SET_READED, slot0_1.currentChat.characterId, {
			slot0_1.currentChat.currentTopic.topicId
		})
	end
end

slot0.UpdateMessageList = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1, slot6_1, slot9_1, slot7_1, slot8_1, slot10_1, slot11_1
	slot0_1:RemoveAllTimer()

	slot5_1 = nil

	for slot9_1 = #slot2_1, 1, -1 do
		if slot2_1[slot9_1].ship_group == 0 or slot2_1[slot9_1].type == 3 and slot1_1:RedPacketGotFlag(tonumber(slot2_1[slot9_1].param)) then
			slot5_1 = slot9_1

			break
		end
	end

	slot6_1 = {}

	if slot5_1 then
		for slot10_1 = slot5_1, 1, -1 do
			if slot2_1[slot10_1].ship_group == 0 then
				table.insert(slot6_1, slot10_1)
			else
				break
			end
		end
	end

	if slot0_1.shouldShowOption and slot3_1 then
		slot0_1:SetOptionPanelActive(false)
	end

	if slot3_1 then
		slot9_1 = slot0_1.rightPanel

		onButton(slot0_1, slot9_1:Find("messageScroll"), function ()
			slot0_1:SpeedUpMessage()
		end, SFX_PANEL)
	end

	slot7_1 = GetComponent(slot0_1.rightPanel:Find("messageScroll"), typeof(ScrollRect))

	slot8_1 = function(slot0)
		slot7_1.normalizedPosition = Vector2(0, slot0)
	end

	slot9_1 = pg.gameset.juuschat_dialogue_trigger_time.key_value / 1000
	slot10_1 = pg.gameset.juuschat_entering_time.key_value / 1000
	slot11_1 = slot9_1 - slot10_1
	slot0_1.playbackInfos = {}

	slot0_1.messageList:make(function (slot0, slot1_2, slot2_2)
		local slot4, slot5, slot6, slot7, slot8, slot9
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
			SetActive(slot2_2:Find("nameBar"), false)

			slot6 = nil

			if slot3_1 and slot5_1 and slot5_1 < slot1_2 + 1 then
				slot6 = (slot1_2 + 1 - slot5_1) * slot9_1 - slot10_1

				if #slot6_1 > 1 then
					slot6 = slot6 + (#slot6_1 - 1) * slot11_1
				end
			end

			if slot3_2.ship_group ~= 0 then
				slot7 = "unknown"

				if slot1_0[slot3_2.ship_group] then
					slot7 = slot1_0[slot3_2.ship_group].sculpture
				end

				if slot3_2.type ~= 5 then
					setImageSprite(slot2_2:Find("charaMessageCard/charaBg/chara"), LoadSprite("qicon/" .. slot7), false)
				end

				if slot3_2.type == 1 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						3
					})
					setText(slot2_2:Find("charaMessageCard/msgBox/msg"), slot3_2.param)

					if slot3_1 and slot5_1 and slot5_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/msgBox"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/msgBox"), true)
								slot2_2:Find("charaMessageCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_chat_common_in")

								if slot1_2 + 1 == #slot2_1 then
									slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/msgBox"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot10_1)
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

					slot0_1.playbackInfos[slot3_2.id] = nil

					setActive(slot2_2:Find("charaMessageCard/voiceBox/play/pause"), false)
					onButton(slot0_1, slot2_2:Find("charaMessageCard/voiceBox/play"), function ()
						if slot0_1.playbackInfos[slot3_2.id].playback:GetStatus() == CriAtomExPlayback.Status.Removed then
							slot0_1.playbackInfos[slot3_2.id] = nil
						end

						if not slot0_1.playbackInfos[slot3_2.id] then
							pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/cv/" .. slot3_2.ship_group .. "/" .. slot3_2.param[1], function (slot0)
								if slot0 then
									slot0_1.playbackInfos[slot3_2.id] = slot0
								end
							end)
							setActive(slot2_2:Find("charaMessageCard/voiceBox/play/pause"), true)
						elseif slot0_1.playbackInfos[slot3_2.id].playback:IsPaused() then
							slot0_1.playbackInfos[slot3_2.id].playback:Resume(CriWare.CriAtomEx.ResumeMode.PausedPlayback)
							setActive(slot2_2:Find("charaMessageCard/voiceBox/play/pause"), true)
						else
							slot0_1.playbackInfos[slot3_2.id].playback:Pause()
							setActive(slot2_2:Find("charaMessageCard/voiceBox/play/pause"), false)
						end
					end, SFX_PANEL)
					setText(slot2_2:Find("charaMessageCard/voiceMsgBox/voiceMsg/msg"), slot3_2.param[2])

					if slot3_1 and slot5_1 and slot5_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/voiceBox"), false)
							SetActive(slot2_2:Find("charaMessageCard/voiceMsgBox"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/voiceBox"), true)
								SetActive(slot2_2:Find("charaMessageCard/voiceMsgBox"), true)
								slot2_2:Find("charaMessageCard/voiceBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_chat_common_in")
								slot2_2:Find("charaMessageCard/voiceMsgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_voicetip_in")

								if slot1_2 + 1 == #slot2_1 then
									slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/voiceBox"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot10_1)
						end, slot6)
					end
				elseif slot3_2.type == 3 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						5
					})

					slot8 = slot2_0[tonumber(slot3_2.param)]

					setText(slot2_2:Find("charaMessageCard/redPacket/desc"), slot8.desc)

					slot9 = slot1_1:RedPacketGotFlag(slot8.id)

					SetActive(slot2_2:Find("charaMessageCard/redPacket/got"), slot9)
					slot0_1:SetRedPacketPanel(slot2_2:Find("charaMessageCard/redPacket"), slot8, slot9, slot7, slot4_1, slot1_1.topicId, slot3_2.id)

					if slot3_1 and slot5_1 and slot5_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/redPacket"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/redPacket"), true)
								slot2_2:Find("charaMessageCard/redPacket"):GetComponent(typeof(Animation)):Play("anim_newinstagram_redpacket_in")

								if slot1_2 + 1 == #slot2_1 then
									slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/redPacket"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot10_1)
						end, slot6)
					end
				elseif slot3_2.type == 4 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						4
					})
					slot0_1:ClearEmoji(slot2_2:Find("charaMessageCard/emoji/emoticon"))
					slot0_1:SetEmoji(slot2_2:Find("charaMessageCard/emoji/emoticon"), slot3_0[tonumber(slot3_2.param)].pic)

					if slot3_1 and slot5_1 and slot5_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/emoji"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/emoji"), true)
								slot2_2:Find("charaMessageCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")

								if slot1_2 + 1 == #slot2_1 then
									slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/emoji"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot10_1)
						end, slot6)
					end
				elseif slot3_2.type == 5 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						6
					})

					slot8 = slot3_2.param

					for slot12 in string.gmatch(slot3_2.param, "'%d+'") do
						slot8 = string.gsub(slot8, slot12, "<color=#93e9ff>" .. slot1_0[tonumber(string.sub(slot12, 2, #slot12 - 1))].name .. "</color>")
					end

					setText(slot2_2:Find("charaMessageCard/systemTip/panel/Text"), slot8)

					if slot3_1 and slot5_1 and slot5_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/systemTip"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")

							if slot1_2 + 1 == #slot2_1 then
								slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
									slot1_1.topicId
								})
							end

							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/systemTip"), function ()
								if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
									slot0_1:SetOptionPanelActive(true)
								end
							end)
						end, slot6)
					end
				elseif slot3_2.type == 6 then
					slot0_1:SetCharaMessageCardActive(slot4, {
						8
					})
					setImageSprite(slot2_2:Find("charaMessageCard/picture/mask/img"), LoadSprite("dorm3dprivatechat/" .. slot3_2.param), false)
					slot0_1:SetPicturePanel(slot2_2:Find("charaMessageCard/picture/mask/img"), slot3_2.param)

					if slot3_1 and slot5_1 and slot5_1 < slot1_2 + 1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)
							slot2_2:Find("charaMessageCard/charaBg"):GetComponent(typeof(Animation)):Play("anim_newinstagram_charabg")
							SetActive(slot2_2:Find("charaMessageCard/waiting"), true)
							SetActive(slot2_2:Find("charaMessageCard/picture"), false)
							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
							slot0_1:StartTimer(function ()
								SetActive(slot2_2:Find("charaMessageCard/waiting"), false)
								SetActive(slot2_2:Find("charaMessageCard/picture"), true)
								slot2_2:Find("charaMessageCard/picture"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")

								if slot1_2 + 1 == #slot2_1 then
									slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
										slot1_1.topicId
									})
								end

								Canvas.ForceUpdateCanvases()
								LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
								slot0_1:SetEndAniEvent(slot2_2:Find("charaMessageCard/picture"), function ()
									if slot0_1.shouldShowOption and slot1_2 + 1 == #slot2_1 then
										slot0_1:SetOptionPanelActive(true)
									end
								end)
							end, slot10_1)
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

				if slot3_1 and slot5_1 and _.contains(slot6_1, slot1_2 + 1) then
					if table.indexof(slot6_1, slot1_2 + 1) < #slot6_1 then
						SetActive(slot2_2, false)
						slot0_1:StartTimer(function ()
							SetActive(slot2_2, true)

							if slot3_2.type == 1 then
								slot2_2:Find("playerReplyCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_playerchat_common_in")
							elseif slot3_2.type == 4 then
								slot2_2:Find("playerReplyCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")
							elseif slot3_2.type == 5 then
								slot2_2:Find("playerReplyCard/systemTip"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")
							end

							if slot1_2 + 1 == #slot2_1 then
								slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
									slot1_1.topicId
								})
							end

							Canvas.ForceUpdateCanvases()
							LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
						end, (#slot6_1 - table.indexof(slot6_1, slot1_2 + 1)) * slot11_1)
					else
						if slot3_2.type == 1 then
							slot2_2:Find("playerReplyCard/msgBox"):GetComponent(typeof(Animation)):Play("anim_newinstagram_playerchat_common_in")
						elseif slot3_2.type == 4 then
							slot2_2:Find("playerReplyCard/emoji"):GetComponent(typeof(Animation)):Play("anim_newinstagram_emoji_in")
						elseif slot3_2.type == 5 then
							slot2_2:Find("playerReplyCard/systemTip"):GetComponent(typeof(Animation)):Play("anim_newinstagram_tip_in")
						end

						if slot1_2 + 1 == #slot2_1 then
							slot0_1:emit(Dorm3dChatMediator.SET_READED, slot4_1, {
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
						end, slot6 + slot9_1)
					else
						slot0_1:StartTimer(function ()
							setActive(slot2_2:Find("end"), true)
						end, (#slot6_1 - table.indexof(slot6_1, slot1_2 + 1)) * slot11_1 + slot11_1)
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
		LeanTween.value(go(slot0_1.rightPanel:Find("messageScroll")), slot7_1.normalizedPosition.y, 0, 0.5):setOnUpdate(System.Action_float(slot8_1)):setEase(LeanTweenType.easeInOutCubic)
	else
		scrollToBottom(slot0_1.rightPanel:Find("messageScroll"))
	end
end

slot0.SetCharaMessageCardActive = function(slot0, slot1, slot2)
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

slot0.SetPlayerMessageCardActive = function(slot0, slot1, slot2)
	for slot6 = 0, slot1.childCount - 1 do
		if _.contains(slot2, slot6) then
			SetActive(slot1:GetChild(slot6), true)
		else
			SetActive(slot1:GetChild(slot6), false)
		end
	end
end

slot0.SetEmoji = function(slot0, slot1_1, slot2_1)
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

slot0.ClearEmoji = function(slot0, slot1)
	eachChild(slot1, function (slot0)
		slot1 = go(slot0)

		PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot1.name, slot1.name, slot1)
	end)
end

slot0.UpdateOptionPanel = function(slot0_1, slot1_1, slot2_1)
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
					slot0_1:emit(Dorm3dChatMediator.REPLY, slot1_1.characterId, slot1_1.topicId, slot2_1[#slot2_1].id, slot3_2[1])
				end, SFX_PANEL)
			end
		end)
		slot0_1.optionList:align(#slot3_1)
	else
		slot0_1:SetOptionPanelActive(false)

		slot0_1.shouldShowOption = false
	end
end

slot0.SetOptionPanelActive = function(slot0, slot1)
	local slot3, slot4
	SetActive(slot0.optionPanel, slot1)

	slot2 = slot0.rightPanel:Find("messageScroll/Viewport/Content"):GetComponent(typeof(VerticalLayoutGroup))
	slot3 = UnityEngine.RectOffset.New()
	slot3.left = 0
	slot3.right = 0
	slot3.top = 0
	slot4 = slot0.rightPanel:Find("messageScroll/Scrollbar Vertical"):GetComponent(typeof(RectTransform))

	if slot1 then
		slot3.bottom = 42 + 88 * slot0.optionCount
		slot4.sizeDelta = Vector2(slot0.messageScrollWidth, -slot3.bottom)
	else
		slot3.bottom = 50
		slot4.sizeDelta = Vector2(slot0.messageScrollWidth, 0)
	end

	slot2.padding = slot3

	scrollToBottom(slot0.rightPanel:Find("messageScroll"))
end

slot0.SetTopicPanel = function(slot0_1, slot1_1)
	SetActive(slot0_1.topicBtn:Find("tip"), slot1_1:GetCharacterEndFlagExceptCurrent() == 0)
	onButton(slot0_1, slot0_1.topicBtn, function ()
		local slot0
		SetActive(slot0_1.topicUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.topicUI)

		slot0_1.currentTopic = nil
		slot0 = UIItemList.New(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content"), slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content/topic"))

		slot0:make(function (slot0, slot1_3, slot2_3)
			if slot0 == UIItemList.EventUpdate then
				local slot3_3
				slot1_1:SortTopicList()

				slot3_3 = slot1_1.topics[slot1_3 + 1]

				setScrollText(slot2_3:Find("mask/name"), HXSet.hxLan(slot3_3.name))
				SetActive(slot2_3:Find("lock"), not slot3_3.active)
				SetActive(slot2_3:Find("waiting"), slot3_3.active and slot3_3:isWaiting())
				SetActive(slot2_3:Find("complete"), slot3_3.active and slot3_3:IsCompleted())
				SetActive(slot2_3:Find("selectedFrame"), slot1_1.currentTopicId == slot3_3.topicId)
				SetActive(slot2_3:Find("selected"), slot1_1.currentTopicId == slot3_3.topicId)
				SetActive(slot2_3:Find("tip"), slot3_3.active and not slot3_3:IsCompleted())

				if slot1_1.currentTopicId == slot3_3.topicId then
					slot0_1.currentTopic = slot3_3
				end

				if slot3_3.active then
					onButton(slot0_1, slot2_3, function ()
						local slot3
						slot3 = "selectedFrame"

						SetActive(slot2_3:Find(slot3), true)

						for slot3 = 1, #slot1_1.topics do
							if slot3 ~= slot1_3 + 1 then
								SetActive(slot0_1.topicUI:Find("panel/topicScroll/Viewport/Content"):GetChild(slot3 - 1):Find("selectedFrame"), false)
							end
						end

						slot0_1.currentTopic = slot3_3
					end, SFX_PANEL)
				else
					onButton(slot0_1, slot2_3, function ()
						pg.TipsMgr.GetInstance():ShowTips(slot3_3.unlockDesc)
					end, SFX_PANEL)
				end
			end
		end)
		slot0:align(#slot1_1.topics)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topicUI:Find("bg"), function ()
		slot0_1:CloseTopicPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topicUI:Find("panel/bottom/close"), function ()
		slot0_1:CloseTopicPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topicUI:Find("panel/bottom/ok"), function ()
		local slot0
		slot0_1:emit(Dorm3dChatMediator.SET_CURRENT_TOPIC, slot0_1.currentTopic.characterId, slot0_1.currentTopic.topicId)
		slot0_1:CloseTopicPanel()

		slot0 = slot0_1.rightPanel:GetComponent(typeof(Animation))

		slot0:Stop()
		slot0:Play("anim_newinstagram_chat_right_in")
	end, SFX_PANEL)
end

slot0.CloseTopicPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.topicUI, slot0._tf:Find("subPages"))
	SetActive(slot0.topicUI, false)
end

slot0.SetBackgroundPanel = function(slot0_1, slot1_1)
	local slot5, slot2_1
	slot2_1 = slot1_1:GetPaintingId()

	onButton(slot0_1, slot0_1.backgroundBtn, function ()
		local slot1, slot0_2
		SetActive(slot0_1.backgroundUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.backgroundUI)

		slot0_1.currentBgId = nil
		slot0_2 = slot1_1:GetSkins()
		slot1 = UIItemList.New(slot0_1.backgroundUI:Find("panel/backgroundScroll/Viewport/Content"), slot0_1.backgroundUI:Find("panel/backgroundScroll/Viewport/Content/background"))

		slot1:make(function (slot0, slot1_3, slot2_3)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				local slot4_3, slot6_3
				slot3 = slot0_2[slot1_3 + 1]
				slot4_3 = 0

				if slot3.id ~= slot2_1 then
					slot4_3 = slot3.id
				end

				LoadImageSpriteAsync("herohrzicon/" .. slot3.painting, slot2_3:Find("skinMask/skin"), false)
				setScrollText(slot2_3:Find("skinMask/Panel/mask/Text"), slot3.name)

				slot6_3 = getProxy(ShipSkinProxy):hasSkin(slot3.id)
				slot6_3 = slot6_3 or slot3.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or slot3.skin_type == ShipSkin.SKIN_TYPE_PROPOSE or slot3.skin_type == ShipSkin.SKIN_TYPE_REMAKE

				SetActive(slot2_3:Find("lockFrame"), not slot6_3)
				SetActive(slot2_3:Find("selectedFrame"), slot1_1.skinId == slot4_3)
				SetActive(slot2_3:Find("selected"), slot1_1.skinId == slot4_3)

				if slot1_1.skinId == slot4_3 then
					slot0_1.currentBgId = slot4_3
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

	slot5 = slot0_1.backgroundUI

	onButton(slot0_1, slot5:Find("bg"), function ()
		slot0_1:CloseBackgroundPanel()
	end, SFX_PANEL)

	slot5 = slot0_1.backgroundUI

	onButton(slot0_1, slot5:Find("panel/bottom/close"), function ()
		slot0_1:CloseBackgroundPanel()
	end, SFX_PANEL)

	slot5 = slot0_1.backgroundUI

	onButton(slot0_1, slot5:Find("panel/bottom/ok"), function ()
		slot0_1:emit(Dorm3dChatMediator.SET_CURRENT_BACKGROUND, slot1_1.characterId, slot0_1.currentBgId)
		slot0_1:CloseBackgroundPanel()
	end, SFX_PANEL)
end

slot0.CloseBackgroundPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.backgroundUI, slot0._tf:Find("subPages"))
	SetActive(slot0.backgroundUI, false)
end

slot0.SetRedPacketPanel = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1)
	local slot10
	onButton(slot0_1, slot1, function ()
		local slot1, slot2
		SetActive(slot0_1.redPacketUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.redPacketUI)
		setImageSprite(slot0_1.redPacketUI:Find("panel/charaBg/chara"), LoadSprite("qicon/" .. slot4_1), false)

		if not slot3_1 then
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
				slot0_1:emit(Dorm3dChatMediator.GET_REDPACKET, slot5_1, slot6_1, slot7_1, slot2_1.id)
			end, SFX_PANEL)
		else
			slot0_1:UpdateRedPacketUI(slot2_1.id)
		end
	end, SFX_PANEL)

	slot10 = slot0_1.redPacketUI

	onButton(slot0_1, slot10:Find("bg"), function ()
		local slot0
		slot0_1:CloseRedPacketPanel()

		if slot0_1.canFresh then
			slot0_1.canFresh = false
			slot0 = slot0_1.currentChat.currentTopic:GetDisplayWordList()

			if slot0[#slot0].type == 0 then
				slot0_1:UpdateChat(false, false)
			else
				slot0_1:UpdateChat(true, false)
			end
		end
	end, SFX_PANEL)
end

slot0.UpdateRedPacketUI = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot2_0[slot1]

	SetActive(slot0_1.redPacketUI:Find("panel/get"), false)
	SetActive(slot0_1.redPacketUI:Find("panel/got"), true)
	SetActive(slot0_1.redPacketUI:Find("panel/detail"), false)

	slot3_1 = Drop.Create(slot2.content)
	slot3_1.count = 0

	updateDrop(slot0_1.redPacketUI:Find("panel/got/item"), slot3_1)
	onButton(slot0_1, slot0_1.redPacketUI:Find("panel/got/item"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot0_1.redPacketUI:Find("panel/got/item/icon_bg"):GetComponent(typeof(Image)).enabled = false
	slot0_1.redPacketUI:Find("panel/got/item/icon_bg/frame"):GetComponent(typeof(Image)).enabled = false

	setText(slot0_1.redPacketUI:Find("panel/got/awardCount"), slot2.content[3])
end

slot0.CloseRedPacketPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.redPacketUI, slot0._tf:Find("subPages"))
	SetActive(slot0.redPacketUI, false)
end

slot0.SetPicturePanel = function(slot0_1, slot1, slot2_1)
	local slot5
	onButton(slot0_1, slot1, function ()
		setActive(slot0_1.pictureUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.pictureUI)
		setImageSprite(slot0_1.pictureUI:Find("picture"), LoadSprite("dorm3dprivatechat/" .. slot2_1), true)
	end, SFX_PANEL)

	slot5 = slot0_1.pictureUI

	onButton(slot0_1, slot5:Find("bg"), function ()
		slot0_1:ClosePicturePanel()
	end, SFX_PANEL)

	slot5 = slot0_1.pictureUI

	onButton(slot0_1, slot5:Find("closeBtn"), function ()
		slot0_1:ClosePicturePanel()
	end, SFX_PANEL)
end

slot0.ClosePicturePanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.pictureUI, slot0._tf:Find("subPages"))
	SetActive(slot0.pictureUI, false)
end

slot0.SetData = function(slot0)
	slot0.currentChat = getProxy(Dorm3dChatProxy):GetCharacterChatById(slot0.contextData.chatId)

	getProxy(Dorm3dChatProxy):AutoChangeCurrentTopic(slot0.currentChat)
end

slot0.willExit = function(slot0)
	slot1 = slot0.rightPanel:Find("paintingMask/painting")

	if slot0.paintingName then
		retPaintingPrefab(slot1, slot0.paintingName)

		slot0.paintingName = nil
	end

	slot0:RemoveAllTimer()
end

slot0.StartTimer = function(slot0, slot1, slot2)
	slot3 = Timer.New(slot1, slot2, 1)

	slot3:Start()
	table.insert(slot0.timerList, slot3)
end

slot0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in ipairs(slot0.timerList) do
		slot5:Stop()
	end

	slot0.timerList = {}
end

slot0.StartTimer2 = function(slot0, slot1, slot2)
	slot0.timer = Timer.New(slot1, slot2, 1)

	slot0.timer:Start()
end

slot0.SpeedUpMessage = function(slot0_1)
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

slot0.SpeedUpWaiting = function(slot0)
	slot1 = pg.gameset.juuschat_entering_time.key_value / 1000

	for slot5, slot6 in ipairs(slot0.timerList) do
		if slot6.running and slot6.duration == slot1 then
			slot6.time = 0.05

			break
		end
	end
end

slot0.ChangeFresh = function(slot0)
	slot0.canFresh = true
end

slot0.SetEndAniEvent = function(slot0, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetComponent(typeof(DftAniEvent))

	if slot3_1 then
		slot3_1:SetEndEvent(function ()
			slot2_1()
			slot3_1:SetEndEvent(nil)
		end)
	end
end

slot0.onBackPressed = function(slot0)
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

	if isActive(slot0.pictureUI) then
		slot0:ClosePicturePanel()

		return
	end

	slot0:closeView()
end

return slot0
