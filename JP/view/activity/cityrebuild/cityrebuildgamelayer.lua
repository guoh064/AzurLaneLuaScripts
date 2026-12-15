local slot0_0
slot0_0 = class("CityRebuildGameLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CityRebuildGameUI"
end

slot0_0.init = function(slot0)
	slot0.bg1 = slot0._tf:Find("bgs/bg1")
	slot0.bg2 = slot0._tf:Find("bgs/bg2")
	slot0.bg3 = slot0._tf:Find("bgs/bg3")
	slot0._ship = slot0._tf:Find("ship")
	slot0._ship2 = slot0._tf:Find("ship2")
	slot0.effect = slot0._tf:Find("effect")
	slot0.ui = slot0._tf:Find("ui")
	slot0.backBtn = slot0.ui:Find("top/backBtn")
	slot0.homeBtn = slot0.ui:Find("top/homeBtn")
	slot0.hpSlider = slot0.ui:Find("top/hpSlider")
	slot0.hp = slot0.ui:Find("top/hp")
	slot0.firstAwardList = UIItemList.New(slot0.ui:Find("top/awardPanel/first/items"), slot0.ui:Find("top/awardPanel/first/items/item"))
	slot0.ptAwardCount = slot0.ui:Find("top/awardPanel/others/count")
	slot0.cityLevel = slot0.ui:Find("left/cityLevel/Text")
	slot0.battleLevel = slot0.ui:Find("left/battleLevel/Text")
	slot0.summaryPanel = slot0.ui:Find("left/panel")
	slot0.currentLevel = slot0.ui:Find("top/currentLevel/Text")
	slot0.enemyName = slot0.ui:Find("top/enemyName")
	slot0.resultBtn = slot0.ui:Find("right/resultBtn")
	slot0.bookBtn = slot0.ui:Find("right/bookBtn")
	slot0.taskBtn = slot0.ui:Find("right/taskBtn")
	slot0.previousLevelBtn = slot0.ui:Find("right/previousLevelBtn")
	slot0.nextLevelBtn = slot0.ui:Find("right/nextLevelBtn")
	slot0.damageAni = slot0._tf:Find("damage"):GetComponent(typeof(Animation))
	slot0.damageText = slot0._tf:Find("damage/Text")
	slot1 = slot0._tf
	slot0.effect = slot1:Find("effect")
	slot0.deadEffectList = {
		slot0.effect:Find("xinnianyouxi_baozha"),
		slot0.effect:Find("xinnianyouxi_baozha2"),
		slot0.effect:Find("xinnianyouxi_baozha3")
	}

	setText(slot0.ui:Find("left/cityLevel/title"), i18n("ninja_game_citylevel"))
	setText(slot0.ui:Find("left/battleLevel/title"), i18n("ninja_game_wave"))
	setText(slot0.summaryPanel:Find("buildingDPS"), i18n("ninja_game_citydmg"))
	setText(slot0.summaryPanel:Find("charaDPS"), i18n("ninja_game_allydmg"))
	setText(slot0.summaryPanel:Find("DPS"), i18n("ninja_game_dps"))
	setText(slot0.summaryPanel:Find("time"), i18n("ninja_game_time"))
	setText(slot0.summaryPanel:Find("pts"), i18n("ninja_game_income"))
	setText(slot0.summaryPanel:Find("pt"), i18n("ninja_game_ptcount"))
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:InitData()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.bookBtn, function ()
		slot0_1:emit(CityRebuildGameMediator.OPEN_BOOK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(CityRebuildGameMediator.OPEN_TASKS)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.previousLevelBtn, function ()
		slot0_1:emit(CityRebuildGameMediator.CHOOSE_LEVEL, slot0_1.activityId, slot0_1.cityRebuildData.curLevel - 1)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.nextLevelBtn, function ()
		slot0_1:emit(CityRebuildGameMediator.CHOOSE_LEVEL, slot0_1.activityId, slot0_1.cityRebuildData.curLevel + 1)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.resultBtn, function ()
		slot0_1:emit(CityRebuildGameMediator.RESULT, slot0_1.activityId)
	end, SFX_CANCEL)
	slot0_1:BgScroll()
	slot0_1:Refresh()
end

slot0_0.InitData = function(slot0)
	slot0.activityId = ActivityConst.NINJA_CITY_ACT_ID
	slot0.cityRebuildProxy = getProxy(CityRebuildProxy)
	slot0.cityRebuildData = slot0.cityRebuildProxy:GetData(slot0.activityId)

	if slot0.cityRebuildData.startTime == 0 then
		slot0:emit(CityRebuildGameMediator.INIT_TIME, slot0.activityId)
	end
end

slot0_0.BgScroll = function(slot0_1)
	local slot1
	slot1 = 0.66 * slot0_1._tf.rect.height / 1080
	slot0_1.bg1.localScale = Vector3(slot1, slot1, 0)
	slot0_1.bg2.localScale = Vector3(slot1, slot1, 0)
	slot0_1.bg3.localScale = Vector3(slot1, slot1, 0)

	LeanTween.value(go(slot0_1.bg1), 0, slot0_1.bg1.rect.width * slot1, 20):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.bg1.anchoredPosition = Vector2(slot0, 0)
	end)):setEase(LeanTweenType.linear):setLoopClamp()
	LeanTween.value(go(slot0_1.bg2), 0, slot0_1.bg2.rect.width * slot1, 14):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.bg2.anchoredPosition = Vector2(slot0, 0)
	end)):setEase(LeanTweenType.linear):setLoopClamp()
	LeanTween.value(go(slot0_1.bg3), 0, slot0_1.bg3.rect.width * slot1, 10):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.bg3.anchoredPosition = Vector2(slot0, 0)
	end)):setEase(LeanTweenType.linear):setLoopClamp()
end

slot0_0.Refresh = function(slot0, slot1)
	slot0.cityRebuildData = slot0.cityRebuildProxy:GetData(slot0.activityId)

	if not slot1 then
		slot0:SetSpine()
	end

	setText(slot0.cityLevel, "LV." .. slot0.cityRebuildData.cityLevel)
	setText(slot0.battleLevel, slot0.cityRebuildData.maxChooseLevel)
	slot0:SetLevelAndAward()
	slot0:SetSummaryPanelAndHp()
end

slot0_0.SetSpine = function(slot0_1)
	local slot2, slot4, slot5, slot6, slot1_1, slot3_1
	slot0_1:ClearSpine()

	slot0_1.prefab = pg.activity_ninja_enemy[slot0_1.cityRebuildData.curLevel].model
	slot1_1 = slot0_1.prefab
	slot2 = tonumber(pg.activity_ninja_enemy[slot0_1.cityRebuildData.curLevel].scale)
	slot3_1 = Vector3(-slot2, slot2, 1)
	slot4 = Vector3(0, -328, 0)
	slot5 = Vector3(-600, -328, 0)
	slot0_1.aliveEnemy = 1
	slot6 = PoolMgr.GetInstance()

	slot6:GetSpineChar(slot1_1, true, function (slot0)
		if slot1_1 ~= slot0_1.prefab or slot1_1 == slot0_1.loadedPrefab then
			PoolMgr.GetInstance():ReturnSpineChar(slot1_1, slot0)

			return
		end

		slot0_1.loadedPrefab = slot1_1
		slot0_1.model = slot0
		slot0_1.model.transform.localScale = Vector3.one
		slot0_1.model.transform.localPosition = Vector3.zero

		slot0_1.model.transform:SetParent(slot0_1._ship, false)

		slot0_1._ship.localScale = slot3_1
		slot0_1.anim = slot0_1.model:GetComponent(typeof(SpineAnimUI))

		slot0_1:WalkSpine(slot0_1.model, slot0_1.anim, slot0_1._ship)
	end)

	slot6 = PoolMgr.GetInstance()

	slot6:GetSpineChar(slot1_1, true, function (slot0)
		if slot1_1 ~= slot0_1.prefab or slot1_1 == slot0_1.loadedPrefab2 then
			PoolMgr.GetInstance():ReturnSpineChar(slot1_1, slot0)

			return
		end

		slot0_1.loadedPrefab2 = slot1_1
		slot0_1.model2 = slot0
		slot0_1.model2.transform.localScale = Vector3.one
		slot0_1.model2.transform.localPosition = Vector3.zero

		slot0_1.model2.transform:SetParent(slot0_1._ship2, false)

		slot0_1._ship2.localScale = slot3_1
		slot0_1.anim2 = slot0_1.model2:GetComponent(typeof(SpineAnimUI))
	end)
	setActive(slot0_1._ship, true)
	setActive(slot0_1._ship2, false)
end

slot0_0.WalkSpine = function(slot0, slot1, slot2, slot3_1)
	local slot6
	if slot1 and slot2 then
		local slot4_1, slot5_1
		setActive(slot3_1, true)

		slot4_1 = Vector3(0, -4, 0)
		slot5_1 = Vector3(-600, -4, 0)

		slot2:SetAction("move", 0)

		slot6 = LeanTween.value(slot0._go, 0, 1, 0.5)

		slot6:setOnUpdate(System.Action_float(function (slot0)
			slot3_1.anchoredPosition3D = Vector3.Lerp(slot4_1, slot5_1, slot0)
		end))
	end
end

slot0_0.DeadSpine = function(slot0_1, slot1, slot2, slot3)
	if slot1 and slot2 then
		for slot7_1, slot8_1 in ipairs(slot0_1.deadEffectList) do
			if not isActive(slot8_1) then
				setActive(slot3, false)
				setActive(slot8_1, true)
				slot0_1:StartTimers(function ()
					setActive(slot8_1, false)
					slot0_1.timerList["effect" .. slot7_1]:Stop()

					slot0_1.timerList["effect" .. slot7_1] = nil
				end, 2, "effect" .. slot7_1)

				break
			end
		end
	end
end

slot0_0.ClearSpine = function(slot0)
	if not IsNil(slot0.model) then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab, slot0.model)

		slot0.loadedPrefab = nil
	end

	if not IsNil(slot0.model2) then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab, slot0.model2)

		slot0.loadedPrefab2 = nil
	end
end

slot0_0.SetLevelAndAward = function(slot0_1)
	local slot1_1
	slot1_1 = pg.activity_ninja_enemy[slot0_1.cityRebuildData.curLevel]

	setText(slot0_1.currentLevel, slot0_1.cityRebuildData.curLevel)
	setText(slot0_1.enemyName, slot1_1.name)
	slot0_1.firstAwardList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot1_1.first_drop_show[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2:Find("mask/item"), slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.firstAwardList:align(#slot1_1.first_drop_show)
	setActive(slot0_1.resultBtn:Find("count"), slot0_1.cityRebuildData.summaryPt > 0)
	setText(slot0_1.resultBtn:Find("count"), CityRebuildData.PtToShow(slot0_1.cityRebuildData.summaryPt) .. "+")
end

slot0_0.SetSummaryPanelAndHp = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot12, slot14, slot19, slot20, slot21, slot29, slot6_1, slot11_1, slot13_1, slot15_1, slot16_1, slot18_1, slot22_1
	slot1 = slot0_1.cityRebuildData.buildings
	slot3 = slot0_1.cityRebuildData.buffLevels
	slot4 = slot0_1.cityRebuildData.curLevel
	slot5 = slot4 % 5 == 0
	slot6_1 = 0
	slot7 = pg.activity_ninja_enemy[slot4].basic
	slot6_1 = (slot4 >= 51 or math.ceil(slot7 * (slot4 - 1 + slot0_1:GetParam(9)^(slot4 - 1)) * (slot5 and slot0_1:GetParam(10) or 1) * slot0_1:GetParam(11)^(slot3[3] - 1))) and math.ceil(slot7 * (slot0_1:GetParam(16) + slot0_1:GetParam(9)^slot0_1:GetParam(16) * slot0_1:GetParam(13)^(slot4 - (slot0_1:GetParam(16) + 1))) * (slot5 and slot0_1:GetParam(10) or 1) * slot0_1:GetParam(11)^(slot3[3] - 1))
	slot8 = math.ceil(slot0_1:GetParam(14)^slot4 * slot0_1:GetParam(15)^slot3[4])
	slot9 = math.ceil((#slot1 + slot3[10] + (#slot1 + slot3[10]) * slot0_1:GetParam(1)^(slot3[8] - 1) / slot0_1:GetParam(2)) * slot0_1:GetParam(3)^(slot3[9] - 1) + slot0_1:GetParam(4) * slot3[7])
	slot10 = math.ceil((#slot0_1.cityRebuildData.roles + slot3[5]) * slot0_1:GetParam(5)^(slot3[1] - 1) + slot0_1:GetParam(6) * slot3[2])
	slot11_1 = slot9 + slot10
	slot12 = CityRebuildData.PtToShow(slot0_1.cityRebuildData.pt)
	slot13_1 = math.ceil(slot6_1 / slot11_1)
	slot14 = string.format("%.2f", slot8 / slot13_1)

	setText(slot0_1.summaryPanel:Find("buildingDPS/Text"), slot9)
	setText(slot0_1.summaryPanel:Find("charaDPS/Text"), slot10)
	setText(slot0_1.summaryPanel:Find("DPS/Text"), slot11_1)
	setText(slot0_1.summaryPanel:Find("time/Text"), slot13_1 .. "s")
	setText(slot0_1.summaryPanel:Find("pts/Text"), "+" .. slot14 .. "/s")
	setText(slot0_1.summaryPanel:Find("pt/Text"), slot12)
	setText(slot0_1.ptAwardCount, CityRebuildData.PtToShow(slot8))

	slot15_1 = slot6_1

	if slot0_1.cityRebuildData.leftHp ~= 0 then
		slot15_1 = slot0_1.cityRebuildData.leftHp
	end

	slot16_1 = math.ceil(slot15_1 / slot11_1)

	setActive(slot0_1.previousLevelBtn, slot4 > 1)

	slot18_1 = slot0_1.cityRebuildData.curLevel < pg.activity_ninja_enemy.all[#pg.activity_ninja_enemy.all]
	slot0_1.canChangeNextLevel = slot0_1.cityRebuildData.curLevel < slot0_1.cityRebuildData.maxLevel + 1

	if not slot0_1.canChangeNextLevel then
		slot0_1.canChangeNextLevel = slot16_1 <= pg.TimeMgr.GetInstance():GetServerTime() - slot0_1.cityRebuildData.startTime
	end

	setActive(slot0_1.nextLevelBtn, slot0_1.canChangeNextLevel and slot18_1)
	setText(slot0_1.damageText, "-" .. slot11_1)

	slot19 = #tostring(slot11_1)
	slot20 = 70

	if slot19 > 3 then
		slot20 = 67 + slot19
	end

	slot0_1.damageText:GetComponent(typeof(Text)).fontSize = slot20
	slot21 = {}
	slot22_1 = {}

	for slot27, slot28 in ipairs(slot0_1.cityRebuildData.buffs) do
		slot29 = pg.activity_ninja_buff[slot28].battle_effect

		if not table.contains(slot21, slot29) then
			table.insert(slot21, slot29)
			table.insert(slot22_1, slot0_1.effect:Find(slot29))
		end
	end

	slot0_1.effectWaitingTime = 0
	slot0_1.effectPlayingTime = 2
	slot0_1.isPlayingEffect = false

	slot0_1:RemoveTimer()
	slot0_1:StartTimer(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7
		slot0 = pg.TimeMgr.GetInstance():GetServerTime() - slot0_1.cityRebuildData.startTime
		slot1 = 0
		slot1 = slot16_1 <= slot0 and slot6_1 - (slot0 - slot16_1) % slot13_1 * slot11_1 or slot15_1 - slot0 * slot11_1

		setSlider(slot0_1.hpSlider, 0, slot6_1, slot1)
		setText(slot0_1.hp, CityRebuildData.PtToShow(slot1) .. "/<color=#b7b7b7>" .. CityRebuildData.PtToShow(slot6_1) .. "</color>")

		if not slot0_1.canChangeNextLevel then
			slot0_1.canChangeNextLevel = slot16_1 <= slot0

			if slot0_1.canChangeNextLevel and slot18_1 then
				setActive(slot0_1.nextLevelBtn, true)
			end
		end

		if slot1 == slot6_1 and slot16_1 <= slot0 then
			slot2 = slot0_1.model
			slot3 = slot0_1.anim
			slot4 = slot0_1._ship
			slot5 = slot0_1.model2
			slot6 = slot0_1.anim2
			slot7 = slot0_1._ship2

			if slot0_1.aliveEnemy == 2 then
				slot2 = slot0_1.model2
				slot3 = slot0_1.anim2
				slot4 = slot0_1._ship2
				slot5 = slot0_1.model
				slot6 = slot0_1.anim
				slot7 = slot0_1._ship
			end

			slot0_1.aliveEnemy = slot0_1.aliveEnemy == 1 and 2 or 1

			slot0_1:DeadSpine(slot2, slot3, slot4)
			slot0_1:WalkSpine(slot5, slot6, slot7)
		end

		if slot0_1.effectWaitingTime == 0 then
			slot0_1.isPlayingEffect = true
			slot0_1.effectWaitingTime = math.random(3)

			for slot5, slot6 in ipairs(slot22_1) do
				setActive(slot6, true)
			end
		end

		if slot0_1.effectPlayingTime == 0 then
			slot0_1.isPlayingEffect = false
			slot0_1.effectPlayingTime = 2

			for slot5, slot6 in ipairs(slot22_1) do
				setActive(slot6, false)
			end
		end

		if slot0_1.isPlayingEffect then
			slot0_1.effectPlayingTime = slot0_1.effectPlayingTime - 1
		else
			slot0_1.effectWaitingTime = slot0_1.effectWaitingTime - 1
		end

		slot0_1.damageAni:Play("Anim_CityRebuildGameUI_damage")
	end)
end

slot0_0.GetParam = function(slot0, slot1)
	local slot2
	slot2 = pg.gameset["ninja_Param" .. slot1]

	return slot2.key_value ~= 0 and slot2.key_value or tonumber(slot2.description)
end

slot0_0.Summary = function(slot0_1, slot1_1, slot2)
	local slot3, slot5, slot7, slot4_1
	slot3 = #tostring(slot2)
	slot4_1 = 1
	slot5 = 1

	if slot3 < 3 then
		slot4_1 = 1
		slot5 = 1
	elseif slot3 < 5 then
		slot4_1 = 1
		slot5 = 2
	elseif slot3 < 7 then
		slot4_1 = 2
		slot5 = 3
	elseif slot3 < 9 then
		slot4_1 = 2
		slot5 = 4
	else
		slot4_1 = 3
		slot5 = 5
	end

	slot7 = slot0_1._tf

	setActive(slot7:Find("resultEffect/" .. slot4_1), true)
	slot0_1:StartTimers(function ()
		setActive(slot0_1._tf:Find("resultEffect/" .. slot4_1), false)
		slot1_1()
	end, slot5, "result")
end

slot0_0.StartTimer = function(slot0, slot1)
	slot0.timer = Timer.New(slot1, 1, -1)

	slot0.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.StartTimers = function(slot0, slot1, slot2, slot3)
	if not slot0.timerList then
		slot0.timerList = {}
	end

	slot4 = Timer.New(slot1, slot2, 1)

	slot4:Start()

	slot0.timerList[slot3] = slot4
end

slot0_0.RemoveAllTimers = function(slot0)
	if slot0.timerList then
		for slot4, slot5 in pairs(slot0.timerList) do
			slot5:Stop()
		end

		slot0.timerList = {}
	end
end

slot0_0.willExit = function(slot0)
	slot0:ClearSpine()
	slot0:RemoveTimer()
	slot0:RemoveAllTimers()
	LeanTween.cancel(slot0.bg1)
	LeanTween.cancel(slot0.bg2)
	LeanTween.cancel(slot0.bg3)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
