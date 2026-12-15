local slot0_0
slot0_0 = class("EducateCharProfileScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateCharProfileUI"
end

slot0_0.getResource = function(slot0, slot1)
	return ResPathSupport.MergeLuaArr({
		"ui/educatecharprofileui",
		"cue/story-richang-8.b"
	}, (function ()
		local slot0, slot6
		slot0 = {}

		for slot4, slot5 in ipairs(pg.secretary_special_ship.all) do
			slot6 = pg.secretary_special_ship[slot5].painting

			if slot6 then
				table.insert(slot0, "painting/" .. slot6)
				table.insert(slot0, "paintingface/" .. slot6)
			end
		end

		return slot0
	end)())
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/top/back")
	slot0.homeBtn = slot0._tf:Find("adapt/top/home")
	slot0.paintingTr = slot0._tf:Find("main/mask/painting")
	slot0.chatTf = slot0._tf:Find("main/chat")
	slot0.chatTxt = slot0.chatTf:Find("Text"):GetComponent(typeof(Text))
	slot0.toggleUIItemList = UIItemList.New(slot0._tf:Find("main/tag"), slot0._tf:Find("main/tag/tpl"))
	slot0.wordUIItemList = UIItemList.New(slot0._tf:Find("main/list/content"), slot0._tf:Find("main/list/content/tpl"))
	slot0.tabItemList = UIItemList.New(slot0._tf:Find("tab/list"), slot0._tf:Find("tab/list/tpl"))
	slot0.cvLoader = EducateCharCvLoader.New()
	slot0.animation = slot0._tf:GetComponent(typeof(Animation))
	slot0.timers = {}
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	slot0_1:InitTabs()
	slot0_1:InitToggles()
end

slot0_0.InitTabs = function(slot0_1)
	slot0_1.characterList = NewEducateHelper.GetEducateCharacterList()
	slot0_1.selectedCharacterId = slot0_1.contextData.selectedCharacterId

	slot0_1.tabItemList:make(function (slot0, slot1, slot2)
		local slot3_2, slot4_2
		slot3_2 = slot1 + 1
		slot4_2 = slot0_1.characterList[slot3_2]

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("lock"), slot4_2:IsLock())
			setActive(slot2:Find("border/selected"), slot3_2 == slot0_1.selectedCharacterId)
			setActive(slot2:Find("border/normal"), slot3_2 ~= slot0_1.selectedCharacterId)
		elseif slot0 == UIItemList.EventInit then
			GetImageSpriteFromAtlasAsync("qicon/" .. slot4_2:GetDefaultFrame(), "", slot2:Find("frame"))
			onButton(slot0_1, slot2, function ()
				if slot4_2:IsLock() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_special_character_unlock"))

					return
				end

				if slot3_2 ~= slot0_1.selectedCharacterId then
					slot0_1.selectedCharacterId = slot3_2

					slot0_1.tabItemList:align(#slot0_1.characterList)
					slot0_1:InitToggles()
				end
			end)
		end
	end)
	slot0_1.tabItemList:align(#slot0_1.characterList)
end

slot0_0.InitToggles = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.characterList[slot0_1.selectedCharacterId]:GetGroupList()

	table.sort(slot1_1, function (slot0, slot1)
		return slot0:GetSortWeight() < slot1:GetSortWeight()
	end)
	slot0_1.toggleUIItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateToggle(slot2, slot1_1[slot1 + 1])

			if slot1 == 0 then
				slot0_1.isInit = true

				triggerToggle(slot2, true)
			end
		end
	end)
	slot0_1.toggleUIItemList:align(#slot1_1)

	slot0_1.isInit = false
end

slot0_0.UpdateToggle = function(slot0_1, slot1, slot2_1)
	setImageSprite(slot1:Find("sel/Text"), GetSpriteFromAtlas("ui/EducateCharProfileUI_atlas", slot2_1:GetSpriteName()), true)
	setImageSprite(slot1:Find("Text"), GetSpriteFromAtlas("ui/EducateCharProfileUI_atlas", slot2_1:GetSpriteName()), true)
	setActive(slot1:Find("lock"), slot2_1:IsLock())
	onToggle(slot0_1, slot1, function (slot0)
		local slot1
		if slot0 then
			if not slot0_1.isInit then
				slot0_1.animation:Play("anim_educate_profile_change")

				slot0_1.isInit = nil
			end

			slot1 = slot2_1:GetShowId()

			slot0_1:ClearCurrentWord()
			slot0_1:InitPainting(slot1)
			slot0_1:InitWordList(slot1)
		end
	end, SFX_PANEL)
end

slot0_0.GetWordList = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(pg.character_voice_special.all) do
		slot8 = slot7

		if string.find(slot7, ShipWordHelper.WORD_TYPE_MAIN) then
			slot8 = ShipWordHelper.WORD_TYPE_MAIN .. "_" .. string.gsub(slot7, ShipWordHelper.WORD_TYPE_MAIN, "")
		end

		if EducateCharWordHelper.ExistWord(slot1, slot8) then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.InitWordList = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = slot0_1:GetWordList(slot1_1)
	slot3 = pg.secretary_special_ship[slot1_1]

	slot0_1:RemoveAllTimer()
	slot0_1.wordUIItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateWordCard(slot2, slot1_1, slot2_1[slot1 + 1], slot1)
		end
	end)
	slot0_1.wordUIItemList:align(#slot2_1)
end

slot0_0.UpdateWordCard = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	local slot5_1, slot6_1, slot7_1
	slot5_1 = slot1_1:Find("bg")
	slot6_1 = pg.character_voice_special[slot3]

	setText(slot5_1:Find("Text"), slot6_1.voice_name)

	slot7_1 = -1

	onButton(slot0_1, slot5_1, function ()
		local slot1, slot0_2, slot2_2, slot3_2
		if slot0_1.chatting then
			return
		end

		slot0_2, slot1, slot2_2, slot3_2 = EducateCharWordHelper.GetWordAndCV(slot2_1, slot6_1.resource_key)

		seriesAsync({
			function (slot0)
				slot0_1:OnChatStart(slot5_1, slot2_2, slot0)
			end,
			function (slot0_3)
				slot0_1:UpdateExpression(slot2_1, slot6_1.resource_key)
				slot0_1:PlayCV(slot3_2, slot0_2, function (slot0)
					slot7_1 = slot0

					slot0_3()
				end)
			end,
			function (slot0)
				slot0_1:StartCharAnimation(slot7_1, slot0)
			end
		}, function ()
			slot0_1:OnChatEnd()
		end)
	end, SFX_PANEL)
	setActive(slot5_1, false)

	slot0_1.timers[slot4] = Timer.New(function ()
		setActive(slot5_1, true)
		slot1_1:GetComponent(typeof(Animation)):Play("anim_educate_profile_tpl")
	end, math.max(1e-05, slot4 * 0.066), 1)

	slot0_1.timers[slot4]:Start()
end

slot0_0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()

		slot5 = nil
	end

	slot0.timers = {}
end

slot0_0.OnChatStart = function(slot0, slot1, slot2, slot3)
	slot0.chatting = true
	slot0.chatTxt.text = slot2

	triggerToggle(slot1:Find("state"), true)

	slot0.selectedCard = slot1

	slot3()
end

slot0_0.UpdateExpression = function(slot0, slot1, slot2)
	local slot3
	slot3 = EducateCharWordHelper.GetExpression(slot1, slot2)

	if slot3 and slot3 ~= "" then
		ShipExpressionHelper.UpdateExpression(findTF(slot0.paintingTr, "fitter"):GetChild(0), slot0.paintingName, slot3)
	else
		ShipExpressionHelper.UpdateExpression(findTF(slot0.paintingTr, "fitter"):GetChild(0), slot0.paintingName, "")
	end
end

slot0_0.OnChatEnd = function(slot0)
	slot0:ClearCurrentWord()
end

slot0_0.PlayCV = function(slot0, slot1, slot2, slot3)
	slot0.cvLoader:Play(slot1, slot2, 0, slot3)
end

slot0_0.StartCharAnimation = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = 0.3
	slot4_1 = 0
	slot4_1 = slot1 > slot4_1 and slot1 or 3

	LeanTween.scale(rtf(slot0_1.chatTf.gameObject), Vector3.New(1, 1, 1), slot3_1):setEase(LeanTweenType.easeOutBack):setOnComplete(System.Action(function ()
		LeanTween.scale(rtf(slot0_1.chatTf.gameObject), Vector3.New(0, 0, 1), slot3_1):setEase(LeanTweenType.easeInBack):setDelay(slot3_1 + slot4_1):setOnComplete(System.Action(slot2_1))
	end))
end

slot0_0.InitPainting = function(slot0, slot1)
	slot0:ReturnPainting()

	slot2 = pg.secretary_special_ship[slot1]

	setPaintingPrefabAsync(slot0.paintingTr, slot2.painting, "tb3")

	slot0.paintingName = slot2.painting
end

slot0_0.ReturnPainting = function(slot0)
	if slot0.paintingName then
		retPaintingPrefab(slot0.paintingTr, slot0.paintingName)

		slot0.paintingName = nil
	end
end

slot0_0.ClearCurrentWord = function(slot0)
	local slot1
	slot0.chatting = nil

	LeanTween.cancel(slot0.chatTf.gameObject)

	slot0.chatTf.localScale = Vector3.zero

	slot0.cvLoader:Stop()

	if not slot0.selectedCard then
		return
	end

	slot1 = slot0.selectedCard
	slot0.selectedCard = nil

	triggerToggle(slot1:Find("state"), false)
end

slot0_0.onBackPressed = function(slot0)
	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:ClearCurrentWord()
	slot0:RemoveAllTimer()
	slot0:ReturnPainting()

	if slot0.cvLoader then
		slot0.cvLoader:Dispose()

		slot0.cvLoader = nil
	end
end

return slot0_0
