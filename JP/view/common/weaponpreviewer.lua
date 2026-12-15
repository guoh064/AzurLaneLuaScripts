local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("WeaponPreviewer")
slot1_0 = Vector3(0, 1, 40)
slot2_0 = Vector3(40, 1, 40)
slot3_0 = Vector3(30, 0, 0)
slot4_0 = Vector3(0.1, 0.1, 0.1)
slot5_0 = Vector3(330, 0, 0)

slot0.Ctor = function(slot0, slot1)
	slot0.rawImage = slot1

	setActive(slot0.rawImage, false)

	slot0.seaCameraGO = GameObject.Find("BarrageCamera")
	slot0.seaCamera = slot0.seaCameraGO:GetComponent(typeof(Camera))
	slot0.seaCamera.targetTexture = slot0.rawImage.texture
	slot0.seaCamera.enabled = true
	slot0.displayFireFX = true
	slot0.displayHitFX = false
end

slot0.configUI = function(slot0_1, slot1)
	local slot2
	slot0_1.healTF = slot1

	setActive(slot0_1.healTF, false)

	slot2 = slot0_1.healTF
	slot2 = slot2:GetComponent("DftAniEvent")

	slot2:SetEndEvent(function ()
		setActive(slot0_1.healTF, false)
		setText(slot0_1.healTF:Find("text"), "")
	end)
end

slot0.setDisplayWeapon = function(slot0, slot1, slot2, slot3)
	slot0.weaponIds = slot1
	slot0.equipSkinId = slot2 or 0

	slot0:onWeaponUpdate()
end

slot0.SetFXMode = function(slot0, slot1, slot2)
	slot0.displayFireFX = slot1
	slot0.displayHitFX = slot2
end

slot0.load = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot5_1
	assert(not slot0_1.loading and not slot0_1.loaded, "load function can be called only once.")

	slot0_1.loading = true
	slot0_1.shipVO = slot2_1

	ys.Battle.BattleVariable.Init(true)
	ys.Battle.BattleFXPool.GetInstance():Init()

	slot5_1 = ys.Battle.BattleResourceManager.GetInstance()

	slot5_1:Init()
	slot5_1:AddPreloadResource(slot5_1.GetMapResource(slot1_1))
	slot5_1:AddPreloadResource(slot5_1.GetDisplayCommonResource())

	if slot0_1.equipSkinId > 0 then
		slot5_1:AddPreloadResource(slot5_1.GetEquipSkinPreviewRes(slot0_1.equipSkinId))
	end

	slot5_1:AddPreloadResource(slot5_1.GetShipResource(slot2_1.configId, slot2_1.skinId), false)

	if slot2_1:getShipType() ~= ShipType.WeiXiu then
		for slot9, slot10 in ipairs(slot3) do
			if slot10 ~= 0 then
				for slot15, slot16 in ipairs(ys.Battle.BattleDataFunction.GetWeaponDataFromID(slot10).weapon_id) do
					slot5_1:AddPreloadResource(slot5_1.GetWeaponResource(slot16))
				end
			end
		end
	end

	slot5_1:StartPreload(function ()
		local slot0_2
		slot0_1.seaView = ys.Battle.BattleMap.New(slot1_1)

		slot0_2 = function(slot0)
			local slot1, slot2, slot3, slot5, slot6, slot7, slot9, slot12, slot16
			slot0_1.loading = false
			slot0_1.loaded = true

			pg.UIMgr.GetInstance():LoadingOff()

			slot0_1.seaCharacter = slot0
			slot1 = slot2_1:getConfig("scale") / 50
			slot2 = slot0.transform
			slot2.localScale = Vector3(slot1, slot1, slot1)
			slot2.localPosition = slot1_0
			slot2.localEulerAngles = slot3_0
			slot0_1.seaAnimator = slot2:GetComponent("SpineAnim")
			slot0_1.skeletonAnimation = slot2:GetComponent("SkeletonAnimation")
			slot0_1.characterAction = ys.Battle.BattleConst.ActionName.MOVE

			slot0_1:setSeaAction(slot0_1.characterAction, 0, true)

			slot0_1.seaFXList = {}
			slot0_1._FXAttachPoint = GameObject()
			slot3 = slot0_1._FXAttachPoint.transform

			slot3:SetParent(slot2, false)

			slot3.localPosition = Vector3.zero
			slot3.localEulerAngles = slot5_0
			slot5 = pg.ship_skin_template[slot2_1.skinId].fx_container
			slot6 = {}

			for slot10, slot11 in ipairs(ys.Battle.BattleConst.FXContainerIndex) do
				slot12 = slot5[slot10]
				slot6[slot10] = Vector3(slot12[1], slot12[2], slot12[3])
			end

			slot0_1._FXOffset = slot6

			if slot0_1.equipSkinId > 0 then
				slot0_1:attachOrbit()
			end

			slot7 = ys.Battle.BattleFXPool.GetInstance()

			pg.EffectMgr.GetInstance():PlayBattleEffect(slot7:GetCharacterFX("movewave", slot0_1), Vector3.zero, true)

			slot0_1.seaFXPool = slot7

			if slot2_1:getShipType() ~= ShipType.WeiXiu then
				slot0_1.boneList = {}
				slot9 = slot2.localToWorldMatrix

				for slot14, slot15 in pairs(pg.ship_skin_template[slot2_1.skinId].bound_bone) do
					slot16 = {}

					for slot20, slot21 in ipairs(slot15) do
						if type(slot21) == "table" then
							slot16[#slot16 + 1] = Vector3(slot21[1], slot21[2], slot21[3])
						else
							slot16[#slot16 + 1] = Vector3.zero
						end
					end

					slot0_1.boneList[slot14] = slot9:MultiplyPoint3x4(slot16[1])
				end

				slot0_1:SeaUpdate()
			end

			setActive(slot0_1.rawImage, true)
			pg.TimeMgr.GetInstance():ResumeBattleTimer()
			slot0_1:onWeaponUpdate()
			slot4_1()
		end

		slot5_1:InstCharacter(slot2_1:getPrefab(), function (slot0)
			slot0_2(slot0)
		end)
	end, nil)
	pg.UIMgr.GetInstance():LoadingOn()
end

slot0.attachOrbit = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = pg.equip_skin_template[slot0_1.equipSkinId]

	if slot1_1.orbit_combat ~= "" then
		slot0_1.orbitList = {}
		slot3 = ResourceMgr.Inst

		slot3:getAssetAsync(ys.Battle.BattleResourceManager.GetOrbitPath(slot1_1.orbit_combat), "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			local slot1, slot3, slot4, slot5
			if slot0_1.seaCharacter then
				slot1 = Object.Instantiate(slot0)

				table.insert(slot0_1.orbitList, slot1)

				slot3 = slot1_1.orbit_combat_bound[2]
				slot1.transform.localPosition = Vector3(slot3[1], slot3[2], slot3[3])
				slot4 = SpineAnim.AddFollower(slot1_1.orbit_combat_bound[1], slot0_1.seaCharacter.transform, slot1.transform):GetComponent("Spine.Unity.BoneFollower")

				if slot1_1.orbit_rotate then
					slot4.followBoneRotation = true
					slot5 = slot1.transform.localEulerAngles
					slot1.transform.localEulerAngles = Vector3(slot5.x, slot5.y, slot5.z - 90)
				else
					slot4.followBoneRotation = false
				end
			end
		end), true, true)
	end
end

slot0.setSeaAction = function(slot0, slot1, slot2, slot3)
	if slot0.seaAnimator then
		slot0.seaAnimator:SetAction(SpineAnimUtil.GetCharAnimDirect(slot0.skeletonAnimation, 1, slot1), 0, slot3)
	end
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

			slot1 = slot0_1

			slot1:setSeaAction(slot1_1[slot0], 0, false)

			slot1 = slot0_1.seaAnimator

			slot1:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot0_1.seaAnimator:SetActionCallBack(nil)
					slot0_1:setSeaAction("stand", 0, false)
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
	local slot1, slot2, slot3, slot4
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
			slot0_1.UpdateHandlers = {}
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
			slot0_1:SeaFire()
		else
			slot2 = slot0_1.weaponIds[1]

			if slot2 then
				slot4 = slot2
				slot3 = Equipment.getConfigData(slot4).skill_id[1]

				slot0_1:MakeBuff(slot3 and slot3[1])
			end
		end
	end
end

slot0.SeaFire = function(slot0_1)
	local slot3, slot4, slot1_1
	slot1_1 = 1

	if slot0_1._fireTimer then
		slot0_1._delayTimer:Stop()
		slot0_1._fireTimer:Stop()
		slot0_1._fireTimer:Start()
	else
		slot3 = pg.TimeMgr.GetInstance()
		slot0_1._fireTimer = slot3:AddBattleTimer("barrageFireTimer", -1, 1.5, function ()
			local slot2, slot0_2
			slot0_2 = slot0_1.weaponList[slot1_1]

			if slot0_2 then
				local slot1_2
				slot1_2 = function()
					local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8
					slot0 = 1
					slot1 = 0

					for slot5, slot6 in ipairs(slot0_2.emitterList) do
						slot6:Ready()
					end

					for slot5, slot6 in ipairs(slot0_2.emitterList) do
						slot6:Fire(nil, slot0, slot1)
					end

					slot2 = slot0_2.tmpData.fire_fx

					if slot0_1.equipSkinId > 0 then
						slot3, slot4, slot5, slot6, slot7, slot8 = ys.Battle.BattleDataFunction.GetEquipSkin(slot0_1.equipSkinId)

						if slot7 ~= "" then
							slot2 = slot7
						end
					end

					if slot2 and slot2 ~= "" and slot0_1.displayFireFX then
						slot3 = slot0_1.seaFXPool

						slot3:GetCharacterFX(slot2, slot0_1, true, function ()
						end)
					end

					slot1_1 = slot1_1 + 1
				end

				if slot0_2.tmpData.action_index ~= "" then
					slot0_1.characterAction = slot0_2.tmpData.action_index
					slot2 = slot0_1

					slot2:setSeaAction(slot0_1.characterAction, 0, false)

					slot2 = slot0_1.seaAnimator

					slot2:SetActionCallBack(function (slot0)
						if slot0 == "action" then
							slot1_2()
						end
					end)
				else
					slot1_2()
				end

				return
			end

			if slot0_1.characterAction ~= ys.Battle.BattleConst.ActionName.MOVE then
				slot0_1.characterAction = ys.Battle.BattleConst.ActionName.MOVE

				slot0_1:setSeaAction(slot0_1.characterAction, 0, true)

				slot1_1 = 1

				slot0_1._fireTimer:Pause()
				slot0_1._delayTimer:Start()
			end
		end)
		slot4 = pg.TimeMgr.GetInstance()
		slot0_1._delayTimer = slot4:AddBattleTimer("", -1, 3, function ()
			slot0_1._delayTimer:Stop()
			slot0_1._fireTimer:Resume()
		end, nil, true)
	end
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

slot0.getEmitterHost = function(slot0)
	if not slot0._emitterHost then
		slot0._emitterHost = ys.Battle.BattlePlayerUnit.New(1, ys.Battle.BattleConfig.FRIENDLY_CODE)

		slot0._emitterHost:SetSkinId(slot0.shipVO.skinId)
		slot0._emitterHost:SetTemplate(slot0.shipVO.configId, {
			speed = 0
		})
	end

	return slot0._emitterHost
end

slot0.createEmitterCannon = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = slot0_1:getEmitterHost()

	return ys.Battle.BattleBulletEmitter.New(function (slot0, slot1, slot2, slot3, slot4)
		local slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot6_2, slot9_2, slot10_2
		slot6_2 = ys.Battle.BattleDataFunction.CreateBattleBulletData(slot2_1, slot2_1, slot4_1, nil, slot2_0)

		slot6_2:SetOffsetPriority(slot3)
		slot6_2:SetShiftInfo(slot0, slot1)
		slot6_2:SetRotateInfo(nil, 0, slot2)

		if slot0_1.equipSkinId > 0 then
			local slot7_2
			slot7_2 = pg.equip_skin_template[slot0_1.equipSkinId]
			slot8, slot9, slot10, slot11, slot12, slot13 = ys.Battle.BattleDataFunction.GetEquipSkin(slot0_1.equipSkinId)
			slot14 = slot6_2:GetType()
			slot15 = ys.Battle.BattleConst.BulletType
			slot16 = nil

			if slot14 == slot15.CANNON or slot14 == slot15.BOMB then
				if _.any(EquipType.CannonEquipTypes, function (slot0)
					return table.contains(slot7_2.equip_type, slot0)
				end) then
					slot6_2:SetModleID(slot8)
				elseif slot9 and #slot9 > 0 then
					slot6_2:SetModleID(slot9, nil, slot13)
				elseif slot11 and #slot11 > 0 then
					slot6_2:SetModleID(slot11, nil, slot13)
				end
			elseif slot14 == slot15.TORPEDO then
				if table.contains(slot7_2.equip_type, EquipType.Torpedo) then
					slot6_2:SetModleID(slot8)
				elseif slot10 and #slot10 > 0 then
					slot6_2:SetModleID(slot10, nil, slot13)
				end
			end
		end

		slot7 = slot6_2:GetType()
		slot8 = ys.Battle.BattleConst.BulletType
		slot9_2 = nil
		slot9_2 = (slot7 ~= slot8.CANNON or ys.Battle.BattleCannonBullet.New()) and (slot7 ~= slot8.BOMB or ys.Battle.BattleBombBullet.New()) and (slot7 ~= slot8.TORPEDO or ys.Battle.BattleTorpedoBullet.New()) and ys.Battle.BattleBullet.New()

		slot9_2:SetBulletData(slot6_2)

		slot10_2 = function(slot0)
			local slot1, slot2, slot4, slot5
			slot9_2:AddModel(slot0)
			slot9_2:AddRotateScript()

			slot1 = tf(slot0)

			if slot1.parent then
				slot1.parent = nil
			end

			slot2 = slot1:Find("bullet_random")

			if slot2 and slot2:GetComponent(typeof(SpineAnim)) then
				slot2:GetComponent(typeof(SpineAnim)):SetAction(tostring(math.random(3)), 0, false)
			end

			slot9_2:SetSpawn(slot0_1.boneList[slot3_1])

			if slot0_1.bulletList then
				table.insert(slot0_1.bulletList, slot9_2)

				if slot0_1.equipSkinId > 0 then
					local slot3_3
					slot3_3 = pg.equip_skin_template[slot0_1.equipSkinId]
					slot4 = slot6_2:GetType()
					slot5 = ys.Battle.BattleConst.BulletType

					if slot4 == slot5.CANNON then
						if _.any(EquipType.CannonEquipTypes, function (slot0)
							return table.contains(slot3_3.equip_type, slot0)
						end) and slot3_3.preview_hit_distance > 0 then
							slot0_1:AddSelfDestroyBullet(slot9_2, slot3_3.preview_hit_distance)
						end
					elseif slot4 == slot5.TORPEDO and table.contains(slot3_3.equip_type, EquipType.Torpedo) and slot3_3.preview_hit_distance > 0 then
						slot0_1:AddSelfDestroyBullet(slot9_2, slot3_3.preview_hit_distance)
					end
				end
			end
		end

		ys.Battle.BattleResourceManager.GetInstance():InstBullet(slot9_2:GetModleID(), function (slot0)
			slot10_2(slot0)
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
			local slot1
			slot1 = slot1_0 + Vector3(slot6_2.position_offset[1] + slot0_2, slot6_2.position_offset[2], slot6_2.position_offset[3] + slot1_2)
			slot0.transform.localPosition = slot1
			slot0.transform.localScale = slot4_0
			slot5_2.obj = slot0
			slot5_2.tf = slot0.transform
			slot5_2.pos = slot1
			slot5_2.baseVelocity = ys.Battle.BattleFormulas.ConvertAircraftSpeed(slot5_2.tmpData.speed)
			slot5_2.speed = slot8_2 * slot5_2.baseVelocity
			slot5_2.speedZ = (math.random() - 0.5) * 0.5
			slot5_2.targetZ = slot1_0.z

			if slot0_1.aircraftList then
				table.insert(slot0_1.aircraftList, slot5_2)
			end
		end

		slot10 = slot6_2.model_ID

		if slot0_1.equipSkinId > 0 and table.contains(pg.equip_skin_template[slot0_1.equipSkinId].equip_type, EquipType.AirProtoEquipTypes[slot6_2.type]) then
			slot10 = ys.Battle.BattleDataFunction.GetEquipSkin(slot0_1.equipSkinId)
		end

		slot11 = ys.Battle.BattleResourceManager.GetInstance()

		slot11:InstAirCharacter(slot10, function (slot0)
			slot9_2(slot0)
		end)
	end, function ()
	end, slot1)
end

slot0.AddSelfDestroyBullet = function(slot0_1, slot1_1, slot2_1)
	if not slot0_1.displayHitFX then
		return
	end

	table.insert(slot0_1.UpdateHandlers, function (slot0)
		local slot1
		slot1 = table.indexof(slot0_1.bulletList, slot1_1)

		if not slot1 then
			slot0()

			return
		end

		if slot1_1:GetBulletData():GetCurrentDistance() < slot2_1 then
			return
		end

		slot0_1:RemoveBullet(slot1, true)
		slot0()
	end)
end

slot0.RemoveBullet = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0.bulletList[slot1]

	Object.Destroy(slot3._go)
	table.remove(slot0.bulletList, slot1)

	if slot2 then
		slot4 = slot3:GetMissFXID()

		if slot0.equipSkinId > 0 then
			slot5 = pg.equip_skin_template[slot0.equipSkinId]

			if slot5.hit_fx_name ~= "" then
				slot4 = slot5.hit_fx_name
			end
		end

		if slot4 and slot4 ~= "" then
			slot5, slot6 = slot0.seaFXPool:GetFX(slot4)

			pg.EffectMgr.GetInstance():PlayBattleEffect(slot5, slot3:GetPosition() + slot6, true)
		end
	end
end

slot0.SeaUpdate = function(slot0_1)
	local slot9, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot1_1 = 0
	slot2_1 = -20
	slot3_1 = 60
	slot4_1 = 0
	slot5_1 = 60
	slot6_1 = ys.Battle.BattleConfig
	slot7_1 = ys.Battle.BattleConst
	slot9 = pg.TimeMgr.GetInstance()

	slot9:AddBattleTimer("barrageUpdateTimer", -1, 0.033, function ()
		local slot4, slot5, slot6
		for slot3_2 = #slot0_1.bulletList, 1, -1 do
			slot4 = slot0_1.bulletList[slot3_2]
			slot5 = slot4._bulletData:GetSpeed()()
			slot6 = slot4:GetPosition()

			if slot3_1 < slot6.x and slot5.x > 0 or slot6.z < slot4_1 and slot5.z < 0 then
				slot0_1:RemoveBullet(slot3_2, false)
			elseif slot6.x < slot2_1 and slot5.x < 0 and slot4:GetType() ~= slot7_1.BulletType.BOMB then
				slot0_1:RemoveBullet(slot3_2, false)
			else
				slot4._bulletData:Update(pg.TimeMgr.GetInstance():GetCombatTime())
				slot4:Update(slot1_1)

				if slot5_1 < slot6.z and slot5.z > 0 or slot4._bulletData:IsOutRange(slot1_1) then
					slot0_1:RemoveBullet(slot3_2, true)
				end
			end
		end

		for slot3_2, slot4 in ipairs(slot0_1.aircraftList) do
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
				slot4.targetZ = slot1_0.z + slot1_0.z * (math.random() - 0.5) * 0.6
			end

			if slot3_1 < slot5.x or slot5.x < slot2_1 then
				Object.Destroy(slot4.obj)
				table.remove(slot0_1.aircraftList, slot3_2)
			else
				slot4.tf.localPosition = slot5
				slot4.pos = slot5
			end
		end

		for slot3_2 = #slot0_1.UpdateHandlers, 1, -1 do
			slot0_1.UpdateHandlers[slot3_2](function ()
				table.remove(slot0_1.UpdateHandlers, slot3_2)
			end)
		end

		slot1_1 = slot1_1 + 1
	end)
end

slot0.GetFXOffsets = function(slot0, slot1)
	return slot0._FXOffset[slot1 or 1]
end

slot0.GetAttachPoint = function(slot0)
	return slot0._FXAttachPoint
end

slot0.GetGO = function(slot0)
	return slot0.seaCharacter
end

slot0.GetSpecificFXScale = function(slot0)
	return {}
end

slot0.clear = function(slot0)
	pg.TimeMgr.GetInstance():RemoveAllBattleTimer()

	slot0._emitterHost = nil

	if slot0.seaCharacter then
		Destroy(slot0.seaCharacter)

		slot0.seaCharacter = nil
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

	if slot0.orbitList then
		for slot4, slot5 in ipairs(slot0.orbitList) do
			Destroy(slot5)
		end

		slot0.orbitList = nil
	end

	if slot0.seaFXPool then
		slot0.seaFXPool:Clear()

		slot0.seaFXPool = nil
	end

	if slot0.seaFXContainersPool then
		slot0.seaFXContainersPool:Clear()

		slot0.seaFXContainersPool = nil
	end

	ys.Battle.BattleResourceManager.GetInstance():Clear()

	slot0.seaCamera.enabled = false
	slot0.seaCameraGO = nil
	slot0.seaCamera = nil
	slot0.loading = false
	slot0.loaded = false

	if slot0.palyAnimTimer then
		slot0.palyAnimTimer:Stop()

		slot0.palyAnimTimer = nil
	end
end

return slot0
