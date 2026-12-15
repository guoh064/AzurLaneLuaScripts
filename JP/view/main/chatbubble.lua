slot0 = class("ChatBubble")

slot0.Ctor = function(slot0, slot1)
	slot0.tf = tf(slot1)
	slot0.isLoadChatBg = false

	slot0:init()

	slot0.chatFrameTr = findTF(slot0.tf, "chat_fram")

	if IsNil(slot0.chatFrameTr) then
		slot0.chatFrameTr = slot0.tf
	end
end

slot0.init = function(slot0)
	slot0.nameTF = findTF(slot0.tf, "desc/name"):GetComponent("Text")
	slot0.face = findTF(slot0.tf, "face/content")
	slot0.circle = findTF(slot0.tf, "shipicon/frame")
	slot0.timeTF = findTF(slot0.tf, "time"):GetComponent("Text")
	slot0.headTF = findTF(slot0.tf, "shipicon/icon"):GetComponent("Image")
	slot0.stars = findTF(slot0.tf, "shipicon/stars")
	slot0.star = findTF(slot0.stars, "star")
	slot0.dutyTF = findTF(slot0.tf, "desc/duty")
	slot0.channel = findTF(slot0.tf, "desc/channel")
	slot0.chatBgWidth = 665
end

slot0.update = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot6, slot7, slot9, slot13, slot2_1, slot11_1, slot12_1
	if slot0_1.data == slot1_1 then
		return
	end

	slot0_1.data = slot1_1
	slot2_1 = slot1_1.isSelf
	slot3 = slot1_1.player

	if slot3.icon == 0 then
		slot3.icon = 101171
	end

	slot4 = pg.ship_data_statistics[slot3.icon]
	slot5 = false

	if not slot2_1 then
		slot5 = slot3.propose
	else
		slot6 = slot3.character

		if slot6 then
			slot7 = getProxy(BayProxy):getShipById(slot6)

			if slot7 then
				slot5 = slot7:ShowPropose()
			end
		end
	end

	slot0_1.nameTF.text = slot3.name
	slot0_1.timeTF.text = getOfflineTimeStamp(slot1_1.timestamp)

	if slot0_1.dutyTF then
		slot0_1:UpdateDuty(slot3)
	end

	slot9 = slot0_1.stars.childCount

	for slot14 = slot9, Ship.New({
		configId = slot4.id
	}):getStar() - 1 do
		cloneTplTo(slot0_1.star, slot0_1.stars)
	end

	for slot14 = 0, slot0_1.stars.childCount - 1 do
		slot0_1.stars:GetChild(slot14).gameObject:SetActive(slot14 < slot4.star)
	end

	if slot0_1.channel then
		slot0_1:UpdateChannel(slot1_1)
	end

	slot0_1.headTF.color = Color.New(1, 1, 1, 0)

	LoadSpriteAsync("qicon/" .. slot3:getPainting(), function (slot0)
		if not IsNil(slot0_1.headTF) then
			slot0_1.headTF.color = Color.white
			slot0_1.headTF.sprite = slot0 or LoadSprite("heroicon/unknown")
		end
	end)

	slot11_1 = AttireFrame.attireFrameRes(slot3, slot2_1, AttireConst.TYPE_ICON_FRAME, slot5)
	slot12_1 = PoolMgr.GetInstance()

	slot12_1:GetPrefab("IconFrame/" .. slot11_1, slot11_1, true, function (slot0)
		if IsNil(slot0_1.tf) then
			return
		end

		if slot0_1.circle and slot0_1.data then
			slot0.name = slot11_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, slot0_1.circle, false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot11_1, slot11_1, slot0)
		end
	end)

	if slot1_1.emojiId then
		slot12_1 = pg.emoji_template[slot1_1.emojiId]
		slot13 = PoolMgr.GetInstance()

		slot13:GetPrefab("emoji/" .. slot12_1.pic, slot12_1.pic, true, function (slot0)
			local slot1
			if IsNil(slot0_1.tf) then
				return
			end

			if slot0_1.face and slot0_1.data then
				slot0.name = slot12_1.pic
				slot1 = slot0:GetComponent("Animator")

				if slot1 then
					slot1.enabled = true
				end

				setParent(slot0, slot0_1.face, false)

				rtf(slot0).sizeDelta = Vector2.New(180, 180)
				rtf(slot0).localPosition = slot2_1 and Vector3(-50, 0, 0) or Vector3(50, 0, 0)
			else
				PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot12_1.pic, slot12_1.pic, slot0)
			end
		end)
	else
		local slot12_1_1
		slot12_1_1 = slot0_1:GetAttireFrameRes(slot3, slot2_1, slot5)
		slot13 = PoolMgr.GetInstance()

		slot13:GetPrefab("ChatFrame/" .. slot12_1_1, slot12_1_1, true, function (slot0)
			local slot1, slot2, slot3, slot5, slot6
			if IsNil(slot0_1.tf) then
				return
			end

			if slot0_1.tf and slot0_1.data then
				local slot4_2
				slot1 = tf(slot0):Find("Text"):GetComponent("RichText")
				slot1.supportRichText = false

				eachChild(tf(slot0):Find("Text"), function (slot0)
					Destroy(slot0)
				end)

				slot2 = string.gmatch(slot1_1.content or "", ChatConst.EmojiIconCodeMatch)
				slot3 = false

				for slot7 in slot2, nil, nil do
					if table.contains(pg.emoji_small_template.all, tonumber(slot7)) then
						slot3 = true

						slot1:AddSprite(slot7, LoadSprite("emoji/" .. pg.emoji_small_template[tonumber(slot7)].pic .. "_small", nil))
					end
				end

				slot4_2 = GetComponent(slot0, "VerticalLayoutGroup")

				if slot3 then
					onNextTick(function ()
						slot4_2.padding.bottom = 30

						Canvas.ForceUpdateCanvases()
					end)
				else
					slot4_2.padding.bottom = slot4_2.padding.top
				end

				slot5 = slot1_1.content

				if slot1_1.needBanRichText then
					slot5 = SwitchSpecialChar(slot1_1.content)
				end

				slot6 = string.gsub(slot5, ChatConst.EmojiIconCodeMatch, function (slot0)
					if table.contains(pg.emoji_small_template.all, tonumber(slot0)) then
						return string.format("<icon name=%s w=1 h=1/>", slot0)
					end
				end)
				slot1.text = slot6

				slot0_1:UpdateContent(slot1, slot6)

				slot0_1.isLoadChatBg = true
				slot0:GetComponent(typeof(LayoutElement)).preferredWidth = slot0_1.chatBgWidth
				slot0.name = slot12_1_1

				setParent(slot0, slot0_1.chatFrameTr, false)
				tf(slot0):SetAsFirstSibling()
				Canvas.ForceUpdateCanvases()
				slot0_1:OnChatFrameLoaded(slot0)

				return
			end

			PoolMgr.GetInstance():ReturnPrefab("ChatFrame/" .. slot12_1_1, slot12_1_1, slot0)
		end)
	end

	setActive(slot0_1.face.parent, slot1_1.emojiId)
end

slot0.UpdateContent = function(slot0, slot1, slot2)
	slot1.text = slot2
end

slot0.GetAttireFrameRes = function(slot0, slot1, slot2, slot3)
	return AttireFrame.attireFrameRes(slot1, slot2, AttireConst.TYPE_CHAT_FRAME, slot3)
end

slot0.UpdateDuty = function(slot0, slot1)
	setActive(slot0.dutyTF, slot1.duty)

	if slot1.duty then
		setImageSprite(slot0.dutyTF, GetSpriteFromAtlas("dutyicon", slot1.duty), true)
	end
end

slot0.UpdateChannel = function(slot0, slot1)
	setImageSprite(slot0.channel, GetSpriteFromAtlas("channel", ChatConst.GetChannelSprite(slot1.type) .. "_1920"), true)
end

slot0.dispose = function(slot0)
	if slot0.face.childCount > 0 then
		slot1 = slot0.face:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot1.name, slot1.name, slot1)
	end

	if slot0.circle.childCount > 0 then
		slot1 = slot0.circle:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1.name, slot1.name, slot1)
	end

	if slot0.isLoadChatBg then
		slot1 = slot0.chatFrameTr:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("ChatFrame/" .. slot1.name, slot1.name, slot1)

		slot0.isLoadChatBg = false
	end

	slot0.data = nil
end

slot0.OnChatFrameLoaded = function(slot0, slot1)
end

return slot0
