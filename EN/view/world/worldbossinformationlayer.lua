local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0_0 = class("WorldBossInformationLayer", import("view.base.BaseUI"))
slot1_0 = 25
slot2_0 = 7.2

slot0_0.getUIName = function(slot0)
	return "WorldBossInformationUI"
end

slot0_0.init = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.layer = slot0._tf:Find("fixed")
	slot0.top = slot0.layer:Find("top")
	slot0.backBtn = slot0.top:Find("back_btn")
	slot0.homeBtn = slot0.top:Find("option")
	slot0.playerResOb = slot0.top:Find("playerRes")
	slot0.resPanel = WorldResource.New(slot0.playerResOb, slot0.event)

	slot0.resPanel:ExecuteAction("Show")

	slot0.startBtn = slot0.layer:Find("battle")
	slot0.retreatBtn = slot0.layer:Find("retreat")
	slot0.hpbar = slot0.layer:Find("hp")
	slot1 = slot0.layer:Find("drop")
	slot0.dropitems = CustomIndexLayer.Clone2Full(slot1:Find("items"), 5)
	slot0.dropright = slot1:Find("right")
	slot0.dropleft = slot1:Find("left")
	slot0.awardBtn = slot0.layer:Find("showAward")
	slot0.weaknesstext = slot0.layer:Find("text")
	slot0.weaknessbg = slot0.layer:Find("boss_ruodian")
	slot0.downBG = slot0.layer:Find("BlurBG")
	slot0.buffListTF = slot0.layer:Find("BuffList")
	slot0.buffListAnimator = slot0.buffListTF:GetComponent(typeof(Animator))
	slot0.AdditionBuffTF = slot0.layer:Find("BuffList/tezhuangmokuai")
	slot0.AdditionBuffContainer = slot0.AdditionBuffTF:Find("buff")
	slot0.EquipmentBuffTF = slot0.layer:Find("BuffList/wuzhuangjiexi")
	slot0.EquipmentBuffContainer = slot0.EquipmentBuffTF:Find("buff")
	slot0.switchBuffBtn = slot0.layer:Find("BuffList/Switcher")
	slot0.ShowBuffIndex = 0
	slot0.attributeRoot = slot0.layer:Find("attributes")
	slot0.attributeRootAnchorY = slot0.attributeRoot.anchoredPosition.y
	slot5 = "attributes"
	slot0.attributes = CustomIndexLayer.Clone2Full(slot0.layer:Find(slot5), 3)

	for slot5 = 1, #slot0.attributes do
		slot0.attributes[slot5]:Find("extra").gameObject:SetActive(false)
		setText(slot0.attributes[slot5]:Find("extra/desc"), i18n("world_mapbuff_compare_txt") .. "：")
	end

	slot2 = slot0.layer:Find("bossname")
	slot0.bossnameText = slot2:Find("name"):GetComponent(typeof(Text))
	slot0.bossNameBanner = slot2:Find("name/banner")
	slot3 = slot0.bossNameBanner
	slot0.bosslevel = slot3:Find("level")
	slot0.bosslogos = {
		slot2:Find("name/bosslogo_01"),
		slot2:Find("name/bosslogo_02")
	}
	slot0.bossTypeIcon = slot0.bossNameBanner:Find("Type/Icon")
	slot0.bossArmorText = slot0.bossNameBanner:Find("Type/Armor")
	slot0.saomiaoxian = slot0.layer:Find("saomiao")
	slot0.bosssprite = slot0.saomiaoxian:Find("qimage")
	slot0.dangerMark = slot0.layer:Find("danger_mark")
	slot0.dungeonDict = {}
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:quickExitFunc()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:emit(WorldBossInformationMediator.OnOpenSublayer, Context.New({
			mediator = WorldPreCombatMediator,
			viewComponent = WorldPreCombatLayer
		}), true, function ()
			slot0_1:closeView()
		end)
	end, SFX_UI_WEIGHANCHOR)
	onButton(slot0_1, slot0_1.retreatBtn, function ()
		slot0_1:emit(WorldBossInformationMediator.RETREAT_FLEET)
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.switchBuffBtn, function ()
		local slot0
		slot0_1.ShowBuffIndex = 1 - slot0_1.ShowBuffIndex
		slot0 = slot0_1.ShowBuffIndex == 1 and "switchOn" or "switchOff"

		slot0_1.buffListAnimator:Play(slot0, -1, 0)

		if slot0 == "switchOn" then
			slot0_1.EquipmentBuffTF:SetAsLastSibling()
		else
			slot0_1.AdditionBuffTF:SetAsLastSibling()
		end

		slot0_1.switchBuffBtn:SetAsLastSibling()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1:GetAwardPanel().buffer:UpdateView(slot0_1:GetCurrentAttachment())
	end, SFX_PANEL)
	slot0_1:updateStageView()
	slot0_1._loader:GetPrefab("ui/xuetiao01", "", true, function (slot0)
		local slot1, slot2
		setParent(slot0, slot0_1.layer)

		slot1 = tf(slot0):Find("qipao")

		setParent(slot1, slot0_1.hpbar:Find("hp"), false)
		setLocalPosition(slot1, {
			x = 0,
			y = 0
		})

		slot2 = tf(slot0):Find("xuetiao01")
		slot0_1.hpeffectmat = slot2:GetComponent(typeof(Renderer)).material

		setParent(slot2, slot0_1.hpbar, false)
		setLocalPosition(slot2, {
			x = 0,
			y = 0
		})
		slot0_1:UpdateHpbar()
	end)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)

	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1.layer, {
		pbList = {
			slot0_1.downBG,
			slot0_1.attributes[1],
			slot0_1.attributes[2],
			slot0_1.attributes[3],
			slot0_1.top,
			slot0_1.AdditionBuffTF,
			slot0_1.EquipmentBuffTF
		}
	})
end

slot0_0.setPlayerInfo = function(slot0, slot1)
	slot0.resPanel:ActionInvoke("setPlayer", slot1)
	setActive(slot0.resPanel._tf, nowWorld():IsSystemOpen(WorldConst.SystemResource))
end

slot0_0.getCurrentFleet = function(slot0)
	return nowWorld():GetFleet()
end

slot0_0.GetCurrentAttachment = function(slot0)
	slot1 = nowWorld():GetActiveMap()
	slot2 = slot1:GetFleet()

	return slot1:GetCell(slot2.row, slot2.column):GetAliveAttachment(), slot1.config.difficulty
end

slot0_0.GetEnemyLevel = function(slot0, slot1)
	if slot1.difficulty == ys.Battle.BattleConst.Difficulty.WORLD then
		return WorldConst.WorldLevelCorrect(nowWorld():GetActiveMap().config.expedition_level, slot1.type)
	else
		return slot1.level
	end
end

slot0_0.UpdateHpbar = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot8, slot11, slot9_1, slot10_1
	slot1 = slot0_1:GetCurrentAttachment()
	slot2 = slot0_1:GetDungeonBossData(slot1).bossData.hpBarNum
	slot3 = slot1:GetHP()
	slot3 = slot3 or 10000
	slot4 = math.ceil(slot2 * slot3 / 10000)

	setSlider(slot0_1.hpbar, 0, slot2, slot4)

	slot9_1 = slot4

	setText(slot0_1.hpbar:Find("hpcur"), string.format("%d", slot9_1))
	setText(slot0_1.hpbar:Find("hpamount"), slot2)

	slot5 = slot0_1.hpbar:Find("hp/mask")

	if slot0_1.hpeffectmat then
		slot0_1.hpeffectmat:SetFloat("_Mask", slot3 / 100)

		slot6 = slot0_1.hpbar:Find("hp").rect
		slot5.localScale = Vector3(slot6.width * slot1_0, slot6.height * slot1_0, 1)
		slot5.localPosition = Vector3.zero
		slot9_1 = setLocalScale
		slot10_1 = slot0_1.hpbar:Find("xuetiao01")

		slot9_1(slot10_1, {
			x = math.clamp(Screen.width / Screen.height, 1.7777777777777777, 2) / 1.7777777777777777
		})
	end

	slot6 = slot0_1.hpbar:Find("rewards")
	slot8 = pg.world_expedition_data[slot1:GetBattleStageId()]
	slot9_1 = slot8 and slot8.phase_drop

	setActive(slot6, slot9_1 and #slot9_1 > 0)

	slot10_1 = slot3

	if slot1:IsPeriodEnemy() then
		slot10_1 = math.min(slot10_1, nowWorld():GetHistoryLowestHP(slot1.id))
	end

	UIItemList.StaticAlign(slot6, slot6:GetChild(0), slot9_1 and #slot9_1 or 0, function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot9_1[slot1 + 1]
		slot4 = slot3[1] / 10000
		slot2.anchorMin = Vector2(slot4, 0.5)
		slot2.anchorMax = Vector2(slot4, 0.5)

		setAnchoredPosition(slot2, {
			x = 0
		})
		slot0_1._loader:GetImageSprite("ui/worldbossinformationui_atlas", slot10_1 <= slot3[1] and "reward_empty" or "reward", slot2, false)
	end)

	slot11 = slot0_1.hpbar:Find("kedu")

	setLocalScale(slot11, {
		x = slot0_1.hpbar.rect.width / slot11.rect.width
	})
end

slot0_0.GetDungeonBossData = function(slot0, slot1)
	local slot2, slot5_1
	assert(slot1, "Attachment is null")

	slot2 = slot1.config.dungeon_id
	slot5_1 = nil

	_.any(slot0:GetDungeonFile(slot2).stages[1].waves, function (slot0)
		if not slot0.spawn then
			return
		end

		return _.any(slot0.spawn, function (slot0)
			if slot0.bossData then
				slot5_1 = slot0

				return true
			end
		end)
	end)
	assert(slot5_1, "Cant Find Boss Data in Dungeon: " .. (slot2 or "NIL"))

	return slot5_1
end

slot0_0.GetDungeonFile = function(slot0, slot1)
	if slot0.dungeonDict[slot1] then
		return slot0.dungeonDict[slot1]
	end

	slot2 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(slot1)
	slot0.dungeonDict[slot1] = slot2

	return slot2
end

slot3_0 = 212
slot4_0 = 40
slot5_0 = "fe2222"
slot6_0 = "92fc63"
slot7_0 = 70

slot0_0.updateStageView = function(slot0_1)
	local slot2, slot3, slot10, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot27, slot29, slot31, slot32, slot33, slot34, slot35, slot36, slot37, slot38, slot39, slot40, slot1_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot28_1
	slot1_1, slot2 = slot0_1:GetCurrentAttachment()
	slot3 = slot1_1:GetBattleStageId()
	slot4_1 = pg.expedition_data_template[slot3]
	slot5_1 = pg.world_expedition_data[slot3]

	assert(slot4_1, "expedition_data_template not exist: " .. slot3)

	slot6_1 = {}

	for slot10, slot11 in ipairs(slot5_1.award_display_world) do
		if slot2 == slot11[1] then
			slot6_1 = slot11[2]
		end
	end

	slot7_1 = 0

	slot8_1 = function()
		local slot4, slot5
		for slot3 = 1, #slot0_1.dropitems do
			slot4 = slot0_1.dropitems[slot3]:Find("item_tpl")
			slot5 = slot6_1[slot3 + slot7_1]

			setActive(slot4, slot5 ~= nil)

			if slot5 then
				local slot6_2
				slot6_2 = {
					type = slot5[1],
					id = slot5[2]
				}

				updateDrop(slot4, slot6_2)
				onButton(slot0_1, slot4, function ()
					slot0_1:emit(slot0_0.ON_DROP, slot6_2)
				end, SFX_PANEL)
			end
		end

		setActive(slot0_1.dropleft, slot7_1 > 0)
		setActive(slot0_1.dropright, #slot6_1 - slot7_1 > #slot0_1.dropitems)
	end

	onButton(slot0_1, slot0_1.dropright, function ()
		slot7_1 = slot7_1 + 1

		slot8_1()
	end)
	onButton(slot0_1, slot0_1.dropleft, function ()
		slot7_1 = slot7_1 - 1

		slot8_1()
	end)
	slot8_1()
	setActive(slot0_1.awardBtn, slot5_1.phase_drop_display and #slot5_1.phase_drop_display > 0)

	slot9_1 = slot1_1:GetWeaknessBuffId()
	slot10 = pg.world_SLGbuff_data[slot9_1]

	setActive(slot0_1.weaknesstext, slot10 ~= nil)
	setActive(slot0_1.weaknessbg, slot10 ~= nil)

	if slot10 then
		setText(slot0_1.weaknesstext, i18n("word_weakness") .. ": " .. slot10.desc)
	end

	setAnchoredPosition(slot0_1.attributeRoot, {
		y = slot0_1.attributeRootAnchorY - (slot10 == nil and slot7_0 or 0)
	});
	(function ()
		local slot1_2
		slot1_2 = _.filter(table.mergeArray(slot1_1:GetBuffList(), nowWorld():GetActiveMap():GetBuffList(WorldMap.FactionEnemy, slot1_1)), function (slot0)
			return slot0.id ~= slot9_1
		end)

		UIItemList.StaticAlign(slot0_1.AdditionBuffContainer, slot0_1.AdditionBuffContainer:GetChild(0), #slot1_2, function (slot0, slot1, slot2)
			local slot3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot1_2[slot1 + 1]

			setActive(slot2, slot3)

			if slot3 then
				slot0_1._loader:GetImageSprite("world/buff/" .. slot3.config.icon, "", slot2:Find("icon"), false)
				setText(slot2:Find("desc"), slot3.config.desc)
			end
		end)
	end)();
	(function ()
		local slot0, slot1_2
		slot0 = slot5_1.special_buff_display

		if not slot0 or #slot0 == 0 then
			slot0 = nil
		end

		setActive(slot0_1.EquipmentBuffTF, slot0)
		setActive(slot0_1.switchBuffBtn, slot0)

		if not slot0 then
			return
		end

		slot1_2 = _.map(slot0, function (slot0)
			assert("world_SLGbuff_data Missing ID: " .. (slot0 or "NIL"))

			return pg.world_SLGbuff_data[slot0]
		end)

		UIItemList.StaticAlign(slot0_1.EquipmentBuffContainer, slot0_1.EquipmentBuffContainer:GetChild(0), #slot1_2, function (slot0, slot1, slot2)
			local slot3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot1_2[slot1 + 1]

			setActive(slot2, slot3)

			if slot3 then
				slot0_1._loader:GetImageSprite("world/buff/" .. slot3.icon, "", slot2:Find("icon"), false)
				setText(slot2:Find("desc"), slot3.desc)
			end
		end)
	end)()
	Canvas.ForceUpdateCanvases()

	slot17 = slot0_1.buffListTF.sizeDelta
	slot17.y = math.max(slot0_1.AdditionBuffTF.rect.height, slot0_1.EquipmentBuffTF.rect.height) + 50
	slot0_1.buffListTF.sizeDelta = slot17

	slot0_1:UpdateHpbar()

	slot18 = ys.Battle.BattleFormulas
	slot19 = nowWorld()
	slot20 = slot19:GetWorldMapDifficultyBuffLevel()
	slot21 = {
		slot20[1] * (1 + slot5_1.expedition_sairenvalueA / 10000),
		slot20[2] * (1 + slot5_1.expedition_sairenvalueB / 10000),
		slot20[3] * (1 + slot5_1.expedition_sairenvalueC / 10000)
	}
	slot22 = slot19:GetWorldMapBuffLevel()
	slot23, slot24, slot25 = slot18.WorldMapRewardAttrEnhance(slot21, FleetMapRewaloaderrds)
	slot27 = {
		slot23,
		slot24,
		1 - slot18.WorldMapRewardHealingRate(slot21, slot22)
	}

	for slot31 = 1, #slot0_1.attributes do
		local slot32_1, slot35_1, slot36_1
		slot32_1 = slot0_1.attributes[slot31]

		setText(slot32_1:Find("digit"), string.format("%d", slot21[slot31]))

		slot33 = slot31 == 3 and 1 - slot27[slot31]

		setText(slot32_1:Find("desc"), i18n("world_mapbuff_attrtxt_" .. slot31) .. string.format(" %d%%", (slot33 or slot27[slot31] + 1) * 100))

		slot34 = GetOrAddComponent(slot32_1, typeof(UILongPressTrigger))

		slot34.onPressed:RemoveAllListeners()
		slot34.onReleased:RemoveAllListeners()

		slot35_1, slot36_1 = nil

		slot34.onPressed:AddListener(function ()
			slot35_1 = go(slot32_1:Find("extra")).activeSelf

			setActive(slot32_1:Find("extra"), true)

			slot36_1 = Time.realtimeSinceStartup
		end)
		slot34.onReleased:AddListener(function ()
			if not slot36_1 or Time.realtimeSinceStartup - slot36_1 < 0.3 then
				setActive(slot32_1:Find("extra"), not slot35_1)
			else
				setActive(slot32_1:Find("extra"), false)
			end
		end)
		setText(slot32_1:Find("extra/enemy"), slot21[slot31])
		setText(slot32_1:Find("extra/ally"), slot22[slot31])
		setText(slot32_1:Find("extra/result"), string.format("%d%%", slot27[slot31] * 100))
		setTextColor(slot32_1:Find("extra/result"), slot27[slot31] > 0 and slot0_1.TransformColor(slot5_0) or slot0_1.TransformColor(slot6_0))
		setText(slot32_1:Find("extra/result/arrow"), slot27[slot31] == 0 and "" or slot27[slot31] > 0 and "↑" or "↓")

		if slot27[slot31] ~= 0 then
			setTextColor(slot32_1:Find("extra/result/arrow"), slot27[slot31] > 0 and slot0_1.TransformColor(slot5_0) or slot0_1.TransformColor(slot6_0))
		end

		slot37 = slot32_1:Find("extra/allybar")
		slot38 = slot32_1:Find("extra/enemybar")
		slot39 = math.clamp(1 + slot27[slot31], 0.75, 3)
		slot40 = slot32_1:Find("extra").rect.width
		slot38.sizeDelta = Vector2(slot39 * slot40 / (slot39 + 1) + slot2_0 * 0.5, slot38.sizeDelta.y)
		slot37.sizeDelta = Vector2(1 * slot40 / (slot39 + 1) + slot2_0 * 0.5, slot37.sizeDelta.y)
	end

	slot28_1 = slot5_1.battle_character
	slot29 = slot28_1
	slot28_1 = slot29 and #slot29 > 0
	slot29 = slot28_1 and slot29 or "world_boss_0"
	slot0_1.bg:GetComponent(typeof(Image)).enabled = true

	setImageSprite(slot0_1.bg, LoadSprite("commonbg/" .. slot29, slot29));
	(function ()
		local slot0, slot1, slot3
		slot0 = slot4_1.name
		slot0_1.bossnameText.text = slot0
		slot1 = false

		if slot0_1.bossnameText.transform.rect.width < slot0_1.bossnameText.preferredWidth then
			slot0_1.bossnameText.text = string.gsub(slot0, "「.-」", "\n%1")
			slot1 = true
		end

		setAnchoredPosition(slot0_1.bossNameBanner, {
			y = slot1 and -18 or 0
		})
		setText(slot0_1.bosslevel, i18n("world_level_prefix", slot0_1:GetEnemyLevel(slot4_1) or 1))
		setActive(slot0_1.bosslogos[1], slot28_1)
		setActive(slot0_1.bosslogos[2], not slot28_1)
		setActive(slot0_1.saomiaoxian, not slot28_1)

		slot3 = ys.Battle.BattleDataFunction.GetMonsterTmpDataFromID(slot0_1:GetDungeonBossData(slot1_1).monsterTemplateID)

		slot0_1._loader:GetImageSprite("shiptype", ShipType.Type2BattlePrint(slot3.type), slot0_1.bossTypeIcon, true)
		setText(slot0_1.bossArmorText, ArmorType.Type2Name(slot3.armor_type))
	end)()

	slot31 = ys.Battle.BattleAttr.IsWorldMapRewardAttrWarning(slot21, slot22)

	setActive(slot0_1.dangerMark, slot31)

	if slot31 then
		slot32 = setAnchoredPosition
		slot33 = slot0_1.dangerMark
		slot34 = {}
		slot35 = slot28_1 and slot4_0
		slot34.x = slot35 or slot3_0

		slot32(slot33, slot34)
	end

	if not slot28_1 then
		slot32 = slot4_1.icon_type

		if slot32 == 1 then
			slot0_1._loader:GetImageSprite("enemies/" .. slot4_1.icon, "", slot0_1.bosssprite)
		elseif slot32 == 2 then
			slot33 = slot0_1.bosssprite
			slot33:GetComponent(typeof(Image)).enabled = false
			slot33 = slot0_1._loader

			slot33:RemoveInst(slot0_1.bosssprite)

			slot33 = slot0_1._loader
			slot36 = slot0_1._loader

			slot33:RegisterInst(slot0_1.bosssprite, slot36:GetSpine(slot4_1.icon, function (slot0)
				local slot1
				slot1 = slot5_1.battle_spine_size * 0.01

				slot0:SetLocalScale(Vector3(slot1, slot1, 1))
				slot0:SetAnchoredPosition(Vector3.New(0, -150, 0))
				slot0:SetAction(ChapterConst.ShipIdleAction, 0)

				slot0:GetSkeletonGraphic().raycastTarget = false

				slot0:SetParent(slot0_1.bosssprite)
			end))
		end
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.awardPanel and slot0.awardPanel:isShowing() then
		slot0.awardPanel:Hide()

		return
	end

	triggerButton(slot0.backBtn)
end

slot0_0.willExit = function(slot0)
	slot0:DestroyAwardPanel()

	slot4 = slot0._tf

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.layer, slot4)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0.resPanel:Destroy()

	slot0.resPanel = nil

	for slot4, slot5 in pairs(slot0.dungeonDict) do
		ys.Battle.BattleDataFunction.ClearDungeonCfg(slot4)
	end

	table.clear(slot0.dungeonDict)
end

slot0_0.GetAwardPanel = function(slot0)
	slot0.awardPanel = slot0.awardPanel or WorldBossHPAwardPanel.New(slot0._tf, slot0.event, slot0.contextData)

	slot0.awardPanel:Load()

	return slot0.awardPanel
end

slot0_0.DestroyAwardPanel = function(slot0)
	if not slot0.awardPanel then
		return
	end

	slot0.awardPanel:Destroy()

	slot0.awardPanel = nil
end

slot0_0.TransformColor = function(slot0)
	return Color.New(tonumber(string.sub(slot0, 1, 2), 16) / 255, tonumber(string.sub(slot0, 3, 4), 16) / 255, tonumber(string.sub(slot0, 5, 6), 16) / 255)
end

return slot0_0
