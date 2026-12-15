local slot0_0
slot0_0 = class("LoveLetterDisplayLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "LoveLetterDisplayUI"
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.PoolMgr.GetInstance()

	slot2:GetPrefab("LoveLetterStyle/" .. slot0_1.contextData.prefab, "", true, function (slot0)
		slot0_1.rtStyle = slot0.transform

		slot1_1()
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot2_1
	slot1 = slot0_0.super.getResource(slot0)
	slot2_1 = {}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot3("LoveLetterStyle/" .. slot0.contextData.prefab)
	slot3("loveletteranim/loveletteranim")
	slot3("bg/" .. slot0.contextData.bg)
	slot3("loveletterstyleatlas/mail_" .. slot0.contextData.prefab)

	slot5 = LoveLetterProxy
	slot4 = getProxy(slot5)
	slot5 = slot4 and slot4:GetGroupData(slot0.contextData.groupId)

	if slot5 then
		slot6 = slot5:GetDisplayInfo()

		if slot6 then
			slot3("loveletterstyleatlas/" .. slot6.hand)
			slot3("loveletterstyleatlas/" .. slot6.kiss)
		end

		slot7 = slot5:GetPainting()

		if noEmptyStr(slot7) then
			PaintingGroupConst.AddPaintingNameWithFilteMap(slot2_1, slot7)
		end
	end

	for slot9, slot10 in ipairs(slot2_1) do
		if noEmptyStr(slot10) and not table.contains(slot1, slot10) then
			table.insert(slot1, slot10)
		end
	end

	return slot1
end

slot0_0.optionsPath = {}

slot0_0.SetLoveLetter = function(slot0, slot1)
	slot0.ll = getProxy(LoveLetterProxy):GetGroupData(slot1)
	slot0.letterIds = slot0.ll:GetDisplayLetterList()

	slot0:ShowLetter(slot0.contextData.letterId or slot0.letterIds[1])
end

slot0_0.init = function(slot0_1)
	setParent(slot0_1.rtStyle, slot0_1.rtPanel)
	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtStyle:Find("before"), function ()
		slot0_1:emit(LoveLetterDisplayMediator.ON_UNLOCK_LETTER, slot0_1.letterId)
	end, SFX_PANEL)
	slot0_1:addRingDragListenter()
	slot0_1:BlurPanel(slot0_1._tf)
end

slot0_0.didEnter = function(slot0)
	setText(slot0.rtStyle:Find("after/bg/paper_root/name"), slot0.ll:GetName())
end

slot0_0.ChangeLetter = function(slot0, slot1)
	local slot2
	slot2 = table.indexof(slot0.letterIds, slot0.letterId) + slot1

	if slot2 ~= math.clamp(slot2, 1, #slot0.letterIds) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("loveactivity_ui_15"))
	else
		slot0:ShowLetter(slot0.letterIds[slot2])
	end
end

slot0_0.ShowLetter = function(slot0_1, slot1)
	local slot2_1
	slot0_1.letterId = slot1
	slot0_1.contextData.letterId = slot0_1.letterId

	setText(slot0_1.rtStyle:Find("after/bg/paper_root/content"), getProxy(LoveLetterProxy):GetLoveLetterContent(slot1))

	slot2_1 = table.indexof(slot0_1.letterIds, slot0_1.letterId)

	UIItemList.StaticAlign(slot0_1.rtPointsContainer, slot0_1.rtPointsTpl, #slot0_1.letterIds, function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("short"), slot1 ~= slot2_1)
			setActive(slot2:Find("long"), slot1 == slot2_1)
			setActive(slot2:Find("short/pick_up"), not slot0_1.ll:GetLetterUnlock(slot0_1.letterIds[slot1]))
		end
	end)
	slot0_1:UpdateLetterDisplay(slot0_1.ll:GetLetterUnlock(slot0_1.letterId))
end

slot0_0.DoOpenLetter = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1.rtAnim

	onButton(slot0_1, slot3:Find("click"), function ()
		slot0_1.clickCall = nil

		existCall(slot0_1.clickCall)
	end, SFX_PANEL)

	GetOrAddComponent(slot0_1._tf, "EventTriggerListener").enabled = false

	setActive(slot0_1.rtPointsContainer, false)

	slot1 = pg.UIMgr.GetInstance()

	slot1:LoadingOn()

	slot1 = {}

	table.insert(slot1, function (slot0_2)
		local slot1_2
		slot1_2 = slot0_1.ll
		slot1_2 = slot1_2:GetDisplayInfo()

		parallelAsync({
			function (slot0_3)
				local slot1
				slot1 = pg.PoolMgr.GetInstance()

				slot1:GetPrefab("loveletteranim/loveletteranim", "", true, function (slot0)
					slot0_1.rtAnimation = slot0.transform

					slot0_3()
				end)
			end,
			function (slot0_3)
				LoadSpriteAtlasAsync("bg/" .. slot0_1.contextData.bg, "", function (slot0)
					slot0_1.spriteBg = slot0

					slot0_3()
				end)
			end,
			function (slot0_3)
				LoadSpriteAtlasAsync("loveletterstyleatlas/mail_" .. slot0_1.contextData.prefab, "", function (slot0)
					slot0_1.spriteMail = slot0

					slot0_3()
				end)
			end,
			function (slot0_3)
				LoadSpriteAtlasAsync("loveletterstyleatlas/" .. slot1_2.hand, "", function (slot0)
					slot0_1.spriteHand = slot0

					slot0_3()
				end)
			end,
			function (slot0_3)
				LoadSpriteAtlasAsync("loveletterstyleatlas/" .. slot1_2.kiss, "", function (slot0)
					slot0_1.spriteKiss = slot0

					slot0_3()
				end)
			end
		}, function ()
			local slot0, slot1, slot2
			slot2 = slot0_1.rtAnim

			setParent(slot0_1.rtAnimation, slot2:Find("content"))

			slot1 = slot0_1.rtAnimation

			setImageSprite(slot1:Find("bg_root/bg"), slot0_1.spriteBg)

			slot1 = slot0_1.rtAnimation

			setImageSprite(slot1:Find("fx_letter_in/deco_letter/deco_letter_1"), slot0_1.spriteMail)

			slot1 = slot0_1.rtAnimation

			setImageSprite(slot1:Find("fx_letter_in/deco_letter/lip_01"), slot0_1.spriteKiss, true)

			slot1 = slot0_1.rtAnimation

			setImageSprite(slot1:Find("hand/hand_deco"), slot0_1.spriteHand, true)

			slot0 = slot0_1.rtAnimation
			slot0 = slot0:GetComponent(typeof(DftAniEvent))

			slot0:SetEndEvent(function (slot0)
				slot0_1.nextCall = nil

				existCall(slot0_1.nextCall, slot0)
			end)

			slot1 = slot0_1.rtAnimation

			eachChild(slot1:Find("letter_style/root"), function (slot0, slot1)
				setActive(slot0, slot0.name == slot0_1.contextData.prefab)

				if slot0.name == slot0_1.contextData.prefab then
					setText(slot0:Find("after/bg/paper_root/name"), slot0_1.ll:GetName())
					setText(slot0:Find("after/bg/paper_root/content"), getProxy(LoveLetterProxy):GetLoveLetterContent(slot0_1.contextData.letterId))
				end
			end)
			slot0_2()
		end)
	end)
	table.insert(slot1, function (slot0)
		setPaintingPrefab(slot0_1.rtAnimation:Find("painting_root/paint"), slot0_1.ll:GetPainting(), "mainNormal", nil, nil, slot0)
	end)
	table.insert(slot1, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()
		setActive(slot0_1.rtAnim, true)

		slot0_1.nextCall = function()
			setActive(slot0_1.rtAnim:Find("click"), true)
		end

		slot0_1.clickCall = slot0

		setActive(slot0_1.rtAnim:Find("click"), false)
		quickPlayAnimation(slot0_1.rtAnimation, "anim_LoveLetterDisplayUI_fadein_01")
	end)
	table.insert(slot1, function (slot0)
		setActive(slot0_1.rtAnim, true)

		slot0_1.nextCall = function()
			setActive(slot0_1.rtAnim:Find("click"), true)
		end

		slot0_1.clickCall = slot0

		setActive(slot0_1.rtAnim:Find("click"), false)
		quickPlayAnimation(slot0_1.rtAnimation, "anim_LoveLetterDisplayUI_fadein_02")
	end)
	table.insert(slot1, function (slot0)
		setActive(slot0_1.rtAnim, true)

		slot0_1.nextCall = slot0

		setActive(slot0_1.rtAnim:Find("click"), false)
		quickPlayAnimation(slot0_1.rtAnimation, "anim_LoveLetterDisplayUI_fadeout_01")
	end)
	seriesAsync(slot1, function ()
		setActive(slot0_1.rtAnim, false)
		setActive(slot0_1.rtPointsContainer, true)
		slot0_1:UpdateLetterDisplay(true)

		GetOrAddComponent(slot0_1._tf, "EventTriggerListener").enabled = true
	end)
end

slot0_0.UpdateLetterDisplay = function(slot0, slot1)
	local slot3
	setActive(slot0.rtStyle:Find("after"), slot1)
	setActive(slot0.rtStyle:Find("before"), not slot1)
	setButtonEnabled(slot0.rtStyle:Find("before"), not slot1)

	if not slot1 then
		slot3 = slot0.rtStyle:Find("before/medal")

		setLoveLetterMedal(slot3, setmetatable({
			level = table.indexof(pg.lover_letter_content.get_id_list_by_ship_group[slot0.ll.groupId], slot0.contextData.letterId)
		}, {
			__index = slot0.ll
		}))
	end
end

slot0_0.addRingDragListenter = function(slot0_1)
	local slot1, slot4, slot2_1, slot3_1
	slot1 = GetOrAddComponent(slot0_1._tf, "EventTriggerListener")
	slot2_1 = nil
	slot3_1 = 0
	slot4 = nil

	slot1:AddBeginDragFunc(function ()
		slot3_1 = 0
		slot2_1 = nil
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		local slot2
		slot2 = slot1.position

		if not slot2_1 then
			slot2_1 = slot2
		end

		slot3_1 = slot2.x - slot2_1.x
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
		if slot0_1.isBlock then
			return
		end

		if slot3_1 < -50 then
			slot0_1:ChangeLetter(1)
		elseif slot3_1 > 50 then
			slot0_1:ChangeLetter(-1)
		end
	end)
end

slot0_0.willExit = function(slot0)
	if slot0.rtStyle then
		eachChild(slot0.rtStyle:Find("before/medal"), function (slot0, slot1)
			returnLoveLetterMedal(slot0)
		end)
		pg.PoolMgr.GetInstance():ReturnPrefab("LoveLetterStyle/" .. slot0.contextData.prefab, "", slot0.rtStyle.gameObject)

		slot0.rtStyle = nil
	end

	if slot0.rtAnimation then
		retPaintingPrefab(slot0.rtAnimation:Find("painting_root/paint"), slot0.ll:GetPainting(), "mainNormal")
		pg.PoolMgr.GetInstance():ReturnPrefab("loveletteranim/loveletteranim", "", slot0.rtAnimation.gameObject)

		slot0.rtAnimation = nil
	end
end

return slot0_0
