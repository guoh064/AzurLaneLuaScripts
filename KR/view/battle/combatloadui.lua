local slot0_0
slot0_0 = class("CombatLoadUI", import("..base.BaseUI"))
slot0_0._loadObs = nil
slot0_0.LOADING_ANIMA_DISTANCE = 1820

slot0_0.getUIName = function(slot0)
	return "CombatLoadUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7
	slot1 = slot0.contextData
	slot2 = {}
	slot3, slot4 = nil

	if slot1.system == SYSTEM_BOSS_RUSH_COLLABRATE then
		slot3 = AppreciatePicConst.TYPE_GALLERY
		slot4 = "bg/star_level_bg_211"
	else
		slot5 = AppreciatePicConst.getRandomLoadingPic()

		if slot5 then
			slot3 = slot5.type
			slot4 = slot5.path
		else
			slot3 = AppreciatePicConst.TYPE_GALLERY
			slot4 = "loadingbg/login"
		end
	end

	if slot4 then
		table.insert(slot2, slot4)
	end

	slot4 = HXSet.HxPath(slot4)
	slot1._combatLoadPicData = {
		type = slot3,
		path = slot4
	}
	slot0._preloadPicType = slot3
	slot0._preloadPicPath = slot4
	slot5, slot6, slot7 = CombatLoadUI.GetTotalResourceList(slot1)

	if slot5 and #slot5 > 0 then
		for slot11, slot12 in ipairs(slot5) do
			table.insert(slot2, string.lower(slot12))
		end
	end

	return table.insertto(slot2, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.contextData
	slot2 = slot2 and slot0_1.contextData._combatLoadPicData
	slot0_1._preloadPicType = slot2 and slot2.type or nil
	slot0_1._preloadPicPath = slot2 and slot2.path or nil
	slot0_1._preloadPicSprite = nil
	slot0_1._preloadBgFitMode = PlayerPrefs.GetInt("bgFitMode", 0)

	if slot0_1._preloadPicPath then
		LoadSpriteAsync(slot0_1._preloadPicPath, function (slot0)
			slot0_1._preloadPicSprite = slot0

			slot1_1()
		end)
	else
		slot1_1()
	end
end

slot0_0.init = function(slot0_1)
	local slot1, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot1 = slot0_1._tf:Find("loading")
	slot0_1._loadingProgress = slot1:Find("loading_bar"):GetComponent(typeof(Slider))
	slot0_1._loadingProgress.value = 0
	slot0_1._loadingText = slot1:Find("loading_label/percent"):GetComponent(typeof(Text))
	slot0_1._loadingAnima = slot1:Find("loading_anima")
	slot0_1._loadingAnimaPosY = slot0_1._loadingAnima.anchoredPosition.y
	slot0_1._finishAnima = slot1:Find("done_anima")

	SetActive(slot0_1._loadingAnima, true)
	SetActive(slot0_1._finishAnima, false)
	slot0_1._finishAnima:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
		slot0_1:emit(CombatLoadMediator.FINISH, slot0_1._loadObs)
	end)

	slot3_1 = slot0_1._tf:Find("GalleryEnv")
	slot4_1 = slot0_1._tf:Find("GalleryFit")
	slot5_1 = slot0_1._preloadBgFitMode
	slot5_1 = slot5_1 or PlayerPrefs.GetInt("bgFitMode", 0)
	slot0_1.bg = slot5_1 == 1 and slot4_1 or slot3_1
	slot6_1 = slot0_1._tf:Find("Manga")
	slot0_1.mangaPicImg = slot0_1._tf:Find("Manga/Pic")

	slot7 = function(slot0)
		SetActive(slot3_1, slot5_1 ~= 1)
		SetActive(slot4_1, slot5_1 == 1)
		SetActive(slot6_1, false)
		setImageSprite(slot0_1.bg, slot0 or LoadSprite("loadingbg/login"))
	end

	if slot0_1._preloadPicType == AppreciatePicConst.TYPE_MANGA and slot0_1._preloadPicSprite then
		SetActive(slot3_1, false)
		SetActive(slot4_1, false)
		SetActive(slot6_1, true)
		setImageSprite(slot0_1.mangaPicImg, slot0_1._preloadPicSprite)
	else
		slot7(slot0_1._preloadPicSprite)
	end

	slot0_1._tipsText = slot1:Find("tipsText"):GetComponent(typeof(Text))
end

slot0_0.didEnter = function(slot0)
	slot0:Preload()
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.Preload = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot6_1
	PoolMgr.GetInstance():DestroyAllSprite()

	slot0_1._loadObs = {}

	ys.Battle.BattleFXPool.GetInstance():Init()

	slot1 = ys.Battle.BattleResourceManager.GetInstance()

	slot1:Init()

	slot2 = getProxy(BayProxy)
	slot3, slot4 = slot0_0.GetTotalResourceList(slot0_1.contextData)

	for slot8, slot9 in ipairs(slot3) do
		slot1:AddPreloadResource(slot9)
	end

	for slot8, slot9 in ipairs(slot4) do
		slot1:AddPreloadCV(slot9)
	end

	if slot0_1.contextData.system == SYSTEM_DEBUG and BATTLE_DEBUG_CUSTOM_WEAPON then
		for slot8, slot9 in pairs(ys.Battle.BattleUnitDetailView.BulletForger) do
			pg.TipsMgr.GetInstance():ShowTips("触发自定义子弹替换>>>" .. slot8 .. "<<<，检查是否测试需要，否则联系程序")

			pg.bullet_template[slot8] = slot9
		end

		for slot8, slot9 in pairs(ys.Battle.BattleUnitDetailView.BarrageForger) do
			pg.TipsMgr.GetInstance():ShowTips("触发自定义弹幕替换>>>" .. slot8 .. "<<<，检查是否测试需要，否则联系程序")

			pg.barrage_template[slot8] = slot9
		end

		for slot8, slot9 in pairs(ys.Battle.BattleUnitDetailView.AircraftForger) do
			pg.TipsMgr.GetInstance():ShowTips("触发自定义飞机替换>>>" .. slot8 .. "<<<，检查是否测试需要，否则联系程序")

			pg.aircraft_template[slot8] = slot9
		end

		for slot8, slot9 in pairs(ys.Battle.BattleUnitDetailView.WeaponForger) do
			pg.TipsMgr.GetInstance():ShowTips("触发自定义武器替换>>>" .. slot8 .. "<<<，检查是否测试需要，否则联系程序")

			pg.weapon_property[slot8] = slot9

			for slot15, slot16 in ipairs(slot1.GetWeaponResource(slot8)) do
				slot1:AddPreloadResource(slot16)
			end
		end
	end

	if BATTLE_DEBUG and BATTLE_FREE_SUBMARINE then
		slot5 = {}
		slot7 = getProxy(FleetProxy):getFleetById(11)

		for slot12, slot13 in ipairs(slot7:getTeamByName(TeamType.Submarine)) do
			table.insert(slot5, slot2:getShipById(slot13))
		end

		slot9, slot10 = slot1.GetPlayerShipResource(slot5, slot0_1.contextData.system)

		for slot14, slot15 in ipairs(slot9) do
			slot1:AddPreloadResource(slot15)
		end

		for slot14, slot15 in ipairs(slot10) do
			slot1:AddPreloadCV(slot15)
		end

		slot0_0.addCommanderBuffRes(slot7:buildBattleBuffList())
	end

	slot6_1 = 0
	slot8 = pg.UIMgr.GetInstance()

	setActive(slot8:GetMainCamera(), true)

	slot6_1 = slot1:StartPreload(function ()
		SetActive(slot0_1._loadingAnima, false)
		SetActive(slot0_1._finishAnima, true)

		slot0_1._finishAnima:GetComponent("Animator").enabled = true
	end, function (slot0)
		local slot1
		slot1 = nil
		slot1 = slot6_1 == 0 and 0 or slot0 / slot6_1
		slot0_1._loadingProgress.value = slot1
		slot0_1._loadingText.text = string.format("%.2f", slot1 * 100) .. "%"
		slot0_1._loadingAnima.anchoredPosition = Vector2(slot1 * slot0_0.LOADING_ANIMA_DISTANCE, slot0_1._loadingAnimaPosY)
	end)
	slot0_1._tipsText.text = pg.server_language[math.random(#pg.server_language)].content
end

slot0_0.GetTotalResourceList = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot1 = {}
	slot2 = {}
	slot3 = {}
	slot4 = ys.Battle.BattleGate.Gates[slot0.system]

	if slot4.GetPreloadList then
		slot5, slot6 = slot4.GetPreloadList(slot0)

		for slot10, slot11 in ipairs(slot5) do
			table.insert(slot1, slot11)
		end

		for slot10, slot11 in ipairs(slot6) do
			table.insert(slot2, slot11)
		end
	elseif slot0.mainFleetId then
		for slot10, slot11 in ipairs(getProxy(BayProxy):getShipsByFleet(getProxy(FleetProxy):getFleetById(slot0.mainFleetId))) do
			table.insert(slot3, slot11)
		end
	end

	if slot0.prefabFleet then
		slot5 = slot0.prefabFleet.main_unitList or {}
		slot6 = slot0.prefabFleet.vanguard_unitList or {}
		slot7 = slot0.prefabFleet.submarine_unitList or {}

		for slot11, slot12 in ipairs(slot5) do
			table.insert(slot3, slot0_0.generatePrefabShipData(slot12))
		end

		for slot11, slot12 in ipairs(slot6) do
			table.insert(slot3, slot0_0.generatePrefabShipData(slot12))
		end

		for slot11, slot12 in ipairs(slot7) do
			table.insert(slot3, slot0_0.generatePrefabShipData(slot12))
		end
	end

	slot5 = ys.Battle.BattleResourceManager.GetInstance()
	slot6, slot7 = slot5.GetPlayerShipResource(slot3, slot0.system)

	for slot11, slot12 in ipairs(slot6) do
		table.insert(slot1, slot12)
	end

	for slot11, slot12 in ipairs(slot7) do
		table.insert(slot2, slot12)
	end

	slot8 = pg.expedition_data_template[slot0.stageId].dungeon_id
	slot9, slot10 = slot5.GetStageResource(slot8)

	for slot14, slot15 in ipairs(slot9) do
		table.insert(slot1, slot15)
	end

	for slot14, slot15 in ipairs(slot5.GetCommonResource()) do
		table.insert(slot1, slot15)
	end

	for slot14, slot15 in ipairs(slot5.GetBuffResource()) do
		table.insert(slot1, slot15)
	end

	for slot14, slot15 in ipairs(slot10) do
		table.insert(slot2, slot15)
	end

	slot11 = pg.expedition_data_template[slot0.stageId]

	if slot0.system == SYSTEM_WORLD and slot11.difficulty == ys.Battle.BattleConst.Difficulty.WORLD then
		for slot17, slot18 in ipairs(slot5.GetMapResource(nowWorld():GetActiveMap().config.expedition_map_id)) do
			table.insert(slot1, slot18)
		end
	else
		for slot15, slot16 in ipairs(slot11.map_id) do
			for slot20, slot21 in ipairs(slot5.GetMapResource(slot16[1])) do
				table.insert(slot1, slot21)
			end
		end
	end

	if pg.battle_cost_template[slot0.system].global_buff_effected > 0 then
		for slot17, slot18 in ipairs(_.map(BuffHelper.GetBattleBuffs(), function (slot0)
			return slot0:getConfig("benefit_effect")
		end)) do
			for slot23, slot24 in ipairs(ys.Battle.BattleDataFunction.GetResFromBuff(tonumber(slot18), 1, {})) do
				table.insert(slot1, slot24)
			end
		end
	end

	return slot1, slot2, slot5.GetStageBGM(slot8)
end

slot0_0.generatePrefabShipData = function(slot0)
	local slot1, slot3, slot9
	slot1 = {
		configId = slot0.configId,
		equipments = {},
		skinId = slot0.skinId,
		buffs = slot0.skills
	}
	slot3 = math.max(#slot0.equipment, #ys.Battle.BattleDataFunction.GetPlayerShipTmpDataFromID(slot0.configId).default_equip_list)

	for slot7 = 1, slot3 do
		slot8 = slot1.equipments
		slot9 = slot0.equipment[slot7] and {
			configId = slot0.equipment[slot7]
		}
		slot8[slot7] = slot9 or false
	end

	slot1.getActiveEquipments = function(slot0)
		return slot0.equipments
	end

	return slot1
end

slot0_0.addCommanderBuffRes = function(slot0)
	local slot1
	slot1 = ys.Battle.BattleResourceManager.GetInstance()

	for slot5, slot6 in ipairs(slot0) do
		for slot11, slot12 in ipairs(slot1.GetCommanderResource(slot6)) do
			slot1:AddPreloadResource(slot12)
		end
	end
end

return slot0_0
