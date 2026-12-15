local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("GuildMissionBattleView")
slot1_0 = Vector3(40, -3, 40)
slot2_0 = 10
slot3_0 = 1028
slot4_0 = Vector3(80, -3, 40)

slot5_0 = function(slot0)
	local slot2
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(ys.Battle.BattleConst.FXContainerIndex) do
		slot8 = slot0[slot6]
		slot2[slot6] = Vector3(slot8[1], slot8[2], slot8[3])
	end

	slot1._FXOffset = slot2
	slot1._FXAttachPoint = GameObject()

	slot1.GetFXOffsets = function(slot0, slot1)
		return slot0._FXOffset[slot1 or 1]
	end

	slot1.GetAttachPoint = function(slot0)
		return slot0._FXAttachPoint
	end

	slot1.GetGO = function(slot0)
		return slot0._go
	end

	slot1.SetGo = function(slot0, slot1)
		assert(slot1)

		slot0._go = slot1
		slot2 = slot0._FXAttachPoint.transform

		slot2:SetParent(slot1.transform, false)

		slot2.localPosition = Vector3.zero
		slot2.localEulerAngles = Vector3(330, 0, 0)
	end

	slot1.GetSpecificFXScale = function(slot0)
		return {}
	end

	return slot1
end

slot0.Ctor = function(slot0, slot1)
	slot0.rawImage = slot1

	setActive(slot0.rawImage, false)

	slot0.seaCameraGO = GameObject.Find("BarrageCamera")
	slot0.seaCamera = slot0.seaCameraGO:GetComponent(typeof(Camera))
	slot2 = slot0.rawImage.texture

	slot2:Release()

	slot2.width = 1920
	slot2.height = 1080

	slot2:Create()

	slot0.seaCamera.targetTexture = slot2
	slot0.seaCamera.enabled = true
end

slot0.configUI = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1.nameTF = slot2
	slot0_1.healTF = slot1

	setActive(slot0_1.healTF, false)

	slot3 = slot0_1.healTF
	slot3 = slot3:GetComponent("DftAniEvent")

	slot3:SetEndEvent(function ()
		setActive(slot0_1.healTF, false)
		setText(slot0_1.healTF:Find("text"), "")
	end)
end

slot0.load = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot3_1
	ys.Battle.BattleVariable.Init(true)

	slot3_1 = ys.Battle.BattleResourceManager.GetInstance()

	slot3_1:Init()
	slot3_1:AddPreloadResource(slot3_1.GetMapResource(slot1_1))

	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOn()
	slot3_1:StartPreload(function ()
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.seaView = ys.Battle.BattleMap.New(slot1_1)

		setActive(slot0_1.rawImage, true)

		GameObject.Find("scenes").transform.position = Vector3(0, -26, 0)

		slot3_1:Clear()

		if slot2_1 then
			onNextTick(slot2_1)
		end
	end, nil)
end

slot0.LoadShip = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot5_1
	if not slot1_1 then
		slot4_1()

		return
	end

	if slot0_1.shipVO then
		slot4_1()

		return
	end

	slot0_1.unitList = {}
	slot0_1.bulletUnitList = {}
	slot0_1.shipVO = slot1_1
	slot0_1.equipSkinId = 0
	slot0_1.weaponIds = slot2

	ys.Battle.BattleFXPool.GetInstance():Init()

	slot0_1._cldSystem = ys.Battle.BattleCldSystem.New(slot0_1)
	slot5_1 = ys.Battle.BattleResourceManager.GetInstance()

	slot5_1:Init()
	slot5_1:AddPreloadResource(slot5_1.GetDisplayCommonResource())

	if slot0_1.equipSkinId > 0 then
		slot5_1:AddPreloadResource(slot5_1.GetEquipSkinPreviewRes(slot0_1.equipSkinId))
	end

	slot5_1:AddPreloadResource(slot5_1.GetCharacterPath(pg.enemy_data_statistics[slot2_0].prefab), false)
	slot5_1:AddPreloadResource(slot5_1.GetCharacterPath(pg.enemy_data_statistics[slot3_0].prefab), false)
	slot5_1:AddPreloadResource(slot5_1.GetShipResource(slot1_1.configId, slot1_1.skinId), false)

	if slot1_1:getShipType() ~= ShipType.WeiXiu then
		for slot11, slot12 in ipairs(slot2) do
			if slot12 ~= 0 then
				for slot17, slot18 in ipairs(ys.Battle.BattleDataFunction.GetWeaponDataFromID(slot12).weapon_id) do
					slot5_1:AddPreloadResource(slot5_1.GetWeaponResource(slot18))
				end
			end
		end
	end

	slot5_1:StartPreload(function ()
		local slot0_2
		slot0_2 = function(slot0_3)
			local slot1, slot2, slot4, slot5, slot7, slot13
			slot0_1.seaCharacter = slot0_3
			slot1 = slot1_1:getConfig("scale") / 50
			slot0_3.transform.localScale = Vector3(slot1 - 0.4, slot1, slot1)
			slot0_3.transform.localPosition = slot0_1:GetCharacterOffset()
			slot0_3.transform.localEulerAngles = Vector3(30, 0, 0)
			slot0_1.seaAnimator = slot0_3.transform:GetComponent("SpineAnim")
			slot0_1.characterAction = ys.Battle.BattleConst.ActionName.MOVE

			slot0_1.seaAnimator:SetAction(slot0_1.characterAction, 0, true)

			slot2 = cloneTplTo(slot0_1.nameTF, slot0_3)
			slot2.localPosition = Vector3(0, -0.35, -1)

			setText(slot2:Find("Text"), slot3_1)

			slot4 = slot5_0(pg.ship_skin_template[slot1_1.skinId].fx_container)

			slot4:SetGo(slot0_3)

			slot5 = ys.Battle.BattleFXPool.GetInstance()

			pg.EffectMgr.GetInstance():PlayBattleEffect(slot5:GetCharacterFX("movewave", slot4), Vector3(0, 0, 0), true)

			slot0_1.seaFXPool = slot5

			if slot1_1:getShipType() ~= ShipType.WeiXiu then
				slot0_1.boneList = {}

				for slot11, slot12 in pairs(pg.ship_skin_template[slot1_1.skinId].bound_bone) do
					slot13 = {}

					for slot17, slot18 in ipairs(slot12) do
						if type(slot18) == "table" then
							slot13[#slot13 + 1] = Vector3(slot18[1], slot18[2], slot18[3])
						else
							slot13[#slot13 + 1] = Vector3.zero
						end
					end

					slot0_1.boneList[slot11] = slot13[1]
				end
			end

			slot7 = LeanTween.value(slot0_3, -20, 0, 2)

			slot7:setOnUpdate(System.Action_float(function (slot0)
				slot0_3.transform.position = Vector3(slot0, slot0_3.transform.position.y, slot0_3.transform.position.z)
			end))
		end

		seriesAsync({
			function (slot0_3)
				local slot1, slot3
				slot1 = slot5_1
				slot3 = slot1_1

				slot1:InstCharacter(slot3:getPrefab(), function (slot0)
					slot0_2(slot0)
					slot0_3()
				end)
			end,
			function (slot0)
				slot0_1:CreateMonster(slot0)
			end,
			function (slot0)
				slot0_1:CreateItemBox(slot0)
			end
		}, function ()
			slot0_1.loaded = true

			pg.TimeMgr.GetInstance():ResumeBattleTimer()

			if slot1_1:getShipType() ~= ShipType.WeiXiu then
				slot0_1:onWeaponUpdate()
				slot0_1:SeaUpdate()
			end

			if slot4_1 then
				slot4_1()
			end
		end)
	end, nil)
end

slot0.StartMoveOtherShips = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = function(slot0_2, slot1)
		local slot2_2
		slot2_2 = slot0_2.transform.localPosition

		LeanTween.value(slot0_2, slot2_2.x, 80, math.random(5, 8)):setOnUpdate(System.Action_float(function (slot0)
			slot0_2.transform.localPosition = Vector3(slot0, slot2_2.y, slot2_2.z)
		end)):setOnComplete(System.Action(slot1)):setDelay(math.random(0, 5))
	end

	slot3 = {}

	for slot7, slot8_1 in ipairs(slot0.otherShipGos) do
		table.insert(slot3, function (slot0)
			slot2_1(slot8_1, slot0)
		end)
	end

	parallelAsync(slot3, slot1)
end

slot0.PlayOtherShipAnim = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	if not slot0_1.loaded then
		return
	end

	slot0_1.otherShipGos = {}
	slot3_1 = ys.Battle.BattleResourceManager.GetInstance()

	slot3_1:Init()
	slot3_1:AddPreloadResource(slot3_1.GetDisplayCommonResource())

	slot4_1 = function(slot0, slot1, slot2)
		local slot4, slot6, slot8
		slot4 = pg.ship_data_statistics[slot0.id].scale / 50
		slot2.transform.localScale = Vector3(slot4 - 0.4, slot4, slot4)
		slot2.transform.localPosition = Vector3(-20, 0, slot1)
		slot2.transform.localEulerAngles = Vector3(30, 0, 0)

		slot2.transform:GetComponent("SpineAnim"):SetAction(ys.Battle.BattleConst.ActionName.MOVE, 0, true)

		slot6 = cloneTplTo(slot0_1.nameTF, slot2)
		slot6.localPosition = Vector3(0, -0.35, -1)

		setText(slot6:Find("Text"), slot0.name)

		slot8 = slot5_0(pg.ship_skin_template[slot0.skin].fx_container)

		slot8:SetGo(slot2)
		pg.EffectMgr.GetInstance():PlayBattleEffect(ys.Battle.BattleFXPool.GetInstance():GetCharacterFX("movewave", slot8), Vector3(0, 0, 0), true)
		table.insert(slot0_1.otherShipGos, slot2)
	end

	slot5_1 = {}
	slot6_1 = {
		math.random(43, 48),
		math.random(49, 53)
	}

	for slot10_1, slot11_1 in ipairs(slot1) do
		slot3_1:AddPreloadResource(slot3_1.GetShipResource(slot11_1.id, slot11_1.skin), false)
		table.insert(slot5_1, function (slot0_2)
			local slot1, slot2
			slot1 = pg.ship_skin_template[slot11_1.skin]

			assert(slot1, slot11_1.skin)

			slot2 = slot3_1

			slot2:InstCharacter(slot1.prefab, function (slot0)
				slot4_1(slot11_1, slot6_1[slot10_1], slot0)
				slot0_2()
			end)
		end)
	end

	slot7_1 = function()
		for slot3, slot4 in ipairs(slot0_1.otherShipGos) do
			Destroy(slot4)
		end

		slot0_1.otherShipGos = nil

		slot2_1()
	end

	slot3_1:StartPreload(function ()
		seriesAsync(slot5_1, function ()
			slot0_1:StartMoveOtherShips(slot7_1)
		end)
	end, nil)
end

slot0.PlayAttackAnim = function(slot0_1)
	local slot1_1
	slot0_1.isFinish = nil

	slot1_1 = function()
		if not slot0_1.animTimer then
			return
		end

		slot0_1.animTimer:Stop()

		slot0_1.animTimer = nil
	end

	seriesAsync({
		function (slot0_2)
			local slot2_2
			slot1_1()
			slot0_1.seaEmenyAnimator:SetAction("move", 0, true)

			slot2_2 = slot0_1.seaEmeny.transform
			slot2_2.localPosition = slot1_0 + Vector3(40, 0, 0)

			setActive(slot0_1.seaEmeny, true)

			slot0_1.animTimer = Timer.New(function ()
				slot2_2.localPosition = Vector3.Lerp(slot2_2.localPosition, slot1_0, Time.deltaTime * 3)

				if Vector3.Distance(slot1_0, slot2_2.localPosition) <= 1 then
					slot0_2()
				end
			end, 0.033, -1)

			slot0_1.animTimer:Start()
		end,
		function (slot0)
			slot1_1()

			if slot0_1.shipVO:getShipType() ~= ShipType.WeiXiu then
				slot0_1:SeaFire()
			end

			slot0_1.animTimer = Timer.New(slot0, 3, 1)

			slot0_1.animTimer:Start()
		end,
		function (slot0_2)
			slot1_1()

			if not slot0_1.isFinish then
				slot0_1:HandleBulletHit(nil, slot0_1.unitList[1])
			end

			slot0_1.seaAnimator:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot0_1.seaAnimator:SetAction("move", 0, true)
					slot0_1.seaAnimator:SetActionCallBack(nil)
					slot0_2()
				end
			end)
			slot0_1.seaAnimator:SetAction("victory", 0, true)
		end
	})
end

slot0.PlayItemAnim = function(slot0_1)
	local slot1_1
	slot1_1 = function()
		if not slot0_1.animTimer then
			return
		end

		slot0_1.animTimer:Stop()

		slot0_1.animTimer = nil
	end

	slot1_1()
	seriesAsync({
		function (slot0_2)
			local slot1_2
			slot0_1.seaItemBoxAnimator:SetAction("move", 0, true)
			setActive(slot0_1.seaItemBox, true)

			slot1_2 = slot0_1.seaItemBox.transform
			slot1_2.localPosition = slot4_0
			slot0_1.animTimer = Timer.New(function ()
				slot1_2.localPosition = Vector3.Lerp(slot1_2.localPosition, slot1_0, Time.deltaTime * 3)

				if Vector3.Distance(slot1_0, slot1_2.localPosition) <= 1 then
					slot0_2()
				end
			end, 0.033, -1)

			slot0_1.animTimer:Start()
		end,
		function (slot0_2)
			slot1_1()
			slot0_1.seaAnimator:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot0_1.seaAnimator:SetAction("move", 0, true)
					slot0_1.seaAnimator:SetActionCallBack(nil)
					slot0_2()
				end
			end)
			slot0_1.seaAnimator:SetAction("victory", 0, true)
		end
	})
end

slot0.CreateMonster = function(slot0_1, slot1_1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = 1
	slot3_1 = ys.Battle.BattleDataFunction.CreateBattleUnitData(slot2, ys.Battle.BattleConst.UnitType.ENEMY_UNIT, -1, slot2_0, nil, {}, nil, nil, false, 1, 1, nil, nil, 1)

	slot3_1:SetPosition(slot1_0)
	slot3_1:ActiveCldBox()

	slot4_1 = slot0_1._cldSystem

	slot4_1:InitShipCld(slot3_1)

	slot4_1 = slot5_0(slot3_1:GetTemplate().fx_container)
	slot5 = ys.Battle.BattleResourceManager.GetInstance()

	slot5:InstCharacter(slot3_1:GetTemplate().prefab, function (slot0)
		local slot1
		slot4_1:SetGo(slot0)

		slot1 = slot3_1:GetTemplate().scale / 50
		slot0.transform.localScale = Vector3(slot1, slot1, slot1)
		slot0.transform.localPosition = slot1_0
		slot0.transform.localEulerAngles = Vector3(30, 0, 0)

		pg.EffectMgr.GetInstance():PlayBattleEffect(ys.Battle.BattleFXPool.GetInstance():GetCharacterFX(slot3_1:GetTemplate().wave_fx, slot4_1), Vector3(0, 0, 0), true)

		slot0_1.seaEmeny = slot0
		slot0_1.seaEmenyAnimator = slot0.transform:GetComponent("SpineAnim")

		setActive(slot0, false)
		slot1_1()
	end)

	slot0_1.unitList[slot2] = slot3_1
end

slot0.CreateItemBox = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = pg.enemy_data_statistics[slot3_0]
	slot3 = ys.Battle.BattleResourceManager.GetInstance()

	slot3:InstCharacter(slot2_1.prefab, function (slot0)
		local slot1
		slot1 = slot2_1.scale / 50
		slot0.transform.localScale = Vector3(slot1, slot1, slot1)
		slot0.transform.localPosition = slot4_0
		slot0.transform.localEulerAngles = Vector3(30, 0, 0)
		slot0_1.seaItemBox = slot0
		slot0_1.seaItemBoxAnimator = slot0.transform:GetComponent("SpineAnim")

		setActive(slot0, false)
		slot1_1()
	end)
end

slot0.playShipAnims = function(slot0_1)
	if slot0_1.loaded and slot0_1.seaAnimator then
		local slot1_1, slot2_1
		slot1_1 = {
			"attack",
			"victory",
			"dead"
		}

		slot2_1 = function(slot0)
			local slot1
			if slot0_1.seaAnimator then
				slot0_1.seaAnimator:SetActionCallBack(nil)
			end

			slot1 = slot0_1.seaAnimator

			slot1:SetAction(slot1_1[slot0], 0, false)

			slot1 = slot0_1.seaAnimator

			slot1:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot0_1.seaAnimator:SetActionCallBack(nil)
					slot0_1.seaAnimator:SetAction("stand", 0, false)
				end
			end)
		end

		if slot0_1.palyAnimTimer then
			slot0_1.palyAnimTimer:Stop()

			slot0_1.palyAnimTimer = nil
		end

		slot0_1.palyAnimTimer = Timer.New(function ()
			slot2_1(math.random(1, #slot1_1))
		end, 5, -1)

		slot0_1.palyAnimTimer:Start()
		slot0_1.palyAnimTimer.func()
	end
end

slot0.onWeaponUpdate = function(slot0_1)
	local slot1, slot2
	if slot0_1.loaded and slot0_1.weaponIds then
		if slot0_1.seaAnimator then
			slot0_1.seaAnimator:SetActionCallBack(nil)
		end

		slot1 = function()
			local slot0, slot1, slot5, slot6
			slot0 = pairs
			slot1 = slot0_1.weaponList or {}

			for slot3, slot4 in slot0(slot1) do
				slot5 = pairs
				slot6 = slot4.emitterList or {}

				for slot8, slot9 in slot5(slot6) do
					slot9:Destroy()
				end
			end

			slot0 = ipairs
			slot1 = slot0_1.bulletList or {}

			for slot3, slot4 in slot0(slot1) do
				Object.Destroy(slot4._go)
			end

			slot0 = pairs
			slot1 = slot0_1.aircraftList or {}

			for slot3, slot4 in slot0(slot1) do
				Object.Destroy(slot4.obj)
			end

			slot0_1.bulletList = {}
			slot0_1.aircraftList = {}
		end

		if #slot0_1.weaponIds == 0 and slot0_1.playRandomAnims then
			if slot0_1._fireTimer then
				slot0_1._fireTimer:Stop()
			end

			if slot0_1._delayTimer then
				slot0_1._delayTimer:Stop()
			end

			if slot0_1.shipVO:getShipType() ~= ShipType.WeiXiu then
				slot1()
			elseif slot0_1.buffTimer then
				pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1.buffTimer)

				slot0_1.buffTimer = nil
			end

			slot0_1:playShipAnims()
		elseif slot0_1.shipVO:getShipType() ~= ShipType.WeiXiu then
			slot1()
			slot0_1:MakeWeapon(slot0_1.weaponIds)
		else
			slot2 = slot0_1.weaponIds[1]

			if slot2 then
				slot0_1:MakeBuff(Equipment.getConfigData(slot2).skill_id[1])
			end
		end
	end
end

slot0.SeaFire = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = 1
	slot2_1 = nil

	slot2_1 = function()
		local slot2, slot0_2
		slot0_2 = slot0_1.weaponList[slot1_1]

		if slot0_2 then
			local slot1_2
			slot1_2 = function()
				local slot0, slot1
				slot0 = 1
				slot1 = 0

				for slot5, slot6 in ipairs(slot0_2.emitterList) do
					slot6:Ready()
				end

				for slot5, slot6 in ipairs(slot0_2.emitterList) do
					slot6:Fire(nil, slot0, slot1)
				end

				slot1_1 = slot1_1 + 1
			end

			if slot0_2.tmpData.action_index ~= "" then
				slot0_1.characterAction = slot0_2.tmpData.action_index
				slot2 = slot0_1.seaAnimator

				slot2:SetAction(slot0_1.characterAction, 0, false)

				slot2 = slot0_1.seaAnimator

				slot2:SetActionCallBack(function (slot0)
					if slot0 == "action" then
						slot1_2()
					end
				end)
			else
				slot1_2()
			end

			if slot0_2.tmpData.type == ys.Battle.BattleConst.EquipmentType.PREVIEW_ARICRAFT then
				slot0_1.timer = Timer.New(slot2_1, 1.5, 1)

				slot0_1.timer:Start()
			end

			return
		end

		if slot0_1.characterAction ~= ys.Battle.BattleConst.ActionName.MOVE then
			slot0_1.characterAction = ys.Battle.BattleConst.ActionName.MOVE

			slot0_1.seaAnimator:SetAction(slot0_1.characterAction, 0, true)

			slot1_1 = 1
		end
	end

	slot2_1()
end

slot0.MakeBuff = function(slot0_1, slot1)
	local slot2, slot4, slot6, slot5_1
	slot2 = getSkillConfig(slot1)
	slot4 = slot2.effect_list[1].arg_list.time
	slot5_1 = pg.skillCfg["skill_" .. slot2.effect_list[1].arg_list.skill_id]

	if slot0_1.buffTimer then
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1.buffTimer)

		slot0_1.buffTimer = nil
	end

	slot6 = pg.TimeMgr.GetInstance()
	slot0_1.buffTimer = slot6:AddBattleTimer("buffTimer", -1, slot4, function ()
		setActive(slot0_1.healTF, true)
		setText(slot0_1.healTF:Find("text"), slot5_1.effect_list[1].arg_list.number)
	end)
end

slot0.MakeWeapon = function(slot0, slot1)
	local slot2, slot3, slot15
	slot0.weaponList = {}
	slot0.bulletList = {}
	slot0.aircraftList = {}
	slot2 = 0
	slot3 = ys.Battle.BattleConst

	for slot7, slot8 in ipairs(slot1) do
		for slot13, slot14 in ipairs(Equipment.getConfigData(slot8).weapon_id) do
			if slot14 <= 0 then
				break
			end

			slot2 = slot2 + 1
			slot15 = ys.Battle.BattleDataFunction.GetWeaponPropertyDataFromID(slot14)

			if slot15.type == slot3.EquipmentType.MAIN_CANNON or slot15.type == slot3.EquipmentType.SUB_CANNON or slot15.type == slot3.EquipmentType.TORPEDO or slot15.type == slot3.EquipmentType.MANUAL_TORPEDO or slot15.type == slot3.EquipmentType.POINT_HIT_AND_LOCK then
				if type(slot15.barrage_ID) == "table" then
					slot0.weaponList[slot2] = {
						tmpData = slot15,
						emitterList = {}
					}

					for slot19, slot20 in ipairs(slot15.barrage_ID) do
						slot0.weaponList[slot2].emitterList[slot19] = slot0:createEmitterCannon(slot20, slot15.bullet_ID[slot19], slot15.spawn_bound)
					end
				end
			elseif slot15.type == slot3.EquipmentType.PREVIEW_ARICRAFT and type(slot15.barrage_ID) == "table" then
				slot0.weaponList[slot2] = {
					tmpData = slot15,
					emitterList = {}
				}

				for slot19, slot20 in ipairs(slot15.barrage_ID) do
					slot0.weaponList[slot2].emitterList[slot19] = slot0:createEmitterAir(slot20, slot15.bullet_ID[slot19], slot15.spawn_bound)
				end
			end
		end
	end
end

slot0.createEmitterCannon = function(slot0_1, slot1, slot2_1, slot3_1)
	return ys.Battle.BattleBulletEmitter.New(function (slot0, slot1, slot2, slot3, slot4)
		local slot5, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot13_2, slot14_2
		slot5 = ys.Battle.BattlePlayerUnit.New(1, ys.Battle.BattleConfig.FRIENDLY_CODE)

		slot5:SetSkinId(slot0_1.shipVO.skinId)
		slot5:SetTemplate(slot0_1.shipVO.configId, {
			speed = 0
		})

		slot9, slot10 = ys.Battle.BattleDataFunction.CreateBattleBulletData(slot2_1, slot2_1, slot5, nil, slot0_1:GetCharacterOffset() + Vector3(40, 0, 0))

		if slot10 then
			slot0_1._cldSystem:InitBulletCld(slot9)
		end

		slot9:SetOffsetPriority(slot3)
		slot9:SetShiftInfo(slot0, slot1)
		slot9:SetRotateInfo(nil, 0, slot2)

		if slot0_1.equipSkinId > 0 then
			local slot11_2
			slot11_2 = pg.equip_skin_template[slot0_1.equipSkinId]
			slot12, slot13, slot14, slot15 = ys.Battle.BattleDataFunction.GetEquipSkin(slot0_1.equipSkinId)
			slot16 = slot9:GetType()
			slot17 = ys.Battle.BattleConst.BulletType
			slot18 = nil

			if slot16 == slot17.CANNON or slot16 == slot17.BOMB then
				if _.any({
					EquipType.CannonQuZhu,
					EquipType.CannonQingXun,
					EquipType.CannonZhongXun,
					EquipType.CannonZhanlie,
					EquipType.CannonZhongXun2
				}, function (slot0)
					return table.contains(slot11_2.equip_type, slot0)
				end) then
					slot9:SetModleID(slot12)
				elseif slot13 and #slot13 > 0 then
					slot9:SetModleID(slot13)
				elseif slot15 and #slot15 > 0 then
					slot9:SetModleID(slot15)
				end
			elseif slot16 == slot17.TORPEDO then
				if table.contains(slot11_2.equip_type, EquipType.Torpedo) then
					slot9:SetModleID(slot12)
				elseif slot14 and #slot14 > 0 then
					slot9:SetModleID(slot14)
				end
			end
		end

		slot11 = slot9:GetType()
		slot12 = ys.Battle.BattleConst.BulletType
		slot13_2 = nil
		slot13_2 = (slot11 ~= slot12.CANNON or ys.Battle.BattleCannonBullet.New()) and (slot11 ~= slot12.BOMB or ys.Battle.BattleBombBullet.New()) and (slot11 ~= slot12.TORPEDO or ys.Battle.BattleTorpedoBullet.New()) and ys.Battle.BattleBullet.New()

		slot13_2:SetBulletData(slot9)
		table.insert(slot0_1.bulletUnitList, slot9)

		slot14_2 = function(slot0)
			slot13_2:SetGO(slot0)
			slot13_2:AddRotateScript()

			if tf(slot0).parent then
				tf(slot0).parent = nil
			end

			slot13_2:SetSpawn(slot0_1:GetCharacterOffset() + (slot0_1.boneList[slot3_1] or Vector3.zero))

			if slot0_1.bulletList then
				table.insert(slot0_1.bulletList, slot13_2)
			end
		end

		ys.Battle.BattleResourceManager.GetInstance():InstBullet(slot13_2:GetModleID(), function (slot0)
			slot14_2(slot0)
		end)
	end, function ()
	end, slot1)
end

slot0.createEmitterAir = function(slot0_1, slot1, slot2_1, slot3)
	return ys.Battle.BattleBulletEmitter.New(function (slot0_2, slot1_2, slot2, slot3, slot4)
		local slot7, slot10, slot11, slot5_2, slot6_2, slot8_2, slot9_2
		slot5_2 = {
			id = slot2_1
		}
		slot6_2 = pg.aircraft_template[slot2_1]
		slot5_2.tmpData = slot6_2
		slot7 = math.deg2Rad * slot2
		slot8_2 = Vector3(math.cos(slot7), 0, math.sin(slot7))

		slot9_2 = function(slot0)
			local slot1, slot2
			slot1 = slot0_1:GetCharacterOffset()
			slot2 = slot1 + Vector3(slot6_2.position_offset[1] + slot0_2, slot6_2.position_offset[2], slot6_2.position_offset[3] + slot1_2)
			slot0.transform.localPosition = slot2
			slot0.transform.localScale = Vector3(0.1, 0.1, 0.1)
			slot5_2.obj = slot0
			slot5_2.tf = slot0.transform
			slot5_2.pos = slot2
			slot5_2.baseVelocity = ys.Battle.BattleFormulas.ConvertAircraftSpeed(slot5_2.tmpData.speed)
			slot5_2.speed = slot8_2 * slot5_2.baseVelocity
			slot5_2.speedZ = (math.random() - 0.5) * 0.5
			slot5_2.targetZ = slot1.z

			if slot0_1.aircraftList then
				table.insert(slot0_1.aircraftList, slot5_2)
			end
		end

		slot10 = slot6_2.model_ID

		if slot0_1.equipSkinId > 0 and table.contains(pg.equip_skin_template[slot0_1.equipSkinId].equip_type, ({
			EquipType.FighterAircraft,
			EquipType.TorpedoAircraft,
			EquipType.BomberAircraft
		})[slot6_2.type]) then
			slot10 = ys.Battle.BattleDataFunction.GetEquipSkin(slot0_1.equipSkinId)
		end

		slot11 = ys.Battle.BattleResourceManager.GetInstance()

		slot11:InstAirCharacter(slot10, function (slot0)
			slot9_2(slot0)
		end)
	end, function ()
	end, slot1)
end

slot0.RemoveBullet = function(slot0, slot1, slot2)
	local slot3, slot4
	table.remove(slot0.bulletUnitList, slot1)

	slot3 = slot0.bulletList[slot1]

	Object.Destroy(slot3._go)
	table.remove(slot0.bulletList, slot1)

	if slot2 then
		slot4 = slot3:GetMissFXID()

		if slot4 and slot4 ~= "" then
			slot5, slot6 = slot0.seaFXPool:GetFX(slot4)

			pg.EffectMgr.GetInstance():PlayBattleEffect(slot5, slot3:GetPosition() + slot6, true)
		end
	end
end

slot0.SeaUpdate = function(slot0_1)
	local slot9, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	if not slot0_1.bulletList then
		return
	end

	slot1_1 = 0
	slot2_1 = -20
	slot3_1 = 60
	slot4_1 = 0
	slot5_1 = 60
	slot6_1 = ys.Battle.BattleConfig
	slot7_1 = ys.Battle.BattleConst
	slot9 = pg.TimeMgr.GetInstance()

	slot9:AddBattleTimer("barrageUpdateTimer", -1, 0.033, function ()
		local slot4, slot5, slot6, slot7
		for slot3 = #slot0_1.bulletUnitList, 1, -1 do
			slot0_1._cldSystem:UpdateBulletCld(slot0_1.bulletUnitList[slot3])
		end

		for slot3 = #slot0_1.bulletList, 1, -1 do
			slot4 = slot0_1.bulletList[slot3]
			slot5 = slot4._bulletData:GetSpeed()()
			slot6 = slot4:GetPosition()

			if slot3_1 < slot6.x and slot5.x > 0 or slot6.z < slot4_1 and slot5.z < 0 then
				slot0_1:RemoveBullet(slot3, false)
			elseif slot6.x < slot2_1 and slot5.x < 0 and slot4:GetType() ~= slot7_1.BulletType.BOMB then
				slot0_1:RemoveBullet(slot3, false)
			else
				slot4._bulletData:Update(pg.TimeMgr.GetInstance():GetCombatTime())
				slot4:Update(slot1_1)

				if slot5_1 < slot6.z and slot5.z > 0 or slot4._bulletData:IsOutRange(slot1_1) then
					slot0_1:RemoveBullet(slot3, true)
				end
			end
		end

		for slot3, slot4 in ipairs(slot0_1.aircraftList) do
			slot5 = slot4.pos + slot4.speed

			if slot5.y < slot6_1.AircraftHeight + 5 then
				slot4.speed.y = math.max(0.4, 1 - slot5.y / slot6_1.AircraftHeight)
				slot6 = math.min(1, slot5.y / slot6_1.AircraftHeight)
				slot4.tf.localScale = Vector3(slot6, slot6, slot6)
			end

			slot4.speed.z = slot4.baseVelocity * slot4.speedZ
			slot6 = slot4.targetZ - slot5.z

			if slot4.baseVelocity < slot6 then
				slot4.speed.z = slot4.baseVelocity * 0.5
			elseif slot6 < -slot4.baseVelocity then
				slot4.speed.z = -slot4.baseVelocity * 0.5
			else
				slot7 = slot0_1:GetCharacterOffset()
				slot4.targetZ = slot7.z + slot7.z * (math.random() - 0.5) * 0.6
			end

			if slot3_1 < slot5.x or slot5.x < slot2_1 then
				Object.Destroy(slot4.obj)
				table.remove(slot0_1.aircraftList, slot3)
			else
				slot4.tf.localPosition = slot5
				slot4.pos = slot5
			end
		end

		slot1_1 = slot1_1 + 1
	end)
end

slot0.GetCharacterOffset = function(slot0)
	return Vector3(0, -3, 40)
end

slot0.GetTotalBounds = function(slot0)
	slot1 = {
		-70,
		20,
		90,
		70
	}

	return slot1[2] + slot1[4], slot1[2], slot1[1], slot1[1] + slot1[3]
end

slot0.HandleShipCrashDecelerate = function(slot0)
end

slot0.HandleShipCrashDecelerate = function(slot0)
end

slot0.HandleShipCrashDamageList = function(slot0)
end

slot0.HandleBulletHit = function(slot0, slot1, slot2)
	for slot6 = #slot0.bulletUnitList, 1, -1 do
		if slot0.bulletUnitList[slot6] == slot1 then
			slot0:RemoveBullet(slot6, true)
		end
	end

	if not slot0.isFinish then
		slot0.isFinish = true

		setActive(slot0.seaEmeny, false)

		slot3, slot4 = ys.Battle.BattleFXPool.GetInstance():GetFX("Bomb")

		pg.EffectMgr.GetInstance():PlayBattleEffect(slot3, slot4:Add(slot2:GetPosition()), true)
	end
end

slot0.HandleWallHitByBullet = function(slot0)
end

slot0.GetUnitList = function(slot0)
	return slot0.unitList
end

slot0.GetAircraftList = function(slot0)
	return {}
end

slot0.GetBulletList = function(slot0)
	return slot0.bulletUnitList
end

slot0.GetAOEList = function(slot0)
	return {}
end

slot0.GetFriendlyCode = function(slot0)
	return 1
end

slot0.GetFoeCode = function(slot0)
	return -1
end

slot0.clear = function(slot0)
	if slot0.animTimer then
		slot0.animTimer:Stop()

		slot0.animTimer = nil
	end

	if slot0._cldSystem then
		slot0._cldSystem:Dispose()
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	pg.TimeMgr.GetInstance():RemoveAllBattleTimer()

	if slot0.seaCharacter then
		Destroy(slot0.seaCharacter)

		slot0.seaCharacter = nil
	end

	if slot0.otherShipGos then
		for slot4, slot5 in ipairs(slot0.otherShipGos) do
			Destroy(slot5)
		end

		slot0.otherShipGos = nil
	end

	if slot0.aircraftList then
		for slot4, slot5 in ipairs(slot0.aircraftList) do
			Destroy(slot5.obj)
		end

		slot0.aircraftList = nil
	end

	if slot0.seaView then
		slot0.seaView:Dispose()

		slot0.seaView = nil
	end

	if slot0.weaponList then
		for slot4, slot5 in ipairs(slot0.weaponList) do
			for slot9, slot10 in ipairs(slot5.emitterList) do
				slot10:Destroy()
			end
		end

		slot0.weaponList = nil
	end

	if slot0.bulletList then
		for slot4, slot5 in ipairs(slot0.bulletList) do
			Destroy(slot5._go)
		end

		slot0.bulletList = nil
	end

	if slot0.seaFXPool then
		slot0.seaFXPool:Clear()

		slot0.seaFXPool = nil
	end

	if slot0.seaEmeny then
		Destroy(slot0.seaEmeny)

		slot0.seaEmeny = nil
	end

	if slot0.seaItemBox then
		Destroy(slot0.seaItemBox)

		slot0.seaItemBox = nil
	end

	if slot0.seaFXContainersPool then
		slot0.seaFXContainersPool:Clear()

		slot0.seaFXContainersPool = nil
	end

	ys.Battle.BattleResourceManager.GetInstance():Clear()

	slot0.seaCamera.enabled = false
	slot0.seaCameraGO = nil
	slot0.seaCamera = nil
	slot0.loaded = false

	if slot0.palyAnimTimer then
		slot0.palyAnimTimer:Stop()

		slot0.palyAnimTimer = nil
	end
end

return slot0
