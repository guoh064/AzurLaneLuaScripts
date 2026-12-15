local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0
slot0 = class("NewBattleResultStatisticsPage", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 0
slot4_0 = 1

slot0.getUIName = function(slot0)
	return "NewBattleResultStatisticsPage"
end

slot0.OnLoaded = function(slot0)
	local slot1
	slot0.mask = slot0._tf:Find("mask")
	slot0.paintingTr = slot0._tf:Find("painting")
	slot0.resultPaintingTr = slot0._tf:Find("result")
	slot0.topPanel = slot0._tf:Find("top")
	slot0.gradeIcon = slot0._tf:Find("top/grade/icon"):GetComponent(typeof(Image))
	slot0.gradeTxt = slot0._tf:Find("top/grade/Text"):GetComponent(typeof(Image))
	slot0.chapterName = slot0._tf:Find("top/grade/chapterName"):GetComponent(typeof(Text))
	slot0.opBonus = slot0._tf:Find("top/grade/operation_bonus")
	slot0.playerName = slot0._tf:Find("top/exp/name"):GetComponent(typeof(Text))
	slot0.playerLv = slot0._tf:Find("top/exp/lv"):GetComponent(typeof(Text))
	slot0.playerExp = slot0._tf:Find("top/exp/Text"):GetComponent(typeof(Text))
	slot0.playerExpLabel = slot0._tf:Find("top/exp/Text/exp_label"):GetComponent(typeof(Text))
	slot0.playerExpBar = slot0._tf:Find("top/exp/exp_bar/progress"):GetComponent(typeof(Image))
	slot0.commmanderContainer = slot0._tf:Find("top/exp/commanders")
	slot0.shipContainer = slot0._tf:Find("left")
	slot0.rawImage = slot0._tf:Find("bg"):GetComponent(typeof(RawImage))

	setActive(slot0.rawImage, false)

	slot0.blackBg = slot0._tf:Find("black")
	slot0.bottomPanel = slot0._tf:Find("bottom")
	slot0.confrimBtn = slot0._tf:Find("bottom/confirmBtn")
	slot0.statisticsBtn = slot0._tf:Find("bottom/statisticsBtn")
	slot0.mainFleetBtn = slot0._tf:Find("bottom/mainFleetBtn")
	slot0.subFleetBtn = slot0._tf:Find("bottom/subFleetBtn")
	slot1 = slot0._tf:Find("chat/Text")
	slot0.chatText = slot1:GetComponent(typeof(Text))

	setText(slot0.confrimBtn:Find("Text"), i18n("msgbox_text_confirm"))

	slot0.cg = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.commaderTpls = {}
	slot0.emptyTpls = {
		slot0._tf:Find("top/exp/emptycomanders/1"),
		slot0._tf:Find("top/exp/emptycomanders/2")
	}

	setText(slot0.emptyTpls[1]:Find("Text"), i18n("series_enemy_empty_commander_main"))
	setText(slot0.emptyTpls[2]:Find("Text"), i18n("series_enemy_empty_commander_assistant"))

	slot0.surfaceShipTpls = {}
	slot0.subShipTpls = {}
	slot0.animationFlags = {
		[slot1_0] = {
			[slot3_0] = false,
			[slot4_0] = false
		},
		[slot2_0] = {
			[slot3_0] = false,
			[slot4_0] = false
		}
	}
	slot0.animation = NewBattleResultAnimation.New(slot0._tf)
end

slot0.OnInit = function(slot0)
	slot0.teamType = slot1_0
	slot0.displayMode = slot3_0
end

slot0.SetUp = function(slot0_1, slot1_1, slot2_1)
	seriesAsync({
		function (slot0)
			slot0_1.cg.alpha = 0

			slot0_1:UpdatePainting(slot0)
			slot0_1:UpdateGrade()
			slot0_1:UpdateChapterName()
			slot0_1:UpdateSwitchBtn()
			slot0_1:UpdatePlayer()
		end,
		function (slot0)
			slot0_1:LoadBG(slot0)
		end,
		function (slot0)
			slot0_1.cg.alpha = 1

			slot0_1:PlayEnterAnimation(slot0)
		end,
		function (slot0)
			if slot2_1 then
				slot2_1()
			end

			slot0_1:InitMainView(slot0)
		end
	}, function ()
		slot0_1:UpdateMetaBtn()
		slot0_1:RegisterEvent(slot1_1)
	end)
end

slot0.InitMainView = function(slot0_1, slot1)
	slot0_1.isEnter = true

	parallelAsync({
		function (slot0)
			slot0_1:UpdateCommanders(slot0)
		end,
		function (slot0)
			slot0_1:StartEnterAnimation(slot0)
		end,
		function (slot0)
			slot0_1:InitShips(slot0)
		end
	}, slot1)
end

slot0.PlayEnterAnimation = function(slot0, slot1)
	if not getProxy(SettingsProxy):IsDisplayResultPainting() then
		if slot0.resultPaintingData == nil then
			slot1()

			return
		end

		slot0.animation:ZoomPainting(slot0.resultPaintingData, slot1)

		return
	end

	slot0.blackBg.sizeDelta = pg.UIMgr.GetInstance().uiCamera.gameObject.transform:Find("Canvas").sizeDelta

	if slot0.effectTr then
		slot0.effectTr.anchorMax = Vector2(0.5, 0.5)
		slot0.effectTr.anchorMin = Vector2(0.5, 0.5)
		slot0.effectTr.sizeDelta = GameObject.Find("UICamera/Canvas").transform.sizeDelta
	end

	setAnchoredPosition(slot0.topPanel, {
		y = 320
	})
	setAnchoredPosition(slot0.bottomPanel, {
		y = -320
	})

	slot0.mask.localPosition = slot0:GetPaintingPosition()

	if slot0.animation then
		slot0.animation:Play(slot0.resultPaintingData, slot1)
	end
end

slot0.LoadBG = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1._parentTf:Find("Effect")

	if not IsNil(slot2) then
		setParent(slot2, slot0_1._tf)
		slot2:SetSiblingIndex(2)

		slot0_1.effectTr = slot2

		slot1_1()
	else
		LoadAnyAsync("BattleResultItems/" .. NewBattleResultUtil.Score2Bg(slot0_1.contextData.score), "", nil, function (slot0)
			local slot1
			if slot0_1.exited or IsNil(slot0) then
				if slot1_1 then
					slot1_1()
				end

				return
			end

			slot1 = Object.Instantiate(slot0, slot0_1._tf)

			slot1.transform:SetSiblingIndex(2)

			slot0_1.effectTr = slot1.transform

			if slot1_1 then
				slot1_1()
			end
		end)
	end
end

slot0.RegisterEvent = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.mainFleetBtn, function ()
		slot0_1.teamType = slot1_0

		slot0_1:UpdateShips(false)
		slot0_1:UpdateCommanders(function ()
		end)
		slot0_1:UpdateSwitchBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.subFleetBtn, function ()
		slot0_1.teamType = slot2_0

		slot0_1:UpdateShips(false)
		slot0_1:UpdateCommanders(function ()
		end)
		slot0_1:UpdateSwitchBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.statisticsBtn, function ()
		slot0_1.displayMode = 1 - slot0_1.displayMode

		slot0_1:UpdateShipDetail()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confrimBtn, function ()
		slot1_1()
	end, SFX_PANEL)

	if slot0_1.contextData.autoSkipFlag then
		onNextTick(function ()
			triggerButton(slot0_1.confrimBtn)
		end)
	end
end

slot5_0 = function(slot0_1, slot1_1)
	onButton(slot0_1, slot1_1, function ()
		setActive(slot1_1, false)

		if slot0_1.metaExpView then
			return
		end

		slot0_1.metaExpView = BattleResultMetaExpView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

		slot0_1.metaExpView:setData(getProxy(MetaCharacterProxy):getLastMetaSkillExpInfoList(), function ()
			if slot1_1 then
				setActive(slot1_1, true)
			end

			slot0_1.metaExpView = nil
		end)
		slot0_1.metaExpView:Reset()
		slot0_1.metaExpView:Load()
		slot0_1.metaExpView:ActionInvoke("Show")
		slot0_1.metaExpView:ActionInvoke("openPanel")
	end, SFX_PANEL)
end

slot0.UpdateMetaBtn = function(slot0_1)
	local slot1
	slot1 = getProxy(MetaCharacterProxy):getLastMetaSkillExpInfoList()

	if slot1 and #slot1 > 0 then
		LoadAnyAsync("BattleResultItems/MetaBtn", "", nil, function (slot0)
			if slot0_1.exited or IsNil(slot0) then
				return
			end

			slot5_0(slot0_1, Object.Instantiate(slot0, slot0_1._tf).transform)
		end)
	end
end

slot0.StartEnterAnimation = function(slot0_1, slot1)
	LeanTween.value(slot0_1.topPanel.gameObject, 320, 0, 0.2):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.topPanel, {
			y = slot0
		})
	end))
	LeanTween.value(slot0_1.bottomPanel.gameObject, -320, 0, 0.2):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.bottomPanel, {
			y = slot0
		})
	end)):setOnComplete(System.Action(slot1))
end

slot0.GetShipSlotExpandPosition = function(slot0, slot1)
	return Vector2(1300, slot0:GetShipSlotShrinkPosition(slot1).y)
end

slot0.GetShipSlotShrinkPosition = function(slot0, slot1)
	return Vector2(500, 250) + (slot1 - 1) * Vector2(69.55, -117.7)
end

slot6_0 = function(slot0, slot1, slot2)
	local slot4
	slot3 = ""
	slot4 = slot0 and slot0[slot2]

	if slot1 or slot4 then
		slot3 = slot1 and slot1:getConfig("name") or slot4 and i18n("Word_Ship_Exp_Buff")
	end

	return slot3
end

slot0.GetAnimationFlag = function(slot0)
	local slot1
	if slot0.contextData.autoSkipFlag then
		return false
	end

	slot1 = slot0.animationFlags[slot0.teamType][slot0.displayMode]

	if slot1 == false then
		slot0.animationFlags[slot0.teamType][slot0.displayMode] = true
	end

	return not slot1
end

slot0.UpdateShipDetail = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot7, slot8, slot10, slot19, slot20, slot6_1, slot9_1
	slot1 = slot0.teamType == slot1_0
	slot2 = slot1 and slot0.surfaceShipTpls or slot0.subShipTpls
	slot3, slot4 = NewBattleResultUtil.SeparateSurfaceAndSubShips(slot0.contextData.oldMainShips)
	slot5 = slot1 and slot3 or slot4
	slot6_1 = slot0.displayMode == slot3_0
	slot7 = slot0.contextData.expBuff
	slot8 = slot0.contextData.buffShips
	slot9_1 = NewBattleResultUtil.GetMaxOutput(slot0.contextData.oldMainShips, slot0.contextData.statistics)
	slot0.numeberAnimations = {}
	slot10 = slot0:GetAnimationFlag()

	for slot14, slot15_1 in ipairs(slot5) do
		local slot16_1, slot17_1, slot18_1
		slot16_1 = slot0.contextData.statistics[slot15_1.id]
		slot16_1 = slot16_1 or {}
		slot17_1 = slot2[slot14]
		slot18_1 = slot0.contextData.newMainShips[slot15_1.id]

		slot19 = function()
			local slot0, slot1
			setText(slot17_1:Find("atk"), not slot6_1 and (slot16_1.output or 0) or "EXP" .. "<color=#FFDE38>+" .. NewBattleResultUtil.GetShipExpOffset(slot15_1, slot18_1) .. "</color>")
			setText(slot17_1:Find("killCount"), not slot6_1 and (slot16_1.kill_count or 0) or "Lv." .. slot18_1.level)

			slot0 = slot17_1:Find("dmg/bar"):GetComponent(typeof(Image))
			slot1 = not slot6_1 and (slot16_1.output or 0) / slot9_1
			slot0.fillAmount = slot1 or slot18_1:getExp() / getExpByRarityFromLv1(slot18_1:getConfig("rarity"), slot18_1.level)
		end

		if slot10 then
			slot20 = NewBattleResultShipCardAnimation.New(slot17_1, slot6_1, slot15_1, slot18_1, slot16_1, slot9_1)

			slot20:SetUp(slot19)
			table.insert(slot0.numeberAnimations, slot20)
		else
			slot19()
		end

		setText(slot17_1:Find("kill_count_label"), not slot6_1 and i18n("battle_result_kill_count") or slot15_1:getName())
		setText(slot17_1:Find("dmg_count_label"), not slot6_1 and i18n("battle_result_dmg") or slot6_0(slot8, slot7, slot15_1:getGroupId()) or "")
	end
end

slot7_0 = function(slot0_1, slot1_1)
	if IsNil(slot1_1:Find("MVP")) then
		LoadAnyAsync("BattleResultItems/MVP", "", nil, function (slot0)
			if slot0_1.exited or IsNil(slot0) then
				return
			end

			Object.Instantiate(slot0, slot1_1).name = "MVP"
		end)
	end

	if IsNil(slot1_1:Find("MVPBG")) then
		LoadAnyAsync("BattleResultItems/MVPBG", "", nil, function (slot0)
			local slot1
			if slot0_1.exited or IsNil(slot0) then
				return
			end

			slot1 = Object.Instantiate(slot0, slot1_1)
			slot1.name = "MVPBG"

			slot1.transform:SetAsFirstSibling()
		end)
	end
end

slot8_0 = function(slot0_1, slot1_1)
	if IsNil(slot1_1:Find("LevelUp")) then
		LoadAnyAsync("BattleResultItems/LevelUp", "", nil, function (slot0)
			if slot0_1.exited or IsNil(slot0) then
				return
			end

			Object.Instantiate(slot0, slot1_1).name = "LevelUp"
		end)
	end
end

slot9_0 = function(slot0_1, slot1_1)
	local slot3
	if IsNil(slot1_1:Find("Intmacy")) then
		slot3 = ResourceMgr.Inst

		slot3:getAssetAsync("ui/zhandoujiesuan_xingxing", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if slot0_1.exited or IsNil(slot0) then
				return
			end

			Object.Instantiate(slot0, slot1_1).name = "Intmacy"
		end), true, true)
	end
end

slot10_0 = function(slot0_1, slot1_1, slot2, slot3, slot4, slot5)
	local slot6, slot8, slot9, slot10_1
	slot6 = slot1_1:Find("mask/icon"):GetComponent(typeof(Image))
	slot6.sprite = LoadSprite("herohrzicon/" .. slot2:getPainting())
	slot6.gameObject.transform.sizeDelta = Vector2(432, 96)

	setImageSprite(slot1_1:Find("type"), GetSpriteFromAtlas("shiptype", shipType2print(slot2:getShipType())), true)

	slot8 = slot2:getMaxStar()
	slot9 = UIItemList.New(slot1_1:Find("stars"), slot1_1:Find("stars/star_tpl"))
	slot10_1 = slot8 - slot2:getStar()

	slot9:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1 <= slot10_1

			SetActive(slot2:Find("empty"), slot3)
			SetActive(slot2:Find("star"), not slot3)
		end
	end)
	slot9:align(slot8)

	if slot3 then
		slot7_0(slot0_1, slot1_1)
	end

	if slot4 then
		slot8_0(slot0_1, slot1_1)
	end

	if slot5 then
		onDelayTick(function ()
			if slot0_1.exited then
				return
			end

			slot9_0(slot0_1, slot1_1)
		end, 1)
	end
end

slot0.InitShips = function(slot0, slot1)
	slot0:UpdateShips(true, slot1)
end

slot0.UpdateShips = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot8, slot3_1, slot7_1
	slot3_1 = slot0_1.teamType == slot1_0 and slot0_1.surfaceShipTpls or slot0_1.subShipTpls
	slot4 = slot0_1.teamType == slot1_0 and slot0_1.subShipTpls or slot0_1.surfaceShipTpls
	slot5, slot6 = NewBattleResultUtil.SeparateSurfaceAndSubShips(slot0_1.contextData.oldMainShips)
	slot7_1 = slot0_1.teamType
	slot7_1 = slot7_1 == slot1_0 and slot5 or slot6

	slot8 = function()
		local slot5, slot6
		for slot3, slot4 in ipairs(slot7_1) do
			slot5 = slot3_1[slot3]
			slot5:GetComponent(typeof(CanvasGroup)).alpha = 1
			slot5.anchoredPosition = slot0_1:GetShipSlotExpandPosition(slot3)
			slot6 = slot0_1.contextData.newMainShips[slot4.id]

			slot10_0(slot0_1, slot5, slot4, slot0_1.contextData.statistics.mvpShipID and slot0_1.contextData.statistics.mvpShipID == slot4.id, slot4.level < slot6.level, slot4:getIntimacy() < slot6:getIntimacy())
		end

		slot0_1:UpdateShipDetail()
		slot0_1:StartShipsEnterAnimation(slot3_1, slot1_1 and 0.6 or 0, slot2_1)
	end

	slot0_1:LoadShipTpls(slot3_1, slot7_1, slot8)

	for slot12, slot13 in ipairs(slot4) do
		slot13:GetComponent(typeof(CanvasGroup)).alpha = 0
	end
end

slot0.LoadShipTpls = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	slot4 = {}

	if #slot1_1 < #slot2_1 then
		table.insert(slot4, function (slot0_2)
			LoadAnyAsync("BattleResultItems/Ship", "", nil, function (slot0)
				if slot0_1.exited then
					slot0_2()

					return
				end

				slot0_2(slot0)
			end)
		end)
		table.insert(slot4, function (slot0, slot1)
			local slot6
			if not slot1 then
				slot0()

				return
			end

			for slot5 = #slot1_1 + 1, #slot2_1 do
				slot6 = Object.Instantiate(slot1, slot0_1.shipContainer).transform
				slot6:GetComponent(typeof(CanvasGroup)).alpha = 0

				table.insert(slot1_1, slot6)
			end

			slot0()
		end)
	end

	seriesAsync(slot4, slot3)
end

slot0.StartShipsEnterAnimation = function(slot0_1, slot1, slot2_1, slot3)
	local slot4
	if slot2_1 <= 0 then
		for slot7, slot8_1 in ipairs(slot1) do
			local slot9_1
			slot9_1 = slot0_1:GetShipSlotShrinkPosition(slot7)
			slot8_1.anchoredPosition = slot9_1
		end

		return
	end

	slot4 = {}

	for slot8_1, slot9_1 in ipairs(slot1) do
		local slot10_1, slot11_1, slot12_1
		slot10_1 = slot9_1:GetComponent(typeof(CanvasGroup))
		slot10_1.alpha = 0
		slot11_1 = slot0_1:GetShipSlotExpandPosition(slot8_1)
		slot12_1 = slot0_1:GetShipSlotShrinkPosition(slot8_1)

		table.insert(slot4, function (slot0)
			local slot1
			if slot0_1.exited then
				return
			end

			slot10_1.alpha = 1
			slot1 = LeanTween.value(slot9_1.gameObject, slot11_1.x, slot12_1.x, slot2_1 - (slot8_1 - 1) * 0.1)

			slot1:setOnUpdate(System.Action_float(function (slot0)
				slot9_1.anchoredPosition = Vector3(slot0, slot9_1.anchoredPosition.y, 0)
			end))
			onDelayTick(slot0, 0.1)
		end)
	end

	seriesAsync(slot4, slot3)
end

slot0.UpdateSwitchBtn = function(slot0)
	local slot1, slot2
	slot1 = NewBattleResultUtil.HasSubShip(slot0.contextData.oldMainShips)
	slot2 = NewBattleResultUtil.HasSurfaceShip(slot0.contextData.oldMainShips)

	setActive(slot0.mainFleetBtn, slot0.teamType == slot2_0 and slot2 and slot1)
	setActive(slot0.subFleetBtn, slot0.teamType == slot1_0 and slot2 and slot1)

	if not slot2 then
		slot0.teamType = slot2_0
	end
end

slot0.UpdateMvpPainting = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6_1, slot7_1, slot8_1
	slot2 = slot0_1.contextData.oldMainShips
	slot3, slot4, slot5, slot6_1 = NewBattleResultUtil.SeparateMvpShip(slot2, slot0_1.contextData.statistics.mvpShipID, slot0_1.contextData.statistics._flagShipID)
	slot6_1 = slot6_1 or slot2[#slot2 - 1]
	slot7_1 = slot0_1.resultPaintingTr
	slot8_1 = slot6_1:getPainting()

	setPaintingPrefabAsync(slot7_1, slot8_1, "jiesuan", function ()
		ShipExpressionHelper.SetExpression(findTF(slot7_1, "fitter"):GetChild(0), slot8_1, ShipWordHelper.WORD_TYPE_MVP, slot6_1:getCVIntimacy())
		slot0_1:RecordPainting(slot1_1)
	end)
	slot0_1:DisplayShipDialogue(slot6_1)
end

slot0.RecordPainting = function(slot0_1, slot1_1)
	onNextTick(function ()
		local slot0
		slot0 = slot0_1.resultPaintingTr:Find("fitter"):GetChild(0)

		if not IsNil(slot0) then
			slot0_1.resultPaintingData = {
				position = Vector2(slot0.position.x, slot0.position.y),
				pivot = rtf(slot0).pivot,
				scale = Vector2(slot0.localScale.x, slot0.localScale.y)
			}

			SetParent(slot0, slot0_1.paintingTr:Find("painting/fitter"), true)
		end

		slot1_1()
	end)
end

slot0.UpdateFailedPainting = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.contextData.oldMainShips

	LoadAnyAsync("BattleResultItems/FailedPainting", "", nil, function (slot0)
		if slot0_1.exited or IsNil(slot0) then
			slot1_1()

			return
		end

		Object.Instantiate(slot0, slot0_1.paintingTr).transform:SetAsFirstSibling()
		slot1_1()
	end)
	slot0_1:DisplayShipDialogue(slot2[math.random(#slot2)])
end

slot0.GetPaintingPosition = function(slot0)
	return NewBattleResultDisplayPaintingsPage.StaticGetFinalExpandPosition(#slot0.contextData.oldMainShips)
end

slot0.UpdatePaintingPosition = function(slot0)
	slot0.paintingTr.localPosition = slot0:GetPaintingPosition()
end

slot0.UpdatePainting = function(slot0, slot1)
	slot0:UpdatePaintingPosition()

	if slot0.contextData.score > 1 then
		slot0:UpdateMvpPainting(slot1)
	else
		slot0:UpdateFailedPainting(slot1)
	end
end

slot0.DisplayShipDialogue = function(slot0, slot1)
	slot2, slot3, slot4 = nil

	if slot0.contextData.score > 1 then
		slot2, slot4, slot3 = ShipWordHelper.GetWordAndCV(slot1.skinId, ShipWordHelper.WORD_TYPE_MVP, nil, nil, slot1:getCVIntimacy())
	else
		slot2, slot4, slot3 = ShipWordHelper.GetWordAndCV(slot1.skinId, ShipWordHelper.WORD_TYPE_LOSE, nil, nil, slot1:getCVIntimacy())
	end

	slot0.chatText.text = slot3
	slot0.chatText.alignment = CHAT_POP_STR_LEN < #slot3 and TextAnchor.MiddleLeft or TextAnchor.MiddleCenter

	slot0:PlayMvpShipVoice()
end

slot0.PlayMvpShipVoice = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	if not slot0_1.contextData.statistics.mvpShipID or type(slot0_1.contextData.statistics.mvpShipID) == "number" and slot0_1.contextData.statistics.mvpShipID <= 0 then
		return
	end

	slot1 = _.detect(slot0_1.contextData.oldMainShips, function (slot0)
		return slot0.id == slot0_1.contextData.statistics.mvpShipID
	end)

	assert(slot1)

	slot2, slot3, slot4 = nil

	if slot0_1.contextData.score > 1 then
		slot2, slot4, slot3 = ShipWordHelper.GetWordAndCV(slot1.skinId, ShipWordHelper.WORD_TYPE_MVP, nil, nil, slot1:getCVIntimacy())
	else
		slot2, slot4, slot3 = ShipWordHelper.GetWordAndCV(slot1.skinId, ShipWordHelper.WORD_TYPE_LOSE)
	end

	if slot4 then
		slot0_1:StopVoice()

		slot5 = pg.CriMgr.GetInstance()

		slot5:PlaySoundEffect_V3(slot4, function (slot0)
			slot0_1._currentVoice = slot0
		end)
	end
end

slot0.StopVoice = function(slot0)
	if slot0._currentVoice then
		slot0._currentVoice:PlaybackStop()

		slot0._currentVoice = nil
	end
end

slot0.UpdateGrade = function(slot0)
	slot1, slot2 = NewBattleResultUtil.Score2Grade(slot0.contextData.score, slot0.contextData._scoreMark)

	LoadImageSpriteAsync(slot1, slot0.gradeIcon, false)
	LoadImageSpriteAsync(slot2, slot0.gradeTxt, false)
end

slot0.UpdateChapterName = function(slot0)
	slot0.chapterName.text = NewBattleResultUtil.GetChapterName(slot0.contextData)

	setActive(slot0.opBonus, NewBattleResultUtil.IsOpBonus(slot0.contextData.extraBuffList))
end

slot0.UpdatePlayer = function(slot0_1)
	local slot3, slot4, slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.oldPlayer
	slot2_1 = getProxy(PlayerProxy)
	slot2_1 = slot2_1:getRawData()
	slot0_1.playerName.text = slot2_1:GetName()

	slot3 = function()
		slot0_1.playerLv.text = "Lv." .. slot2_1.level
		slot0_1.playerExp.text = "+" .. NewBattleResultUtil.GetPlayerExpOffset(slot1_1, slot2_1)
		slot0_1.playerExpLabel.text = "EXP"
		slot0_1.playerExpBar.fillAmount = slot2_1.level == slot2_1:getMaxLevel() and 1 or slot2_1.exp / getConfigFromLevel1(pg.user_level, slot2_1.level).exp_interval
	end

	if not slot0_1.contextData.autoSkipFlag then
		slot4 = NewBattleResultPlayerAniamtion.New(slot0_1.playerLv, slot0_1.playerExp, slot0_1.playerExpBar, slot2_1, slot1_1)

		slot4:SetUp(slot3)

		slot0_1.playerAniamtion = slot4
	else
		slot3()
	end
end

slot11_0 = function(slot0, slot1, slot2)
	GetImageSpriteFromAtlasAsync("commandericon/" .. slot2:getPainting(), "", slot0:Find("icon"))
	setText(slot0:Find("name_text"), slot2:getName())
	setText(slot0:Find("lv_text"), "Lv." .. slot2.level)
	setText(slot0:Find("exp"), "+" .. slot1.exp)

	slot0:Find("exp_bar/progress"):GetComponent(typeof(Image)).fillAmount = slot2:isMaxLevel() and 1 or slot1.curExp / slot2:getNextLevelExp()
end

slot0.UpdateCommanders = function(slot0_1, slot1)
	local slot3, slot5, slot4_1
	slot3 = slot0_1.contextData.commanderExps
	slot3 = slot3 or {}

	if slot0_1.teamType == slot1_0 then
		slot4_1 = slot3.surfaceCMD

		if not slot4_1 then
			slot4_1 = slot3.submarineCMD
		end
	end

	slot4_1 = slot4_1 or {}

	slot5 = function()
		local slot4
		for slot3 = 1, #slot4_1 do
			slot4 = getProxy(CommanderProxy):getCommanderById(slot4_1[slot3].commander_id)

			setActive(slot0_1.commaderTpls[slot3], true)
			slot11_0(slot0_1.commaderTpls[slot3], slot4_1[slot3], slot4)
		end

		for slot3 = #slot0_1.commaderTpls, #slot4_1 + 1, -1 do
			setActive(slot0_1.commaderTpls[slot3], false)
		end
	end

	for slot9 = 1, #slot0_1.emptyTpls do
		setActive(slot0_1.emptyTpls[slot9], slot4_1[slot9] == nil)
	end

	slot0_1:LoadCommanderTpls(#slot4_1, slot5)
	slot1()
end

slot0.LoadCommanderTpls = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = {}

	if slot1_1 > #slot0_1.commaderTpls then
		table.insert(slot3, function (slot0_2)
			LoadAnyAsync("BattleResultItems/Commander", "", nil, function (slot0)
				if slot0_1.exited then
					slot0_2()

					return
				end

				slot0_2(slot0)
			end)
		end)
		table.insert(slot3, function (slot0, slot1)
			if not slot1 then
				slot0()

				return
			end

			for slot5 = #slot0_1.commaderTpls + 1, slot1_1 do
				table.insert(slot0_1.commaderTpls, Object.Instantiate(slot1, slot0_1.commmanderContainer).transform)
			end

			slot0()
		end)
	end

	seriesAsync(slot3, slot2)
end

slot0.onBackPressed = function(slot0)
	if slot0.metaExpView then
		slot0.metaExpView:closePanel()

		slot0.metaExpView = nil

		return true
	end

	return false
end

slot0.OnDestroy = function(slot0)
	slot0.exited = true

	if slot0.metaExpView then
		slot0.metaExpView:Destroy()

		slot0.metaExpView = nil
	end

	if slot0:isShowing() then
		slot0:Hide()
	end

	if slot0.animation then
		slot0.animation:Dispose()
	end

	slot0.animation = nil

	if LeanTween.isTweening(slot0.topPanel.gameObject) then
		LeanTween.cancel(slot0.topPanel.gameObject)
	end

	if LeanTween.isTweening(slot0.bottomPanel.gameObject) then
		LeanTween.cancel(slot0.bottomPanel.gameObject)
	end

	if slot0.surfaceShipTpls then
		for slot4, slot5 in ipairs(slot0.surfaceShipTpls) do
			if LeanTween.isTweening(slot5.gameObject) then
				LeanTween.cancel(slot5.gameObject)
			end
		end
	end

	if slot0.subShipTpls then
		for slot4, slot5 in ipairs(slot0.subShipTpls) do
			if LeanTween.isTweening(slot5.gameObject) then
				LeanTween.cancel(slot5.gameObject)
			end
		end
	end

	if slot0.numeberAnimations then
		for slot4, slot5 in ipairs(slot0.numeberAnimations) do
			slot5:Dispose()
		end
	end

	if slot0.playerAniamtion then
		slot0.playerAniamtion:Dispose()

		slot0.playerAniamtion = nil
	end
end

return slot0
