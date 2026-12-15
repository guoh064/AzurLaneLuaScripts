slot0 = class("ChatBubbleWorldBoss")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.tf = tf(slot1)
	slot0.interactable = defaultValue(slot2, true)
	slot0.nameTF = findTF(slot0.tf, "desc/name"):GetComponent("Text")
	slot0.face = findTF(slot0.tf, "face/content")
	slot0.circle = findTF(slot0.tf, "shipicon/frame")
	slot0.timeTF = findTF(slot0.tf, "time"):GetComponent("Text")
	slot0.headTF = findTF(slot0.tf, "shipicon/icon"):GetComponent("Image")
	slot0.stars = findTF(slot0.tf, "shipicon/stars")
	slot0.star = findTF(slot0.stars, "star")
	slot0.dutyTF = findTF(slot0.tf, "desc/duty")
	slot0.channel = findTF(slot0.tf, "desc/channel")
	slot0.chatframe = findTF(slot0.tf, "chat_fram")
	slot0.chatContent = findTF(slot0.tf, "chat_fram/Text"):GetComponent("Text")
	slot0.chatframeSel = findTF(slot0.tf, "chat_fram/sel")
	slot0.chatframeUnsel = findTF(slot0.tf, "chat_fram/unsel")

	setActive(slot0.chatframeSel, true)
	setActive(slot0.chatframeUnsel, false)
end

slot0.update = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot7, slot9, slot11_1, slot12_1
	if slot0_1.data == slot1_1 then
		return
	end

	slot0_1.data = slot1_1
	slot2 = false
	slot3 = slot1_1.player

	if slot3.icon == 0 then
		slot3.icon = 101171
	end

	slot4 = slot3.propose
	slot0_1.nameTF.text = slot3.name
	slot0_1.timeTF.text = getOfflineTimeStamp(slot1_1.timestamp)
	slot7 = pg.ship_data_statistics[slot3.icon]
	slot9 = slot0_1.stars.childCount

	for slot14 = slot9, Ship.New({
		configId = slot7.id
	}):getStar() - 1 do
		cloneTplTo(slot0_1.star, slot0_1.stars)
	end

	for slot14 = 0, slot0_1.stars.childCount - 1 do
		slot0_1.stars:GetChild(slot14).gameObject:SetActive(slot14 < slot7.star)
	end

	if slot0_1.channel then
		setImageSprite(slot0_1.channel, GetSpriteFromAtlas("channel", ChatConst.GetChannelSprite(slot1_1.type) .. "_1920"), true)
	end

	slot0_1.headTF.color = Color.New(1, 1, 1, 0)

	LoadSpriteAsync("qicon/" .. slot3:getPainting(), function (slot0)
		if not IsNil(slot0_1.headTF) then
			slot0_1.headTF.color = Color.white
			slot0_1.headTF.sprite = slot0 or LoadSprite("heroicon/unknown")
		end
	end)

	if slot0_1.dutyTF then
		setActive(slot0_1.dutyTF, slot3.duty)

		if slot3.duty then
			setImageSprite(slot0_1.dutyTF, GetSpriteFromAtlas("dutyicon", slot3.duty), true)
		end
	end

	slot11_1 = AttireFrame.attireFrameRes(slot3, slot2, AttireConst.TYPE_ICON_FRAME, slot4)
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

	slot12_1 = slot1_1.args.wordBossId

	onButton(nil, slot0_1.chatframe, function ()
		local slot0
		if not slot0_1.interactable then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_inbattle"))

			return
		end

		if slot1_1.args.isDeath then
			slot0_1:SetGray()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))

			return
		end

		slot0 = pg.WorldBossTipMgr.GetInstance()

		slot0:OnClick("", slot12_1, slot1_1.args.lastTime, function ()
			slot0_1:SetGray()
		end)
	end, SFX_PANEL)

	if slot1_1.args.isDeath then
		slot0_1:SetGray()
	end

	slot0_1.chatContent.text = i18n("world_boss_ad", slot1_1.args.bossName, slot1_1.args.level)
end

slot0.SetGray = function(slot0)
	setActive(slot0.chatframeSel, false)
	setActive(slot0.chatframeUnsel, true)
end

slot0.dispose = function(slot0)
	removeOnButton(slot0.chatframe)

	if slot0.circle.childCount > 0 then
		slot1 = slot0.circle:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1.name, slot1.name, slot1)
	end
end

return slot0
