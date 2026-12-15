slot0 = class("ShipProfileInformationPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "ShipProfileInformationPage"
end

slot0.OnLoaded = function(slot0)
	slot0.voiceActor = slot0._tf:Find("bg/author_panel/cvPanel/label/mask/Text"):GetComponent("ScrollText")
	slot0.illustrator = slot0._tf:Find("bg/author_panel/illustPanel/illustrator/label/mask/Text"):GetComponent("ScrollText")
	slot0.cvContainer = slot0._tf:Find("bg/lines_panel/lines_list/Grid")
	slot0.cvTpl = slot0:getTpl("bg/lines_panel/lines_list/Grid/lines_tpl")
	slot0.weddingReview = slot0._tf:Find("bg/wedding")
	slot0.voiceBtn = slot0._tf:Find("bg/language_change")
	slot0.voiceBtnSel = slot0.voiceBtn:Find("sel")
	slot1 = slot0.voiceBtn
	slot0.voiceBtnUnsel = slot1:Find("unsel")
	slot0.voiceBtnPositions = {
		slot0.voiceBtnSel.localPosition,
		slot0.voiceBtnUnsel.localPosition
	}
	slot0.voiceBtnTxt = slot0.voiceBtn:Find("Text"):GetComponent(typeof(Text))
	slot0.voiceBtnTxt1 = slot0.voiceBtn:Find("Text1"):GetComponent(typeof(Text))
	slot0.profilePlayBtn = slot0._tf:Find("bg/prototype_panel/title/playButton")
	slot0.profileTxt = slot0._tf:Find("bg/prototype_panel/desc/scroll/Text"):GetComponent(typeof(Text))
end

slot0.UpdateCvBtn = function(slot0, slot1)
	local slot4, slot5, slot7
	slot0.voiceBtnSel.localPosition = slot0.voiceBtnPositions[slot1 and 2 or 1]
	slot0.voiceBtnUnsel.localPosition = slot0.voiceBtnPositions[slot1 and 1 or 2]
	slot4 = Color.New(1, 1, 1, 1)
	slot5 = Color.New(0.5, 0.5, 0.5, 1)
	slot7 = slot1 and slot4 or slot5
	slot0.voiceBtnTxt.color = slot7
	slot0.voiceBtnTxt1.color = slot1 and slot5 or slot4
end

slot0.UpdateLang2 = function(slot0)
	slot1 = slot0.skin.ship_group
	slot3 = pg.ship_skin_words[ShipGroup.getDefaultSkin(slot1).id]

	PlayerPrefs.SetInt(CV_LANGUAGE_KEY .. slot1, 2)
	slot0.cvLoader:Load(slot0.skin.id)
	slot0:SetAuthorInfo()
	slot0:UpdateCvList(slot0.isLive2d)
	slot0:UpdateProfileInfo()
end

slot0.UpdateLang1 = function(slot0)
	slot1 = slot0.skin.ship_group
	slot3 = pg.ship_skin_words[ShipGroup.getDefaultSkin(slot1).id]

	PlayerPrefs.SetInt(CV_LANGUAGE_KEY .. slot1, 1)
	slot0.cvLoader:Load(slot0.skin.id)
	slot0:SetAuthorInfo()
	slot0:UpdateCvList(slot0.isLive2d)
	slot0:UpdateProfileInfo()
end

slot0.OnCvBtn = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1

	onButton(slot0_1, slot0_1.voiceBtn, function ()
		slot2_1 = not slot2_1

		slot0_1:UpdateCvBtn(slot2_1)

		if slot2_1 then
			slot0_1:UpdateLang2()
		else
			slot0_1:UpdateLang1()
		end
	end, SFX_PANEL)
	slot0_1:UpdateCvBtn(slot2_1)
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.weddingReview, function ()
		slot0_1:emit(ShipProfileScene.WEDDING_REVIEW, {
			group = slot0_1.shipGroup,
			skinID = slot0_1.skin.id
		})
	end, SFX_PANEL)
end

slot0.EnterAnim = function(slot0, slot1, slot2)
	LeanTween.moveX(rtf(slot0._tf), 0, slot1):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(slot2))
end

slot0.ExistAnim = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = LeanTween.moveX(rtf(slot0_1._tf), 1000, slot1)
	slot3 = slot3:setEase(LeanTweenType.easeInOutSine)

	slot3:setOnComplete(System.Action(function ()
		if slot2_1 then
			slot2_1()
		end

		slot0_1:Hide()
	end))
end

slot0.Update = function(slot0, slot1, slot2, slot3)
	slot0:Show()

	slot0.shipGroup = slot1
	slot0.showTrans = slot2

	setActive(slot0.weddingReview, slot1.married == 1)

	if isActive(slot0.weddingReview) then
		local slot4_1
		slot4_1 = slot1:getProposeType()

		eachChild(slot0.weddingReview, function (slot0)
			setActive(slot0, slot0.name == slot4_1)
		end)
	end

	if slot3 then
		slot3()
	end
end

slot0.Flush = function(slot0, slot1, slot2)
	if slot0.skin and slot0.skin.id == slot1.id and slot0.isLive2d == slot2 then
		return
	end

	slot0.skin = slot1
	slot0.isLive2d = slot2

	slot0:SetAuthorInfo()
	slot0:SetIllustrator()
	slot0:UpdateLanguage()
	slot0:UpdateProfileInfo()
	slot0:UpdateCvList(slot2)
	slot0.cvLoader:Load(slot0.skin.id)
end

slot0.UpdateProfileInfo = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot2_1
	slot1, slot2_1, slot3 = ShipWordHelper.GetWordAndCV(slot0_1.skin.id, ShipWordHelper.WORD_TYPE_PROFILE)
	slot0_1.profileTxt.text = SwitchSpecialChar(slot3, true)
	slot4 = pg.ship_skin_words[slot0_1.skin.id]
	slot5 = slot4 and (slot4.voice_key >= 0 or slot4.voice_key == -2) or slot4.voice_key_2 > 0 and slot4.voice_key < 0

	if slot5 then
		onButton(slot0_1, slot0_1.profilePlayBtn, function ()
			slot0_1.cvLoader:PlaySound(slot2_1)
		end, SFX_PANEL)
	end

	setActive(slot0_1.profilePlayBtn, slot5)
end

slot0.SetCvLoader = function(slot0, slot1)
	slot0.cvLoader = slot1
end

slot0.SetCallback = function(slot0, slot1)
	slot0.callback = slot1
end

slot0.UpdateLanguage = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6, slot2_1
	slot1 = slot0_1.skin.ship_group
	slot2_1 = ShipGroup.getDefaultSkin(slot1)
	slot3 = pg.ship_skin_words[slot0_1.skin.id]
	slot3 = setmetatable({}, {
		__index = function (slot0, slot1)
			if slot1 == "voice_key_2" and pg.ship_skin_words[slot0_1.skin.id][slot1] == 0 then
				rawset(slot0, slot1, pg.ship_skin_words[slot2_1.id][slot1])
			else
				rawset(slot0, slot1, pg.ship_skin_words[slot0_1.skin.id][slot1])
			end

			return slot0[slot1]
		end
	})
	slot4 = ShipWordHelper.GetLanguageSetting(slot0_1.skin.id)
	slot5 = slot3.voice_key_2 >= 0 or slot3.voice_key_2 == -2

	if slot3.voice_key_2 >= 0 and slot4 == 0 then
		PlayerPrefs.SetInt(CV_LANGUAGE_KEY .. slot1, pg.gameset.language_default.key_value)
	end

	slot0_1:OnCvBtn(slot4 == 2)

	if slot3.voice_key_2 >= 0 or slot3.voice_key_2 == -2 then
		slot6 = slot3.voice_key_2 % 10

		if slot6 == 2 then
			slot0_1.voiceBtnTxt.text = i18n("word_chinese")
			slot0_1.voiceBtnTxt1.text = i18n("word_japanese")
		elseif slot6 == 3 then
			slot0_1.voiceBtnTxt.text = i18n("word_japanese_2")
			slot0_1.voiceBtnTxt1.text = i18n("word_japanese_3")
		end
	end

	setActive(slot0_1.voiceBtn, slot5)

	if slot5 and ShipSkin.LockCv1(slot0_1.skin.id) then
		slot0_1:UpdateLang2()
		setActive(slot0_1.voiceBtn, false)
	end
end

slot0.SetAuthorInfo = function(slot0)
	slot2 = ShipWordHelper.GetCVAuthor(slot0.skin.id)

	print(slot2 .. "  ----")
	slot0.voiceActor:SetText(slot2)
end

slot0.SetIllustrator = function(slot0)
	slot2 = slot0.shipGroup:GetNationTxt()

	print(slot2)
	slot0.illustrator:SetText(slot2)
end

slot0.GetCvList = function(slot0, slot1)
	slot2 = {}

	return (not slot1 or (pg.ship_skin_template[slot0.skin.id].spine_use_live2d ~= 1 or pg.AssistantInfo.GetCVListForProfile(true, slot0.skin.id)) and pg.AssistantInfo.GetCVListForProfile(false, slot0.skin.id)) and ShipWordHelper.GetCVList()
end

slot0.UpdateCvList = function(slot0, slot1)
	local slot2, slot3, slot4, slot6
	slot0:DestroyCvBtns()

	slot0.cvBtns = {}
	slot0.dispalys = slot0:GetCvList(slot1)

	table.sort(slot0.dispalys, function (slot0, slot1)
		return slot0.profile_index < slot1.profile_index
	end)

	for slot5, slot6 in ipairs(slot0.dispalys) do
		slot0:AddCvBtn(slot6)
		slot0:AddExCvBtn(slot6)
	end

	slot2 = (pg.character_voice.touch.profile_index - 1) * 2
	slot3 = slot0.cvBtns[slot2]

	if slot3 then
		slot2 = slot3._tf:GetSiblingIndex() or slot2
	end

	slot4 = ShipWordHelper.GetMainSceneWordCnt(slot0.skin.id, -1)
	slot6 = ShipWordHelper.GetMainSceneWordCnt(slot0.skin.id, slot0.shipGroup:GetMaxIntimacy())

	if slot4 < slot6 then
		for slot10 = slot4 + 1, slot6 do
			slot0:AddMainExBtn(slot10, slot2)

			slot2 = slot2 + 1
		end
	end
end

slot0.AddMainExBtn = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = ShipProfileMainExCvBtn.New(cloneTplTo(slot0_1.cvTpl, slot0_1.cvContainer))

	onButton(slot0_1, slot3_1._tf, function ()
		if slot0_1.callback then
			slot0_1.callback(slot3_1)
		end
	end, SFX_PANEL)
	slot3_1:Init(slot0_1.shipGroup, slot0_1.skin, slot0_1.isLive2d, slot1)
	slot3_1:Update()
	slot3_1._tf:SetSiblingIndex(slot2)
	table.insert(slot0_1.cvBtns, slot3_1)
end

slot0.AddCvBtn = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ShipProfileCvBtn.New(cloneTplTo(slot0_1.cvTpl, slot0_1.cvContainer))

	onButton(slot0_1, slot2_1._tf, function ()
		if slot0_1.callback then
			slot0_1.callback(slot2_1)
		end
	end, SFX_PANEL)
	slot2_1:Init(slot0_1.shipGroup, slot0_1.skin, slot0_1.isLive2d, slot1)
	slot2_1:Update()
	table.insert(slot0_1.cvBtns, slot2_1)
end

slot0.AddExCvBtn = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ShipProfileExCvBtn.New(cloneTplTo(slot0_1.cvTpl, slot0_1.cvContainer))

	onButton(slot0_1, slot2_1._tf, function ()
		if slot0_1.callback then
			slot0_1.callback(slot2_1)
		end
	end, SFX_PANEL)
	slot2_1:Init(slot0_1.shipGroup, slot0_1.skin, slot0_1.isLive2d, slot1, slot0_1.shipGroup:GetMaxIntimacy())
	slot2_1:Update()
	table.insert(slot0_1.cvBtns, slot2_1)
end

slot0.DestroyCvBtns = function(slot0)
	if not slot0.cvBtns then
		return
	end

	for slot4, slot5 in ipairs(slot0.cvBtns) do
		slot5:Destroy()
	end
end

slot0.OnDestroy = function(slot0)
	slot0:DestroyCvBtns()

	slot0.cvLoader = nil
	slot0.callback = nil
end

return slot0
