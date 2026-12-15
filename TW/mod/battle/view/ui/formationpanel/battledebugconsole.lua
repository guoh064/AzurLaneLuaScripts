local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleConfig
slot0_0.Battle.BattleDebugConsole = class("BattleDebugConsole")
slot0_0.Battle.BattleDebugConsole.__name = "BattleDebugConsole"
slot3_0 = slot0_0.Battle.BattleDebugConsole
slot3_0.ProxyUpdateNormal = slot0_0.Battle.BattleDataProxy.Update
slot3_0.ProxyUpdateAutoComponentNormal = slot0_0.Battle.BattleDataProxy.UpdateAutoComponent
slot3_0.UPDATE_PLAYER_WEAPON = "updatePlayerWeapon"
slot3_0.UPDATE_MONSTER_WEAPON = "updateMonsterWeapon"
slot3_0.UPDATE_MONSTER_AI = "updateMonsterAI"

slot3_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1
	slot0._state = slot2
	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)

	slot0:initComponent()

	if slot0._dataProxy:GetInitData().battleType == SYSTEM_DEBUG or slot0._dataProxy:GetInitData().battleType == SYSTEM_CARDPUZZLE then
		slot0:initData()
		slot0:initDebug()
	else
		SetActive(slot0._debug, false)
	end
end

slot3_0.initDebug = function(slot0_1)
	slot0_1._randomEngage = slot0_1._debug:Find("spawn_enemy")

	onButton(nil, slot0_1._randomEngage, function ()
		slot0_1:spawnEnemy(slot0_1._monsterArray[math.random(#slot0_1._monsterArray)], 15, 25, 25, 65)
	end, SFX_PANEL)

	slot0_1._summon = slot0_1._debug:Find("summon_enemy")
	slot0_1._summonID = slot0_1._debug:Find("model_id"):GetComponent("InputField")
	slot0_1._minX = slot0_1._debug:Find("x_min"):GetComponent("InputField")
	slot0_1._manX = slot0_1._debug:Find("x_max"):GetComponent("InputField")
	slot0_1._minZ = slot0_1._debug:Find("z_min"):GetComponent("InputField")
	slot0_1._manZ = slot0_1._debug:Find("z_max"):GetComponent("InputField")

	onButton(nil, slot0_1._summon, function ()
		slot0_1:spawnEnemy(tonumber(slot0_1._summonID.text), tonumber(slot0_1._minX.text), tonumber(slot0_1._manX.text), tonumber(slot0_1._minZ.text), tonumber(slot0_1._manZ.text))
	end, SFX_PANEL)

	slot0_1._killAllEnemy = slot0_1._debug:Find("clear_enemy")

	onButton(nil, slot0_1._killAllEnemy, function ()
		slot0_1._dataProxy:KillAllEnemy()
	end, SFX_PANEL)

	slot0_1._summonStrike = slot0_1._debug:Find("spawn_strike")
	slot0_1._summonStrikeID = slot0_1._debug:Find("air_model_id"):GetComponent("InputField")
	slot0_1._summonStrikeTotal = slot0_1._debug:Find("total"):GetComponent("InputField")
	slot0_1._summonStrikeSingular = slot0_1._debug:Find("once"):GetComponent("InputField")
	slot0_1._summonStrikeInterval = slot0_1._debug:Find("interval"):GetComponent("InputField")

	onButton(nil, slot0_1._summonStrike, function ()
		slot0_1:spawnStrike(tonumber(slot0_1._summonStrikeID.text), tonumber(slot0_1._summonStrikeTotal.text), tonumber(slot0_1._summonStrikeSingular.text), tonumber(slot0_1._summonStrikeInterval.text))
	end, SFX_PANEL)

	slot0_1._killAllStrike = slot0_1._debug:Find("clear_strike")

	onButton(nil, slot0_1._killAllStrike, function ()
		slot0_1._dataProxy:KillAllAirStrike()
	end, SFX_PANEL)

	slot0_1._blockCld = slot0_1._debug:Find("all_cld")
	slot0_1._blockPlayerWeapon = slot0_1._debug:Find("player_weapon")
	slot0_1._blockMonsterWeapon = slot0_1._debug:Find("monster_weapon")
	slot0_1._blockMonsterAI = slot0_1._debug:Find("monster_motion")

	onToggle(nil, slot0_1._blockCld, function (slot0)
		if slot0 then
			slot0_1._dataProxy.Update = slot3_0.ProxyUpdateNormal
		else
			slot0_1._dataProxy.Update = slot0_1._dataProxy.__debug__BlockCldUpdate__
		end
	end, SFX_PANEL)
	onToggle(nil, slot0_1._blockPlayerWeapon, function (slot0)
		if slot0 then
			slot0_1._autoComponentFuncList.updatePlayerWeapon = slot0_1._updatePlayerWeapon
		else
			slot0_1._autoComponentFuncList.updatePlayerWeapon = nil
		end
	end, SFX_PANEL)
	onToggle(nil, slot0_1._blockMonsterWeapon, function (slot0)
		if slot0 then
			slot0_1._autoComponentFuncList.updateMonsterWeapon = slot0_1._updateMonsterWeapon
		else
			slot0_1._autoComponentFuncList.updateMonsterWeapon = nil
		end
	end, SFX_PANEL)
	onToggle(nil, slot0_1._blockMonsterAI, function (slot0)
		if slot0 then
			slot0_1._autoComponentFuncList.updateMonsterAI = slot0_1._updateMonsterAI
		else
			slot0_1._autoComponentFuncList.updateMonsterAI = nil
		end
	end, SFX_PANEL)

	slot0_1._setDungeonLevel = slot0_1._debug:Find("dungeon_level")
	slot0_1._dungeonLevel = slot0_1._debug:Find("level_input"):GetComponent("InputField")

	onButton(nil, slot0_1._setDungeonLevel, function ()
		slot0_1._dataProxy:SetDungeonLevel(tonumber(slot0_1._dungeonLevel.text))
	end, SFX_PANEL)

	slot0_1._clsBullet = slot0_1._debug:Find("cls_bullet")

	onButton(nil, slot0_1._clsBullet, function ()
		slot0_1._dataProxy:CLSBullet(slot2_0.FRIENDLY_CODE)
		slot0_1._dataProxy:CLSBullet(slot2_0.FOE_CODE)
	end, SFX_PANEL)
end

slot3_0.initData = function(slot0_1)
	slot0_1._fleetList = slot0_1._dataProxy:GetFleetList()
	slot0_1._freeShipList = slot0_1._dataProxy:GetFreeShipList()
	slot0_1._monsterArray = {}

	for slot4, slot5 in ipairs(pg.enemy_data_statistics.all) do
		if type(slot5) == "number" and slot5 <= 10000000 then
			table.insert(slot0_1._monsterArray, slot5)
		end
	end

	slot0_1._updatePlayerWeapon = function(slot0)
		for slot4, slot5 in pairs(slot0_1._fleetList) do
			slot5:UpdateAutoComponent(slot0)
		end
	end

	slot0_1._updateMonsterWeapon = function(slot0)
		for slot4, slot5 in pairs(slot0_1._freeShipList) do
			slot5:UpdateWeapon(slot0)
		end
	end

	slot0_1._updateMonsterAI = function(slot0)
		for slot4, slot5 in pairs(slot0_1._dataProxy._teamList) do
			if slot5:IsFatalDamage() then
				slot0_1._dataProxy:KillNPCTeam(slot4)
			else
				slot5:UpdateMotion()
			end
		end
	end

	slot0_1._autoComponentFuncList = {
		updatePlayerWeapon = slot0_1._updatePlayerWeapon,
		updateMonsterWeapon = slot0_1._updateMonsterWeapon,
		updateMonsterAI = slot0_1._updateMonsterAI
	}

	slot0_1._dataProxy.UpdateAutoComponent = function(slot0, slot1)
		for slot5, slot6 in pairs(slot0_1._autoComponentFuncList) do
			slot6(slot1)
		end
	end
end

slot3_0.initComponent = function(slot0_1)
	slot0_1._base = slot0_1._go:Find("bg")
	slot0_1._common = slot0_1._base:Find("common")
	slot0_1._debug = slot0_1._base:Find("debug")
	slot0_1._exitBtn = slot0_1._common:Find("close")

	onButton(nil, slot0_1._exitBtn, function ()
		slot0_1:SetActive(false)
	end, SFX_PANEL)

	slot0_1._activeReference = slot0_1._common:Find("reference_switch")

	onButton(nil, slot0_1._activeReference, function ()
		slot0_1:activeReference()
	end, SFX_PANEL)

	slot0_1._lockCommonDMG = slot0_1._common:Find("common_damage")
	slot0_1._lockS2MDMG = slot0_1._common:Find("ship2main_damage")
	slot0_1._lockA2MDMG = slot0_1._common:Find("aircraft2main_damage")
	slot0_1._lockCrushDMG = slot0_1._common:Find("crush_damage")

	onToggle(nil, slot0_1._lockCommonDMG, function (slot0)
		slot0_1._dataProxy:SetupCalculateDamage(slot0 and slot0_0.Battle.BattleFormulas.CalcDamageLock or nil)
	end, SFX_PANEL)
	onToggle(nil, slot0_1._lockS2MDMG, function (slot0)
		slot0_1._dataProxy:SetupDamageKamikazeAir(slot0 and slot0_0.Battle.BattleFormulas.CalcDamageLockA2M or nil)
	end, SFX_PANEL)
	onToggle(nil, slot0_1._lockA2MDMG, function (slot0)
		slot0_1._dataProxy:SetupDamageKamikazeShip(slot0 and slot0_0.Battle.BattleFormulas.CalcDamageLockS2M or nil)
	end, SFX_PANEL)
	onToggle(nil, slot0_1._lockCrushDMG, function (slot0)
		slot0_1._dataProxy:SetupDamageCrush(slot0 and slot0_0.Battle.BattleFormulas.CalcDamageLockCrush or nil)
	end, SFX_PANEL)

	slot0_1._triggerWave = slot0_1._common:Find("wave_trigger")
	slot0_1._waveIndex = slot0_1._common:Find("wave_input"):GetComponent("InputField")

	if slot0_1._dataProxy:GetInitData().battleType ~= SYSTEM_SCENARIO and slot0_1._dataProxy:GetInitData().battleType ~= SYSTEM_ROUTINE and slot0_1._dataProxy:GetInitData().battleType ~= SYSTEM_ACT_BOSS then
		SetActive(slot0_1._triggerWave, false)
		SetActive(slot0_1._waveIndex, false)
	else
		onButton(nil, slot0_1._triggerWave, function ()
			slot0_1:forceTrigger(tonumber(slot0_1._waveIndex.text))
		end)
	end

	slot0_1._triggerWeather = slot0_1._common:Find("weather_trigger")
	slot0_1._weatherInput = slot0_1._common:Find("weather_input"):GetComponent("InputField")

	onButton(nil, slot0_1._triggerWeather, function ()
		slot0_1._dataProxy:AddWeather(tonumber(slot0_1._weatherInput.text))
	end)

	slot0_1._antiSubDetailRange = slot0_1._common:Find("anti_sub_detail")

	onButton(nil, slot0_1._antiSubDetailRange, function ()
		slot0_1._state:GetMediatorByName("BattleSceneMediator"):InitDetailAntiSubArea()
	end)

	slot0_1._instantReload = slot0_1._common:Find("instant_reload")

	onButton(nil, slot0_1._instantReload, function ()
		local slot0, slot1
		slot0 = slot0_1._dataProxy._fleetList[1]

		slot1 = function(slot0)
			for slot5, slot6 in ipairs(slot0:GetWeaponList()) do
				slot6:QuickCoolDown()
			end
		end

		slot1(slot0:GetChargeWeaponVO())
		slot1(slot0:GetTorpedoWeaponVO())
		slot1(slot0:GetAirAssistVO())
	end)

	slot0_1._white = slot0_1._base:Find("white_button")

	onButton(nil, slot0_1._white, function ()
		slot0_1._dataProxy._fleetList[1]._scoutList[1]:UpdateHP(-20, {})
	end, SFX_PANEL)
	SetActive(slot0_1._white, true)
end

slot3_0.SetActive = function(slot0, slot1)
	SetActive(slot0._go, slot1)
end

slot3_0.spawnEnemy = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0._dataProxy:SpawnMonster({
		monsterTemplateID = slot1,
		corrdinate = {
			math.random(slot2, slot3),
			0,
			math.random(slot4, slot5)
		},
		delay = 0,
		moveCast = true,
		score = 0,
		buffList = {
			8001
		}
	}, 1, slot1_0.UnitType.ENEMY_UNIT, slot2_0.FOE_CODE)
end

slot3_0.spawnStrike = function(slot0, slot1, slot2, slot3, slot4)
	slot0._dataProxy:SpawnAirFighter({
		templateID = slot1,
		weaponID = {},
		attr = {},
		totalNumber = slot2,
		onceNumber = slot3,
		formation = 10006,
		delay = 0,
		interval = 0.1,
		score = 0
	})
end

slot3_0.activeReference = function(slot0_1)
	local slot1_1
	slot0_1._state:ActiveReference()

	slot1_1 = slot0_1._state:GetMediatorByName(slot0_0.Battle.BattleReferenceBoxMediator.__name)
	slot1_1 = slot1_1 or slot0_1._state:AddMediator(slot0_0.Battle.BattleReferenceBoxMediator.New())

	pg.TipsMgr.GetInstance():ShowTips("┏━━━━━━━━━━━━━━━━━━━┓")
	pg.TipsMgr.GetInstance():ShowTips("┃ヽ(•̀ω•́ )ゝ战斗调试模块初始化成功！(ง •̀_•́)ง┃")
	pg.TipsMgr.GetInstance():ShowTips("┗━━━━━━━━━━━━━━━━━━━┛")

	slot0_1._activeReference.transform:GetComponent("Button").enabled = false
	slot0_1._activeReference:Find("text"):GetComponent(typeof(Text)).text = "(ﾉ･ω･)ﾉﾞ"
	slot0_1._referenceConsole = slot0_1._common:Find("reference_btns")

	SetActive(slot0_1._referenceConsole, true)

	slot0_1._speedUp = slot0_1._referenceConsole:Find("speed_up")
	slot0_1._speedDown = slot0_1._referenceConsole:Find("speed_down")
	slot0_1._speedLevel = slot0_1._referenceConsole:Find("speed")

	onButton(nil, slot0_1._speedUp, function ()
		local slot0
		slot0 = slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE

		if slot0 < 1 then
			slot0_0.Battle.BattleControllerCommand.removeSpeed(2)
		elseif slot0 >= 1 then
			slot0_0.Battle.BattleControllerCommand.addSpeed(2)
		end

		slot0_1._speedLevel:GetComponent(typeof(Text)).text = slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE

		slot0_1._state:ScaleTimer()
	end, SFX_PANEL)
	onButton(nil, slot0_1._speedDown, function ()
		local slot0
		slot0 = slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE

		if slot0 > 1 then
			slot0_0.Battle.BattleControllerCommand.removeSpeed(0.5)
		elseif slot0 <= 1 then
			slot0_0.Battle.BattleControllerCommand.addSpeed(0.5)
		end

		slot0_1._speedLevel:GetComponent(typeof(Text)).text = slot0_0.Battle.BattleConfig.BASIC_TIME_SCALE

		slot0_1._state:ScaleTimer()
	end, SFX_PANEL)

	slot0_1._shipBox = slot0_1._referenceConsole:Find("ship_box")
	slot0_1._bulletBox = slot0_1._referenceConsole:Find("bullet_box")
	slot0_1._pp = slot0_1._referenceConsole:Find("property_panel")

	onToggle(nil, slot0_1._shipBox, function (slot0)
		slot1_1:ActiveUnitBoxes(slot0)
	end, SFX_PANEL)
	onToggle(nil, slot0_1._bulletBox, function (slot0)
		slot1_1:ActiveBulletBoxes(slot0)
	end, SFX_PANEL)
	onToggle(nil, slot0_1._pp, function (slot0)
		slot1_1:ActiveUnitDetail(slot0)
	end, SFX_PANEL)
end

slot3_0.forceTrigger = function(slot0, slot1)
	local slot3
	slot3 = slot0._state:GetCommandByName("BattleSingleDungeonCommand")._waveUpdater._waveInfoList[slot1]

	if slot3 == nil then
		pg.TipsMgr.GetInstance():ShowTips("查无次波")
	elseif slot3:GetState() ~= slot3.STATE_DEACTIVE then
		pg.TipsMgr.GetInstance():ShowTips("该触发器已经触发")
	else
		slot3:DoWave()
	end
end
