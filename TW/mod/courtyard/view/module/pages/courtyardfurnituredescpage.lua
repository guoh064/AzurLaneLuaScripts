slot0 = class("CourtYardFurnitureDescPage", import(".CourtYardBaseSubPage"))

slot0.getUIName = function(slot0)
	return "CourtYardFurnitureDescUI"
end

slot0.OnLoaded = function(slot0)
	slot0.descPanel = slot0._tf:Find("desc")
	slot0.okBtn = slot0.descPanel:Find("ok_btn")
	slot0.iconImg = findTF(slot0._tf, "desc/iconframe/icon"):GetComponent(typeof(Image))
	slot0.nameTxt = findTF(slot0._tf, "desc/Text"):GetComponent(typeof(Text))
	slot0.typeTxt = findTF(slot0._tf, "desc/container/frame/type"):GetComponent(typeof(Text))
	slot0.contentTxt = findTF(slot0._tf, "desc/container/frame/content"):GetComponent(typeof(Text))
	slot0.comtableTxt = findTF(slot0._tf, "desc/container/frame/comfortable_container/Text"):GetComponent(typeof(Text))
	slot0.approachTxt = findTF(slot0._tf, "desc/container/frame/approach_container/Text"):GetComponent(typeof(Text))
	slot0.approachLongTxt = findTF(slot0._tf, "desc/container/frame/approach_container/TextLong"):GetComponent(typeof(Text))
	slot0.approachLabel = findTF(slot0._tf, "desc/container/frame/approach_container/label")
	slot0.dateTxt = findTF(slot0._tf, "desc/container/frame/date_container/Text"):GetComponent(typeof(Text))
	slot0.voiceBtn = findTF(slot0._tf, "desc/container/frame/music_btn/voice")
	slot0.bgVoiceBtn = findTF(slot0._tf, "desc/container/frame/music_btn/bg_voice")
	slot0.bgVoiceMark = findTF(slot0._tf, "desc/container/frame/music_btn/bg_voice/mark")
	slot0.musicalInstrumentsBtn = findTF(slot0._tf, "desc/container/frame/music_btn/play")

	setText(findTF(slot0._tf, "desc/container/frame/comfortable_container/label"), i18n("word_comfort_level"))
	setText(slot0.approachLabel, i18n("word_get_way"))
	setText(findTF(slot0._tf, "desc/container/frame/date_container/label"), i18n("word_get_date"))
	setText(findTF(slot0._tf, "desc/ok_btn/text"), i18n("word_ok"))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.okBtn, function ()
		slot0_1:Close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.voiceBtn, function ()
		slot0_1:Emit("PlayFurnitureVoice", slot0_1.furniture.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bgVoiceBtn, function ()
		slot0_1:Emit("PlayFurnitureBg", slot0_1.furniture.id)
		setActive(slot0_1.bgVoiceMark, slot0_1.furniture:GetMusicData())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.musicalInstrumentsBtn, function ()
		if slot0_1.furniture:IsMusicalInstruments() then
			slot0_1:Emit("PlayMusicalInstruments", slot0_1.furniture.id)
		end
	end, SFX_PANEL)
end

slot0.Show = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6
	setActive(slot0_1._tf, true)

	slot0_1.furniture = slot1
	slot2, slot3 = slot1:ExistVoice()
	slot6 = slot2 and (slot3 == 1 or slot3 == 3)

	setActive(slot0_1.voiceBtn, slot6)
	setActive(slot0_1.bgVoiceBtn, slot2 and (slot3 == 2 or slot3 == 3))
	setAnchoredPosition(slot0_1.voiceBtn, {
		y = slot3 == 3 and -72 or -22
	})
	setActive(slot0_1.musicalInstrumentsBtn, slot1:IsMusicalInstruments())
	setActive(slot0_1.bgVoiceMark, slot0_1.furniture:GetMusicData())
	LoadSpriteAsync("FurnitureIcon/" .. slot1:GetIcon(), "", function (slot0)
		if not slot0_1.exited then
			slot0_1.iconImg.sprite = slot0
		end
	end)

	slot0_1.nameTxt.text = shortenString(slot1:GetName(), 6)
	slot4 = getProxy(DormProxy):getRawData():GetFurniture(slot1.configId)
	slot0_1.dateTxt.text = slot4 and slot4:getDate() or slot1:GetAddDate()
	slot0_1.comtableTxt.text = "+" .. slot1:GetComfortable()
	slot0_1.contentTxt.text = slot1:GetDescription()

	slot0_1:ShowTxt()

	slot0_1.typeTxt.text = slot1:GetGametipType()

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot5 = slot1:IsType(Furniture.TYPE_LUTE)

	setActive(slot0_1.approachTxt.gameObject.transform.parent, not slot5)
	setActive(slot0_1.dateTxt.gameObject.transform.parent, not slot5)
end

slot0.ShowTxt = function(slot0)
	local slot4
	slot1 = slot0.furniture:GetAddMode()
	slot0.approachTxt.text = slot1
	slot0.approachLongTxt.text = i18n("word_get_way") .. slot1

	Canvas.ForceUpdateCanvases()

	slot4 = slot0.approachTxt:GetComponent(typeof(RectTransform)).rect.width < slot0.approachTxt.preferredWidth

	setActive(slot0.approachTxt.gameObject, not slot4)
	setActive(slot0.approachLongTxt.gameObject, slot4)
	setActive(slot0.approachLabel, not slot4)
end

slot0.Close = function(slot0)
	setActive(slot0._tf, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.OnDestroy = function(slot0)
	slot0.exited = true

	slot0:Close()
end

return slot0
