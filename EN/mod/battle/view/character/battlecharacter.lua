local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleBuffEvent
slot3_0 = slot0_0.Battle.BattleConst
slot4_0 = slot0_0.Battle.BattleConfig
slot5_0 = slot0_0.Battle.BattleResourceManager
slot6_0 = slot0_0.Battle.BattleFormulas
slot7_0 = class("BattleCharacter", slot0_0.Battle.BattleSceneObject)
slot0_0.Battle.BattleCharacter = slot7_0
slot7_0.__name = "BattleCharacter"
slot8_0 = Vector2(-1200, -1200)
slot9_0 = Vector3.New(0.3, -1.8, 0)
slot7_0.AIM_OFFSET = Vector3.New(0, -3.5, 0)

slot7_0.Ctor = function(slot0)
	slot7_0.super.Ctor(slot0)
	slot0:Init()
end

slot7_0.Init = function(slot0)
	slot0_0.EventListener.AttachEventListener(slot0)
	slot0:InitBulletFactory()
	slot0:InitEffectView()

	slot0._tagFXList = {}
	slot0._cacheFXList = {}
	slot0._allFX = {}
	slot0._bulletCache = {}
	slot0._weaponRegisterList = {}
	slot0._characterPos = Vector3.zero
	slot0._orbitCount = 0
	slot0._orbitList = {}
	slot0._orbitSpineOrderOffset = 0
	slot0._orbitActionCacheList = {}
	slot0._orbitSpeedUpdateList = {}
	slot0._orbitActionUpdateList = {}
	slot0._inViewArea = false
	slot0._alwaysHideArrow = false
	slot0._hideHP = false
	slot0._referenceVector = Vector3.zero
	slot0._referenceVectorCache = Vector3.zero
	slot0._referenceVectorTemp = Vector3.zero
	slot0._referenceUpdateFlag = false
	slot0._referenceVectorBorn = nil
	slot0._hpBarPos = Vector3.zero
	slot0._arrowVector = Vector3.zero
	slot0._arrowAngleVector = Vector3.zero
	slot0._blinkDict = {}
	slot0._blinkList = {}
	slot0._blinkSeq = 0
	slot0._blinkTweenId = nil
	slot0._instantBlink = false
	slot0._blinkCurColor = nil
	slot0._coverSpineHPBarOffset = 0
	slot0._shaderType = nil
	slot0._color = nil
	slot0._actionIndex = nil
end

slot7_0.InitBulletFactory = function(slot0)
	slot0._bulletFactoryList = slot0_0.Battle.BattleBulletFactory.GetFactoryList()
end

slot7_0.SetUnitData = function(slot0, slot1)
	slot0._unitData = slot1

	slot0:AddUnitEvent()
end

slot7_0.SetBoneList = function(slot0)
	local slot1
	slot0._boneList = {}
	slot0._remoteBoneTable = {}
	slot0._bonePosTable = nil
	slot0._posMatrix = nil
	slot1 = slot0:GetInitScale()

	for slot5, slot6 in pairs(slot0._unitData:GetTemplate().bound_bone) do
		if slot5 ~= "remote" then
			slot0:insertBondList(slot5, slot6)
		end
	end

	for slot5, slot6 in pairs(slot4_0.CommonBone) do
		slot0:insertBondList(slot5, slot6)
	end
end

slot7_0.insertBondList = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		if type(slot7) == "table" then
			slot8 = {}
			slot8[#slot8 + 1] = Vector3(slot7[1], slot7[2], slot7[3])
			slot0._boneList[slot1] = slot8
		end
	end
end

slot7_0.SpawnBullet = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot7
	slot6 = slot0._unitData
	slot7 = slot6
	slot6 = slot6.GetRemoteBoundBone(slot7, slot2)

	slot0._bulletFactoryList[slot1:GetTemplate().type]:CreateBullet(slot0._tf, slot1, slot4 or slot6 or slot0:GetBonePos(slot2), slot3, slot0._unitData:GetDirection())
end

slot7_0.GetBonePos = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0._boneList[slot1]

	if slot2 == nil or #slot2 == 0 then
		for slot6, slot7 in pairs(slot0._boneList) do
			slot2 = slot7

			break
		end
	end

	slot3 = nil

	if not slot0._posMatrix then
		slot3 = slot0._tf.localToWorldMatrix
		slot0._posMatrix = slot3
		slot0._bonePosTable = {}
	else
		slot3 = slot0._posMatrix
	end

	slot4 = slot0._bonePosTable[slot1]

	if slot4 == nil then
		slot4 = {}

		for slot8, slot9 in ipairs(slot2) do
			slot4[#slot4 + 1] = slot3:MultiplyPoint3x4(slot9)
		end

		slot0._bonePosTable[slot1] = slot4
	end

	if #slot4 == 1 then
		return slot4[1]
	else
		return slot4[math.floor(math.Random(0, #slot4)) + 1]
	end
end

slot7_0.GetBoneList = function(slot0)
	return slot0._boneList
end

slot7_0.AddFXOffsets = function(slot0, slot1, slot2)
	slot0._FXAttachPoint = slot1
	slot0._FXOffset = slot2
end

slot7_0.GetFXOffsets = function(slot0, slot1)
	return slot0._FXOffset[slot1 or 1]
end

slot7_0.GetAttachPoint = function(slot0)
	return slot0._FXAttachPoint
end

slot7_0.GetSpecificFXScale = function(slot0)
	return {}
end

slot7_0.PlayFX = function(slot0, slot1)
	pg.EffectMgr.GetInstance():PlayBattleEffect(slot0:GetFactory():GetFXPool():GetFX(slot1), slot0:GetPosition(), true)
end

slot7_0.AddFX = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot5, slot6
	slot5 = slot0_1:GetFactory():GetFXPool():GetCharacterFX(slot1, slot0_1, not slot2, function (slot0)
		if slot4_1 then
			slot4_1()
		end

		slot0_1._allFX[slot0] = nil
	end, slot3)

	if slot2 then
		slot6 = slot0_1._cacheFXList[slot1]
		slot6 = slot6 or {}

		table.insert(slot6, slot5)

		slot0_1._cacheFXList[slot1] = slot6
	end

	slot0_1._allFX[slot5] = true

	return slot5
end

slot7_0.RemoveFX = function(slot0, slot1)
	if slot0._allFX and slot0._allFX[slot1] then
		slot0._allFX[slot1] = nil

		slot5_0.GetInstance():DestroyOb(slot1)
	end
end

slot7_0.RemoveCacheFX = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._cacheFXList[slot1]

	if slot2 ~= nil and #slot2 > 0 then
		slot3 = table.remove(slot2)
		slot0._allFX[slot3] = nil

		slot5_0.GetInstance():DestroyOb(slot3)
	end
end

slot7_0.AddWaveFX = function(slot0, slot1)
	slot0._waveFX = slot0:AddFX(slot1)
end

slot7_0.RemoveWaveFX = function(slot0)
	if not slot0._waveFX then
		return
	end

	slot0:RemoveFX(slot0._waveFX)
end

slot7_0.onAddBuffClock = function(slot0, slot1)
	local slot2
	slot2 = slot1.Data

	if slot2.isActive then
		if not slot0._buffClock then
			slot0._factory:MakeBuffClock(slot0)
		end

		slot0._buffClock:Casting(slot2)
	else
		slot0._buffClock:Interrupt(slot2)
	end
end

slot7_0.AddBlink = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	if slot0._unitData:GetDiveInvisible() then
		return nil
	end

	if not slot0._unitData:GetExposed() then
		return nil
	end

	slot4 = slot4 or 0.1
	slot5 = slot5 or 0.1
	slot6 = slot6 or false
	slot7 = slot7 or 0.18
	slot8 = {
		r = slot1,
		g = slot2,
		b = slot3,
		a = slot7,
		peroid = slot4,
		duration = slot5
	}
	slot9 = -1

	if not slot6 then
		slot9 = slot0:pushBlinkData(slot8)
	end

	slot0:setBlink(Color.New(slot1, slot2, slot3, slot7), slot4, slot5, slot6)

	return slot9
end

slot7_0.RemoveBlink = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._blinkDict[slot1]

	if slot2 then
		slot0._blinkDict[slot1] = nil

		for slot6 = #slot0._blinkList, 1, -1 do
			if slot0._blinkList[slot6] == slot2 then
				table.remove(slot0._blinkList, slot6)

				break
			end
		end
	end

	slot3 = #slot0._blinkList

	if slot3 == 0 then
		if slot0._blinkTweenId and LeanTween.isTweening(slot0._blinkTweenId) and slot0._instantBlink then
			return
		end

		slot0:cancelBlinkTween()
		slot0:setBlinkColor(Color.New(0, 0, 0, 0))

		slot0._instantBlink = false
	else
		slot4 = slot0._blinkList[slot3]

		slot0:setBlink(Color.New(slot4.r, slot4.g, slot4.b, slot4.a), slot4.peroid, slot4.duration, false)
	end
end

slot7_0.pushBlinkData = function(slot0, slot1)
	slot2 = slot0._blinkSeq
	slot0._blinkSeq = slot0._blinkSeq + 1
	slot0._blinkDict[slot2] = slot1

	table.insert(slot0._blinkList, slot1)

	return slot2
end

slot7_0.getSpineRenderer = function(slot0)
	if not slot0._go then
		return nil
	end

	if slot0._blinkRendererGo ~= slot0._go then
		slot0._blinkRendererGo = slot0._go
		slot0._blinkRenderer = slot0._go:GetComponent(typeof(Renderer))
	end

	return slot0._blinkRenderer
end

slot7_0.setBlinkColor = function(slot0, slot1)
	local slot2, slot3, slot8
	slot0._blinkCurColor = slot1
	slot2 = slot0:getSpineRenderer()

	if not slot2 then
		return
	end

	slot3 = slot2.sharedMaterials

	for slot7 = 0, slot3.Length - 1 do
		slot8 = slot3[slot7]

		if slot8 and slot8:HasProperty("_Color") then
			slot8:SetColor("_Color", slot1)
		end
	end
end

slot7_0.cancelBlinkTween = function(slot0)
	if slot0._blinkTweenId and LeanTween.isTweening(slot0._blinkTweenId) then
		LeanTween.cancel(slot0._blinkTweenId)
	end

	slot0._blinkTweenId = nil
end

slot7_0.setBlink = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6_1, slot7_1
	if not slot0_1._go then
		return
	end

	slot5 = true
	slot6_1 = Color.New(0, 0, 0, 0)

	if slot0_1._blinkTweenId and LeanTween.isTweening(slot0_1._blinkTweenId) then
		if slot0_1._instantBlink and slot4 then
			LeanTween.cancel(slot0_1._blinkTweenId)
		elseif not slot0_1._instantBlink then
			LeanTween.cancel(slot0_1._blinkTweenId)

			slot6_1 = slot0_1._blinkCurColor or slot6_1
		else
			slot5 = false
		end
	end

	if not slot5 then
		return
	end

	slot0_1._instantBlink = slot4
	slot7_1 = slot1
	slot0_1._blinkTweenId = LeanTween.value(slot0_1._go, 0, 1, slot2):setLoopPingPong(math.floor(slot3 / slot2 + 0.0001)):setOnUpdate(System.Action_float(function (slot0)
		slot0_1:setBlinkColor(Color.Lerp(slot6_1, slot7_1, slot0))
	end)):setOnComplete(System.Action(function ()
		local slot0, slot1
		slot0_1._blinkTweenId = nil
		slot0 = #slot0_1._blinkList

		if slot0 == 0 then
			slot0_1:setBlinkColor(Color.New(0, 0, 0, 0))

			slot0_1._instantBlink = false
		else
			slot1 = slot0_1._blinkList[slot0]

			slot0_1:setBlink(Color.New(slot1.r, slot1.g, slot1.b, slot1.a), slot1.peroid, slot1.duration, false)
		end
	end)).id
end

slot7_0.AddShaderColor = function(slot0, slot1)
	if not slot0._unitData:GetExposed() then
		return
	end

	slot0:setBlinkColor(slot1 or Color.New(0, 0, 0, 0))
end

slot7_0.GetPosition = function(slot0)
	return slot0._characterPos
end

slot7_0.GetUnitData = function(slot0)
	return slot0._unitData
end

slot7_0.GetDestroyFXID = function(slot0)
	return slot0:GetUnitData():GetTemplate().bomb_fx
end

slot7_0.GetOffsetPos = function(slot0)
	return BuildVector3(slot0._unitData:GetTemplate().position_offset)
end

slot7_0.GetReferenceVector = function(slot0, slot1)
	if slot1 == nil then
		return slot0._referenceVector
	else
		slot0._referenceVectorTemp:Set(slot0._characterPos.x, slot0._characterPos.y, slot0._characterPos.z)
		slot0._referenceVectorTemp:Sub(slot1)
		slot0_0.Battle.BattleVariable.CameraPosToUICameraByRef(slot0._referenceVectorTemp)

		slot0._referenceVectorTemp.z = 2

		return slot0._referenceVectorTemp
	end
end

slot7_0.GetInitScale = function(slot0)
	return slot0._unitData:GetAttrByName("modelScale")
end

slot7_0.AddUnitEvent = function(slot0)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.SPAWN_CACHE_BULLET, slot0.onSpawnCacheBullet)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.CREATE_TEMPORARY_WEAPON, slot0.onNewWeapon)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.POP_UP, slot0.onPopup)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.VOICE, slot0.onVoice)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.PLAY_FX, slot0.onPlayFX)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.REMOVE_WEAPON, slot0.onRemoveWeapon)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.ADD_BLINK, slot0.onBlink)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.SUBMARINE_VISIBLE, slot0.onUpdateDiveInvisible)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.SUBMARINE_DETECTED, slot0.onDetected)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.SUBMARINE_FORCE_DETECTED, slot0.onForceDetected)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.BLIND_VISIBLE, slot0.onUpdateBlindInvisible)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.BLIND_EXPOSE, slot0.onBlindExposed)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.INIT_ANIT_SUB_VIGILANCE, slot0.onInitVigilantState)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.INIT_CLOAK, slot0.onInitCloak)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.UPDATE_CLOAK_CONFIG, slot0.onUpdateCloakConfig)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.UPDATE_CLOAK_LOCK, slot0.onUpdateCloakLock)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.INIT_AIMBIAS, slot0.onInitAimBias)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.UPDATE_AIMBIAS_LOCK, slot0.onUpdateAimBiasLock)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.HOST_AIMBIAS, slot0.onHostAimBias)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.REMOVE_AIMBIAS, slot0.onRemoveAimBias)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.HIDE_WAVE_FX, slot0.RemoveWaveFX)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.ADD_BUFF_CLOCK, slot0.onAddBuffClock)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.SWITCH_SPINE, slot0.onSwitchSpine)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.SWITCH_SHADER, slot0.onSwitchShader)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.UPDATE_SCORE, slot0.onUpdateScore)
	slot0._unitData:RegisterEventListener(slot0, slot2_0.BUFF_EFFECT_CHNAGE_SIZE, slot0.onChangeSize)
	slot0._unitData:RegisterEventListener(slot0, slot2_0.BUFF_EFFECT_NEW_WEAPON, slot0.onNewWeapon)
	slot0._unitData:RegisterEventListener(slot0, slot2_0.BUFF_EFFECT_RECOIL_SHIELD, slot0.onRecoilShield)

	for slot5, slot6 in ipairs(slot0._unitData:GetAutoWeapons()) do
		slot0:RegisterWeaponListener(slot6)
	end

	slot0._effectOb:SetUnitDataEvent(slot0._unitData)
end

slot7_0.RemoveUnitEvent = function(slot0)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.UPDATE_HP)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.CREATE_TEMPORARY_WEAPON)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.CHANGE_ACTION)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.SPAWN_CACHE_BULLET)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.POP_UP)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.VOICE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.PLAY_FX)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.REMOVE_WEAPON)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.ADD_BLINK)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.SUBMARINE_VISIBLE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.SUBMARINE_DETECTED)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.SUBMARINE_FORCE_DETECTED)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.BLIND_VISIBLE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.BLIND_EXPOSE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.UPDATE_SCORE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.CHANGE_ANTI_SUB_VIGILANCE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.INIT_ANIT_SUB_VIGILANCE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.ANTI_SUB_VIGILANCE_SONAR_CHECK)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.UPDATE_CLOAK_CONFIG)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.UPDATE_CLOAK_LOCK)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.INIT_CLOAK)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.HOST_AIMBIAS)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.UPDATE_AIMBIAS_LOCK)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.INIT_AIMBIAS)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.REMOVE_AIMBIAS)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.ADD_BUFF_CLOCK)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.SWITCH_SPINE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.SWITCH_SHADER)
	slot0._unitData:UnregisterEventListener(slot0, slot2_0.BUFF_EFFECT_CHNAGE_SIZE)
	slot0._unitData:UnregisterEventListener(slot0, slot2_0.BUFF_EFFECT_NEW_WEAPON)
	slot0._unitData:UnregisterEventListener(slot0, slot2_0.BUFF_EFFECT_RECOIL_SHIELD)

	for slot4, slot5 in pairs(slot0._weaponRegisterList) do
		slot0:UnregisterWeaponListener(slot4)
	end
end

slot7_0.Update = function(slot0)
	slot1 = pg.TimeMgr.GetInstance():GetCombatTime()
	slot0._bonePosSet = nil

	slot0:UpdateUIComponentPosition()
	slot0:UpdateHPPop()
	slot0:UpdateAniEffect(slot1)
	slot0:UpdateTagEffect(slot1)

	if slot0._referenceUpdateFlag then
		slot0:UpdateHPBarPosition()
		slot0:UpdateHPPopContainerPosition()
	end

	slot0:UpdateChatPosition()
	slot0:UpdateHpBar()
	slot0:updateSomkeFX()
	slot0:UpdateAimBiasBar()
	slot0:UpdateShieldBar()
	slot0:UpdateBuffClock()
	slot0:UpdateOrbit()
end

slot7_0.RegisterWeaponListener = function(slot0, slot1)
	if slot0._weaponRegisterList[slot1] then
		return
	end

	slot1:RegisterEventListener(slot0, slot1_0.CREATE_BULLET, slot0.onCreateBullet)
	slot1:RegisterEventListener(slot0, slot1_0.FIRE, slot0.onCannonFire)

	slot0._weaponRegisterList[slot1] = true
end

slot7_0.UnregisterWeaponListener = function(slot0, slot1)
	slot0._weaponRegisterList[slot1] = nil

	slot1:UnregisterEventListener(slot0, slot1_0.CREATE_BULLET)
	slot1:UnregisterEventListener(slot0, slot1_0.FIRE)
end

slot7_0.onCreateBullet = function(slot0, slot1)
	slot0:SpawnBullet(slot1.Data.bullet, slot1.Data.spawnBound, slot1.Data.fireFxID, slot1.Data.position)
end

slot7_0.onCannonFire = function(slot0, slot1)
	local slot2, slot3, slot4, slot6
	slot2 = slot1.Dispatcher
	slot3 = slot1.Data.target
	slot4 = slot1.Data.actionIndex or "attack"
	slot6 = nil

	if not slot0._unitData:NeedWeaponCache() then
		if slot0._cacheWeapon == nil then
			slot6 = false
		else
			slot6 = true
		end
	else
		slot0._cacheWeapon = {}
		slot6 = true

		slot0._unitData:StateChange(slot0_0.Battle.UnitState.STATE_ATTACK, slot4)
	end

	if slot6 == true then
		slot0._cacheWeapon[#slot0._cacheWeapon + 1] = {
			weapon = slot2,
			target = slot3,
			weapon = slot2,
			target = slot3
		}
	else
		slot2:DoAttack(slot3)
	end
end

slot7_0.onSpawnCacheBullet = function(slot0)
	if slot0._cacheWeapon then
		for slot4, slot5 in ipairs(slot0._cacheWeapon) do
			slot5.weapon:DoAttack(slot5.target)

			if not slot0._unitData:IsAlive() then
				break
			end
		end

		slot0._cacheWeapon = nil
	end
end

slot7_0.onNewWeapon = function(slot0, slot1)
	slot0:RegisterWeaponListener(slot1.Data.weapon)
end

slot7_0.onPopup = function(slot0, slot1)
	slot2 = slot1.Data

	slot0:SetPopup(slot2.content, slot2.duration, slot2.key)
end

slot7_0.onVoice = function(slot0, slot1)
	slot2 = slot1.Data

	slot0:Voice(slot2.content, slot2.key)
end

slot7_0.onPlayFX = function(slot0, slot1)
	local slot2
	slot2 = slot1.Data.fxName

	if slot1.Data.notAttach then
		slot0:PlayFX(slot2)
	else
		slot0:AddFX(slot2)
	end
end

slot7_0.onRemoveWeapon = function(slot0, slot1)
	local slot2
	slot2 = slot1.Data.weapon

	if slot0._cacheWeapon then
		for slot6, slot7 in ipairs(slot0._cacheWeapon) do
			if slot7.weapon == slot2 then
				table.remove(slot0._cacheWeapon, slot6)

				break
			end
		end
	end

	slot0:UnregisterWeaponListener(slot2)
end

slot7_0.onBlink = function(slot0, slot1)
	slot2 = slot1.Data.blink

	slot0:AddBlink(slot2.red, slot2.green, slot2.blue, slot2.peroid, slot2.duration, true, slot2.alpha)
end

slot7_0.onUpdateDiveInvisible = function(slot0, slot1)
	slot0:UpdateDiveInvisible()
end

slot7_0.UpdateDiveInvisible = function(slot0, slot1)
	local slot2, slot3
	if not slot0._go then
		return
	end

	slot2 = not slot0._unitData:GetForceExpose() and slot0._unitData:GetDiveInvisible()
	slot3 = slot0._unitData:GetIFF() == slot4_0.FOE_CODE

	if slot2 then
		slot0:updateInvisible(slot2, slot3 and "GRID_TRANSPARENT" or "SEMI_TRANSPARENT", slot0:GetFactory():GetDivingFilterColor())

		if not slot1 and slot3 then
			slot0:spineSemiTransparentFade(0, 0.7, 0)
		end
	else
		slot0:updateInvisible(slot2)

		if not slot3 then
			slot0:AddShaderColor()
		end
	end

	if slot3 then
		slot0:updateComponentVisible()
	end
end

slot7_0.onUpdateBlindInvisible = function(slot0, slot1)
	slot0:UpdateBlindInvisible()
end

slot7_0.UpdateBlindInvisible = function(slot0)
	slot0:GetTf():GetComponent(typeof(Renderer)).enabled = slot0._unitData:GetExposed()

	slot0:updateComponentVisible()
end

slot7_0.updateInvisible = function(slot0, slot1, slot2, slot3)
	if slot1 then
		slot0:SwitchShader(slot2, slot3)
		slot0._animator:ChangeRenderQueue(2999)
	else
		slot0:SwitchShader("COLORED_ALPHA")
		slot0._animator:ChangeRenderQueue(3000)
	end

	if slot0._waveFX then
		SetActive(slot0._waveFX.transform, not slot1)
	end
end

slot7_0.onDetected = function(slot0, slot1)
	if not slot0._go then
		return
	end

	if slot0._unitData:GetDiveDetected() and slot0._unitData:GetIFF() == slot4_0.FOE_CODE then
		slot0._shockFX = slot0:AddFX("shock", true, true)
	else
		slot0:RemoveCacheFX("shock")
	end

	if slot0._unitData:GetIFF() == slot4_0.FOE_CODE then
		slot0:UpdateCharacterDetected()
	end

	slot0:updateComponentVisible()
end

slot7_0.UpdateCharacterDetected = function(slot0)
	if slot0._unitData:GetIFF() == slot4_0.FRIENDLY_CODE or slot0._unitData:GetDiveDetected() then
		slot0:spineSemiTransparentFade(0, 0.7, slot4_0.SUB_FADE_IN_DURATION)
	else
		slot0:spineSemiTransparentFade(0.7, 0, slot4_0.SUB_FADE_OUT_DURATION)
	end
end

slot7_0.onForceDetected = function(slot0, slot1)
	slot0:UpdateCharacterForceDetected()
end

slot7_0.UpdateCharacterForceDetected = function(slot0)
	if slot0._unitData:GetIFF() == slot4_0.FOE_CODE and slot0._unitData:GetForceExpose() then
		slot0:spineSemiTransparentFade(0, 0.7, slot4_0.SUB_FADE_IN_DURATION)
		slot0:updateComponentVisible()
	end
end

slot7_0.onBlindExposed = function(slot0, slot1)
	slot0:GetTf():GetComponent(typeof(Renderer)).enabled = slot0._unitData:GetExposed()

	slot0:updateComponentVisible()
end

slot7_0.updateComponentVisible = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = nil

	if slot0._unitData:GetIFF() ~= slot4_0.FOE_CODE then
		slot1 = slot4_0.FUSION_ELEMENT_UNIT_TYPE < slot0._unitData:GetAttrByName(slot0_0.Battle.BattleBuffSetBattleUnitType.ATTR_KEY)
	else
		slot2 = slot0._unitData:GetExposed()
		slot3 = slot0._unitData:GetDiveDetected()
		slot4 = slot0._unitData:GetDiveInvisible()
		slot1 = slot0._unitData:GetForceExpose() or slot2 and (not slot4 or not not slot3)
	end

	SetActive(slot0._arrowBarTf, slot1)
	SetActive(slot0._HPBarTf, slot1)
	SetActive(slot0._FXAttachPoint, slot1)
	SetActive(slot0._hpPopContainerTF, slot1)

	if slot0._hpCloakBar then
		slot0._hpCloakBar:SetActive(slot1)
	end

	if slot0._cloakBar then
		slot0._cloakBar:SetActive(slot1)
	end

	if slot0._aimBiarBar then
		slot0._aimBiarBar:SetActive(slot1)
	end

	if slot0._shieldBar then
		slot0._shieldBar:SetActive(slot1)
	end
end

slot7_0.updateComponentDiveInvisible = function(slot0)
	local slot2, slot3
	slot2 = slot0._unitData:GetDiveInvisible()
	slot3 = nil
	slot3 = (slot0._unitData:GetDiveDetected() and slot0._unitData:GetIFF() == slot4_0.FOE_CODE or not slot2) and true or false

	SetActive(slot0._arrowBarTf, slot3)
	SetActive(slot0._HPBarTf, slot3)
	SetActive(slot0._FXAttachPoint, slot3)
end

slot7_0.updateComponentBlindInvisible = function(slot0)
	slot1 = slot0._unitData:GetExposed()
	slot0:GetTf():GetComponent(typeof(Renderer)).enabled = slot1

	SetActive(slot0._arrowBarTf, slot1)
	SetActive(slot0._HPBarTf, slot1)
	SetActive(slot0._FXAttachPoint, slot1)
end

slot7_0.spineSemiTransparentFade = function(slot0_1, slot1_1, slot2_1, slot3_1)
	LeanTween.cancel(slot0_1._go)
	onDelayTick(function ()
		local slot1, slot0_2
		if not slot0_1._go then
			return
		end

		slot0_2 = slot3_1
		slot3_1 = slot0_2 or 0
		slot0_2 = slot0_1._go:GetComponent(typeof(Renderer))

		if not slot0_2 then
			return
		end

		slot1 = function(slot0)
			local slot1, slot6
			slot1 = slot0_2.sharedMaterials

			for slot5 = 0, slot1.Length - 1 do
				slot6 = slot1[slot5]

				if slot6 and slot6:HasProperty("_Invisible") then
					slot6:SetFloat("_Invisible", slot0)
				end
			end
		end

		if slot3_1 == 0 then
			slot1(slot2_1)
		else
			LeanTween.value(slot0_1._go, slot1_1, slot2_1, slot3_1):setOnUpdate(System.Action_float(slot1))
		end
	end, 0.06)
end

slot7_0.onInitVigilantState = function(slot0, slot1)
	local slot3_1
	slot0._factory:MakeVigilantBar(slot0)

	range = slot1.Data.sonarRange * 0.5
	slot3_1 = slot0:AddFX("AntiSubArea", true).transform
	slot3_1.localScale = Vector3(range, 0, range)

	slot0._unitData:RegisterEventListener(slot0, slot1_0.CHANGE_ANTI_SUB_VIGILANCE, slot0.onVigilantStateChange)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.ANTI_SUB_VIGILANCE_SONAR_CHECK, function ()
		local slot0
		slot0 = slot3_1:Find("Quad"):GetComponent(typeof(Animator))
		slot0.enabled = true

		slot0:Play("antiSubZoom", -1, 0)
	end)
end

slot7_0.onVigilantStateChange = function(slot0, slot1)
	slot0:updateVigilantMark()
end

slot7_0.updateVigilantMark = function(slot0)
	if slot0._vigilantBar then
		slot0._vigilantBar:UpdateVigilantMark()
	end
end

slot7_0.OnActionChange = function(slot0, slot1)
	slot0:PlayAction(slot1.Data.actionType)
end

slot7_0.PlayAction = function(slot0, slot1)
	local slot2, slot3, slot9, slot10, slot12
	slot2 = slot1
	slot3 = false

	if slot0._skeletonRenderer then
		slot2, slot3 = SpineAnimUtil.GetCharAnimDirect(slot0._skeletonRenderer, math.sign(slot0._modelScale.x), slot2)
	end

	if slot3 then
		slot0:setLocalScale(Vector3(math.abs(slot0._modelScale.x), slot0._modelScale.y, slot0._modelScale.z), true)
	end

	slot0._animator:SetAction(slot2, 0, slot3_0.ActionLoop[slot1])

	slot0._actionIndex = slot1

	if slot1 == slot3_0.ActionName.VICTORY or slot1 == slot3_0.ActionName.VICTORY_SWIM then
		slot0._effectOb:ClearEffect()
	end

	if #slot0._orbitActionUpdateList > 0 then
		for slot7, slot8 in ipairs(slot0._orbitActionUpdateList) do
			slot9 = slot8.orbit
			slot10 = slot8.change
			slot12 = false

			for slot16, slot17 in ipairs(slot10.condition.param) do
				if string.find(slot1, slot17) then
					slot12 = true

					break
				end
			end

			if slot12 then
				slot0:changeOrbitAction(slot9, slot10)

				break
			end
		end
	end
end

slot7_0.SetAnimaSpeed = function(slot0, slot1)
	slot0._skeletonRenderer = slot0._skeletonRenderer or slot0:GetTf():GetComponent("SkeletonRenderer")
	slot0._skeletonAnimation = slot0._skeletonAnimation or slot0:GetTf():GetComponent("SkeletonAnimation")
	slot0._skeletonAnimation.timeScale = slot1 or 1
end

slot7_0.UpdatePosition = function(slot0)
	local slot1
	if not slot0._go then
		return
	end

	slot1 = slot0._unitData:GetPosition()

	if slot0._unitData:GetSpeed() == Vector3.zero and slot0._characterPos == slot1 then
		return
	end

	slot0._characterPos = slot1
	slot0._tf.localPosition = slot0:getCharacterPos()
end

slot7_0.getCharacterPos = function(slot0)
	return slot0._characterPos
end

slot7_0.UpdateMatrix = function(slot0)
	slot0._bonePosTable = nil
	slot0._posMatrix = nil
end

slot7_0.UpdateUIComponentPosition = function(slot0)
	local slot1
	slot1 = slot0._unitData:GetPosition()

	slot0._referenceVector:Set(slot1.x, slot1.y, slot1.z)
	slot0_0.Battle.BattleVariable.CameraPosToUICameraByRef(slot0._referenceVector)

	slot0._referenceVector.z = 10
	slot0._referenceUpdateFlag = not slot0._referenceVector:Equals(slot0._referenceVectorCache)

	if slot0._referenceUpdateFlag then
		slot0._referenceVectorCache:Copy(slot0._referenceVector)
	end
end

slot7_0.UpdateHPPopContainerPosition = function(slot0)
	slot0._hpPopContainerTF.position = slot0._referenceVector
end

slot7_0.UpdateHPBarPosition = function(slot0)
	if not slot0._hideHP then
		slot0._hpBarPos:Copy(slot0._referenceVector):Add(slot0._hpBarOffset)

		slot0._HPBarTf.position = slot0._hpBarPos
	end
end

slot7_0.SetBarHidden = function(slot0, slot1, slot2)
	slot0._alwaysHideArrow = slot1
	slot0._hideHP = slot2

	if slot0._arrowBar then
		if slot0._alwaysHideArrow then
			slot0._arrowBarTf.anchoredPosition = slot8_0
		else
			slot0._arrowBarTf.position = slot0._arrowVector
		end
	end
end

slot7_0.UpdateCastClockPosition = function(slot0)
	slot0._castClock:UpdateCastClockPosition(slot0._referenceVector)
end

slot7_0.UpdateBarrierClockPosition = function(slot0)
	slot0._barrierClock:UpdateBarrierClockPosition(slot0._referenceVector)
end

slot7_0.SetArrowPoint = function(slot0)
	slot0._arrowVector:Set()

	slot0._cameraUtil = slot0_0.Battle.BattleCameraUtil.GetInstance()
	slot0._arrowCenterPos = slot0._cameraUtil:GetArrowCenterPos()
end

slot10_0 = Vector3(-1, 1, 1)
slot11_0 = Vector3(1, 1, 1)

slot7_0.UpdateArrowBarPosition = function(slot0)
	local slot1, slot2
	if not slot0._cameraUtil:GetCharacterArrowBarPosition(slot0._referenceVector, slot0._arrowVector) then
		if not slot0._inViewArea then
			slot0._inViewArea = true
			slot0._arrowBarTf.anchoredPosition = slot8_0
		end
	else
		slot2 = slot0._unitData:GetBornPosition()

		if slot2 and slot2 ~= slot0._unitData:GetPosition() then
			slot1 = slot0._cameraUtil:GetCharacterArrowBarPosition(slot0._referenceVectorBorn, slot0._arrowVector)
		end

		slot0._arrowVector = slot1
		slot0._inViewArea = false

		if not slot0._alwaysHideArrow then
			slot0._arrowBarTf.position = slot0._arrowVector

			if slot0._arrowVector.x > 0 then
				slot0._arrowBarTf.localScale = slot10_0
			else
				slot0._arrowBarTf.localScale = slot11_0
			end
		end
	end
end

slot7_0.UpdateArrowBarRotation = function(slot0)
	if slot0._inViewArea then
		return
	end

	slot0._arrowAngleVector.z = math.rad2Deg * math.atan2(slot0._arrowVector.y - slot0._arrowCenterPos.y, slot0._arrowVector.x - slot0._arrowCenterPos.x)
	slot0._arrowBarTf.eulerAngles = slot0._arrowAngleVector
end

slot7_0.UpdateChatPosition = function(slot0)
	if not slot0._popGO then
		return
	end

	if slot0._inViewArea then
		slot0._popTF.position = slot0:GetReferenceVector()
	else
		slot0._popTF.position = slot0._arrowVector + slot9_0
	end
end

slot7_0.Dispose = function(slot0)
	if slot0._popGO then
		LeanTween.cancel(slot0._popGO)
	end

	if slot0._popNumBundle then
		slot0._hpPopContainerTF = nil

		slot0._popNumBundle:Clear()

		slot0._popNumBundle = nil
	end

	slot0._popNumPool = nil

	slot0:cancelBlinkTween()
	Object.Destroy(slot0._popGO)

	if slot0._voicePlaybackInfo then
		slot0._voicePlaybackInfo:PlaybackStop()
	end

	if slot0._cloakBar then
		slot0._cloakBar:Dispose()

		slot0._cloakBar = nil
		slot0._cloakBarTf = nil
	end

	if slot0._aimBiarBar then
		slot0._aimBiarBar:Dispose()

		slot0._aimBiarBar = nil
	end

	if slot0._shieldBar then
		slot0._shieldBar:Dispose()

		slot0._shieldBar = nil
	end

	if slot0._buffClock then
		slot0._buffClock:Dispose()

		slot0._buffClock = nil
	end

	slot0._voicePlaybackInfo = nil
	slot0._popGO = nil
	slot0._popTF = nil
	slot0._cacheWeapon = nil

	for slot4, slot5 in pairs(slot0._allFX) do
		slot5_0.GetInstance():DestroyOb(slot4)
	end

	for slot4, slot5 in pairs(slot0._orbitList) do
		slot5_0.GetInstance():DestroyOb(slot4)
	end

	slot0._orbitList = nil
	slot0._orbitActionCacheList = nil
	slot0._orbitSpeedUpdateList = nil
	slot0._orbitActionUpdateList = nil

	pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._voiceTimer)

	slot0._voiceTimer = nil

	slot0._effectOb:RemoveUnitEvent(slot0._unitData)
	slot0._effectOb:Dispose()

	slot0._HPProgressBar = nil
	slot0._HPProgress = nil

	slot0._factory:GetHPBarPool():DestroyObj(slot0._HPBar)

	slot0._HPBar = nil
	slot0._HPBarTf = nil
	slot0._arrowBar = nil
	slot0._arrowBarTf = nil

	if slot0._animator then
		slot0._animator:ClearOverrideMaterial()

		slot0._animator = nil
	end

	slot0._skeletonRenderer = nil
	slot0._skeletonAnimation = nil
	slot0._posMatrix = nil
	slot0._shockFX = nil
	slot0._waveFX = nil

	slot0:RemoveUnitEvent()
	slot0_0.EventListener.DetachEventListener(slot0)

	slot0._bulletFactoryList = nil

	for slot4, slot5 in pairs(slot0._tagFXList) do
		slot5:Dispose()
	end

	slot0._tagFXList = nil
	slot0._weaponRegisterList = nil

	slot7_0.super.Dispose(slot0)
end

slot7_0.AddModel = function(slot0_1, slot1)
	local slot2, slot3
	slot0_1:SetGO(slot1)

	slot0_1._hpBarOffset = Vector3(0, slot0_1._unitData:GetBoxSize().y, 0)
	slot0_1._animator = slot0_1:GetTf():GetComponent(typeof(SpineAnim))
	slot0_1._skeletonRenderer = slot0_1:GetTf():GetComponent("SkeletonRenderer")
	slot0_1._skeletonAnimation = slot0_1:GetTf():GetComponent("SkeletonAnimation")

	if slot0_1._animator then
		slot0_1._animator:Start()
	end

	slot0_1:SetBoneList()
	slot0_1:UpdateMatrix()
	slot0_1._unitData:ActiveCldBox()

	slot2 = slot0_1:GetInitScale()

	slot0_1:setLocalScale(Vector3(slot2 * slot0_1._unitData:GetDirection(), slot2, slot2))

	slot3 = slot0_1._unitData:GetOxyState()

	if slot3 and slot3:GetCurrentDiveState() == slot0_0.Battle.BattleConst.OXY_STATE.DIVE then
		slot0_1:PlayAction(slot0_0.Battle.BattleConst.ActionName.DIVE)
	else
		slot0_1:PlayAction(slot0_0.Battle.BattleConst.ActionName.MOVE)
	end

	slot0_1._animator:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1:OnAnimatorEnd()
		elseif slot0 == "action" then
			slot0_1:OnAnimatorTrigger()
		else
			slot0_1:changeOrbitListVisible(slot0)
		end
	end)
	slot0_1._unitData:RegisterEventListener(slot0_1, slot1_0.CHANGE_ACTION, slot0_1.OnActionChange)
end

slot7_0.changeOrbitListVisible = function(slot0, slot1)
	slot2 = nil

	if slot1 == "skin_on" then
		slot2 = true
	elseif slot1 == "skin_off" then
		slot2 = false
	else
		return
	end

	if slot0._orbitList then
		for slot6, slot7 in pairs(slot0._orbitList) do
			SetActive(slot6, slot2)
		end
	end
end

slot7_0.SwitchModel = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot0_1._go

	slot0_1:SetGO(slot1)

	slot0_1._animator = slot0_1:GetTf():GetComponent(typeof(SpineAnim))
	slot0_1._skeletonRenderer = slot0_1:GetTf():GetComponent("SkeletonRenderer")
	slot0_1._skeletonAnimation = slot0_1:GetTf():GetComponent("SkeletonAnimation")

	if slot0_1._animator then
		slot0_1._animator:Start()
	end

	slot0_1:SetBoneList()

	slot0_1._tf.position = slot0_1._unitData:GetPosition()

	slot0_1:UpdateMatrix()

	slot0_1._hpBarOffset.y = slot0_1._hpBarOffset.y + slot0_1._coverSpineHPBarOffset

	slot0_1:UpdateHPBarPosition()

	slot4 = slot0_1:GetInitScale()

	slot0_1:setLocalScale(Vector3(slot4 * slot0_1._unitData:GetDirection(), slot4, slot4))
	slot0_1._animator:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1:OnAnimatorEnd()
		elseif slot0 == "action" then
			slot0_1:OnAnimatorTrigger()
		else
			slot0_1:changeAttachLListVisible(slot0)
		end
	end)
	slot0_1:SwitchShader(slot0_1._shaderType, slot0_1._color)

	slot5 = slot0_1._blinkDict
	slot6 = {}
	slot0_1._blinkDict = {}
	slot0_1._blinkList = {}

	for slot10, slot11 in pairs(slot5) do
		slot6[slot10] = slot0_1:pushBlinkData(slot11)

		slot0_1:setBlink(Color.New(slot11.r, slot11.g, slot11.b, slot11.a), slot11.peroid, slot11.duration, false)
	end

	slot0_1:PlayAction(slot0_1._actionIndex)

	if not slot2 then
		for slot10, slot11 in pairs(slot0_1._orbitList) do
			SpineAnim.AddFollower(slot11.boundBone, slot0_1._tf, slot10.transform):GetComponent("Spine.Unity.BoneFollower").followBoneRotation = false
		end
	end

	slot0_1._effectOb:SwitchOwner(slot0_1, slot6)
	slot0_1._FXAttachPoint.transform:SetParent(slot0_1:GetTf(), false)
	slot5_0.GetInstance():DestroyOb(slot3)
end

slot7_0.AddOrbit = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8
	slot4 = slot2.orbit_combat_bound[1]

	if slot3 then
		slot4 = slot3 .. "_" .. slot4
	end

	slot5 = slot2.orbit_combat_bound[2]
	slot6 = slot2.orbit_hidden_action
	slot1.transform.localPosition = Vector3(slot5[1], slot5[2], slot5[3])
	slot7 = SpineAnim.AddFollower(slot4, slot0._tf, slot1.transform):GetComponent("Spine.Unity.BoneFollower")

	if slot2.orbit_rotate then
		slot7.followBoneRotation = true
		slot8 = slot1.transform.localEulerAngles
		slot1.transform.localEulerAngles = Vector3(slot8.x, slot8.y, slot8.z - 90)
	else
		slot7.followBoneRotation = false
	end

	slot0._orbitList[slot1] = {
		hiddenAction = slot6,
		boundBone = slot4,
		offset = slot0._orbitSpineOrderOffset
	}
	slot8 = slot2.orbit_combat_anima_change.default

	if slot8 then
		slot0:changeOrbitAction(slot1, slot8)

		for slot12, slot13 in ipairs(slot2.orbit_combat_anima_change.change) do
			if slot13.condition.type == 1 then
				table.insert(slot0._orbitSpeedUpdateList, {
					orbit = slot1,
					change = Clone(slot13)
				})
			elseif slot13.condition.type == 2 then
				table.insert(slot0._orbitActionUpdateList, {
					orbit = slot1,
					change = Clone(slot13)
				})
			end
		end
	end

	slot0._orbitSpineOrderOffset = slot0._orbitSpineOrderOffset + slot7_0.getMaxZSort(slot1)

	slot0:sortOrbitZOrder()
end

slot7_0.sortOrbitZOrder = function(slot0_1)
	for slot4, slot5_1 in pairs(slot0_1._orbitList) do
		local slot6_1
		slot6_1 = slot7_0.getMaxZSort(slot4)

		eachChild(slot4, function (slot0)
			local slot1
			if slot0 and slot0:GetComponent("MeshRenderer") then
				slot1 = slot0:GetComponent("MeshRenderer").sortingOrder

				if slot1 > 0 then
					slot0:GetComponent("MeshRenderer").sortingOrder = slot0_1._orbitSpineOrderOffset - slot5_1.offset - slot6_1 + slot1
				end
			end
		end)
	end
end

slot7_0.getMaxZSort = function(slot0)
	local slot1_1
	slot1_1 = 0

	eachChild(slot0, function (slot0)
		if slot0 and slot0:GetComponent("MeshRenderer") then
			slot1_1 = math.max(slot1_1, slot0:GetComponent("MeshRenderer").sortingOrder)
		end
	end)

	return slot1_1
end

slot7_0.changeOrbitAction = function(slot0, slot1, slot2)
	local slot9
	for slot6, slot7 in ipairs(slot2) do
		slot9 = slot1.transform:Find(slot7.node)

		if slot9 then
			SetActive(slot9, slot7.active)

			if slot7.active and slot0._orbitActionCacheList[slot9] ~= slot7.activate then
				slot9:GetComponent(typeof(Animator)):SetBool("activate", slot7.activate)

				slot0._orbitActionCacheList[slot9] = slot7.activate
			end
		end
	end
end

slot7_0.UpdateOrbit = function(slot0)
	local slot1, slot7, slot8, slot10
	if #slot0._orbitSpeedUpdateList <= 0 then
		return
	end

	slot1 = slot0._unitData:GetSpeed():Magnitude()

	for slot5, slot6 in pairs(slot0._orbitSpeedUpdateList) do
		slot7 = slot6.orbit
		slot8 = slot6.change
		slot10 = true

		for slot14, slot15 in ipairs(slot8.condition.param) do
			slot10 = slot6_0.simpleCompare(slot15, slot1) and slot10
		end

		if slot10 then
			slot0:changeOrbitAction(slot7, slot8)
		end
	end
end

slot7_0.AddSmokeFXs = function(slot0, slot1)
	slot0._smokeList = slot1

	slot0:updateSomkeFX()
end

slot7_0.AddShadow = function(slot0, slot1)
	slot0._shadow = slot1
end

slot7_0.AddHPBar = function(slot0, slot1)
	slot0._HPBar = slot1
	slot0._HPBarTf = slot1.transform
	slot0._HPProgressBar = slot0._HPBarTf:Find("blood")
	slot0._HPProgress = slot0._HPProgressBar:GetComponent(typeof(Image))

	slot0._unitData:RegisterEventListener(slot0, slot1_0.UPDATE_HP, slot0.OnUpdateHP)

	slot0._HPBarTf.position = slot0._referenceVector + slot0._hpBarOffset
end

slot7_0.AddUIComponentContainer = function(slot0, slot1)
	slot0:UpdateUIComponentPosition()
end

slot7_0.AddPopNumPool = function(slot0, slot1)
	slot0._popNumPool = slot1
	slot0._hpPopIndex_put = 1
	slot0._hpPopIndex_get = 1
	slot0._hpPopCount = 0
	slot0._hpPopCatch = {}
	slot0._popNumBundle = slot0._popNumPool:GetBundle(slot0._unitData:GetUnitType())
	slot0._hpPopContainerTF = slot0._popNumBundle:GetContainer().transform
end

slot7_0.AddArrowBar = function(slot0, slot1)
	slot0._arrowBar = slot1
	slot0._arrowBarTf = slot1.transform

	slot0:SetArrowPoint()
end

slot7_0.AddCastClock = function(slot0, slot1)
	local slot2
	slot2 = slot1.transform

	SetActive(slot2, false)

	slot0._castClock = slot0_0.Battle.BattleCastBar.New(slot2)

	slot0:UpdateCastClockPosition()
end

slot7_0.AddBuffClock = function(slot0, slot1)
	local slot2
	slot2 = slot1.transform

	SetActive(slot2, false)

	slot0._buffClock = slot0_0.Battle.BattleBuffClock.New(slot2)
end

slot7_0.AddBarrierClock = function(slot0, slot1)
	local slot2
	slot2 = slot1.transform

	SetActive(slot2, false)

	slot0._barrierClock = slot0_0.Battle.BattleBarrierBar.New(slot2)

	slot0:UpdateBarrierClockPosition()
end

slot7_0.AddVigilantBar = function(slot0, slot1)
	slot0._vigilantBar = slot0_0.Battle.BattleVigilantBar.New(slot1.transform)

	slot0._vigilantBar:ConfigVigilant(slot0._unitData:GetAntiSubState())
	slot0._vigilantBar:UpdateVigilantProgress()
	slot0:updateVigilantMark()
end

slot7_0.UpdateVigilantBarPosition = function(slot0)
	slot0._vigilantBar:UpdateVigilantBarPosition(slot0._hpBarPos)
end

slot7_0.AddCloakBar = function(slot0, slot1)
	slot0._cloakBarTf = slot1.transform
	slot0._cloakBar = slot0_0.Battle.BattleCloakBar.New(slot0._cloakBarTf)

	slot0._cloakBar:ConfigCloak(slot0._unitData:GetCloak())
	slot0._cloakBar:UpdateCloakProgress()
end

slot7_0.UpdateCloakBarPosition = function(slot0, slot1)
	if slot0._inViewArea then
		slot0._cloakBarTf.anchoredPosition = slot8_0
	else
		slot0._cloakBar:UpdateCloarBarPosition(slot0._arrowVector)
	end
end

slot7_0.onInitCloak = function(slot0, slot1)
	slot0._factory:MakeCloakBar(slot0)
end

slot7_0.onUpdateCloakConfig = function(slot0, slot1)
	slot0._cloakBar:UpdateCloakConfig()
end

slot7_0.onUpdateCloakLock = function(slot0, slot1)
	slot0._cloakBar:UpdateCloakLock()
end

slot7_0.IsDoubleChar = function(slot0)
	if slot0._skeletonRenderer then
		slot2 = slot0._skeletonRenderer.skeleton:FindBone("char2_face")

		if slot0._skeletonRenderer.skeleton:FindBone("char1_face") and slot2 then
			return true
		end
	end

	return false
end

slot7_0.AddAimBiasBar = function(slot0, slot1)
	slot0._aimBiarBarTF = slot1
	slot0._aimBiarBar = slot0_0.Battle.BattleAimbiasBar.New(slot1)

	slot0._aimBiarBar:ConfigAimBias(slot0._unitData:GetAimBias())
	slot0._aimBiarBar:UpdateAimBiasProgress()
end

slot7_0.UpdateAimBiasBar = function(slot0)
	if slot0._aimBiarBar then
		slot0._aimBiarBar:UpdateAimBiasProgress()
	end
end

slot7_0.AddShieldBar = function(slot0, slot1)
	slot0._shieldBarTF = slot1
	slot0._shieldBar = slot0_0.Battle.BattleRecoilShieldBar.New(slot0._shieldBarTF)

	slot0:configShieldBuffBar()
	slot0._shieldBar:UpdateRecoilShieldProgress()
end

slot7_0.UpdateShieldBar = function(slot0)
	if slot0._shieldBar then
		slot0._shieldBar:UpdateRecoilShieldProgress()
	end
end

slot7_0.onRecoilShield = function(slot0, slot1)
	if not slot0._shieldBar then
		slot0._factory:MakeShieldBar(slot0)
	else
		slot0:configShieldBuffBar()
	end
end

slot7_0.configShieldBuffBar = function(slot0)
	local slot2
	slot2 = nil

	for slot6, slot7 in pairs(slot0._unitData:GetBuffList()) do
		for slot12, slot13 in ipairs(slot7:GetEffectList()) do
			if slot13.__name == slot0_0.Battle.BattleBuffRecoilShield.__name then
				slot2 = slot13

				break
			end
		end
	end

	slot0._shieldBar:ConfigShieldBuff(slot2)
end

slot7_0.UpdateBuffClock = function(slot0)
	if slot0._buffClock and slot0._buffClock:IsActive() then
		slot0._buffClock:UpdateCastClockPosition(slot0._referenceVector)
		slot0._buffClock:UpdateCastClock()
	end
end

slot7_0.onUpdateAimBiasLock = function(slot0, slot1)
	slot0._aimBiarBar:UpdateLockStateView()
end

slot7_0.onInitAimBias = function(slot0, slot1)
	if slot0._unitData:GetAimBias():GetHost() == slot0._unitData then
		slot0._factory:MakeAimBiasBar(slot0)
	end
end

slot7_0.onHostAimBias = function(slot0, slot1)
	slot0._factory:MakeAimBiasBar(slot0)
end

slot7_0.onRemoveAimBias = function(slot0, slot1)
	slot0._aimBiarBar:SetActive(false)
	slot0._aimBiarBar:Dispose()

	slot0._aimBiarBar = nil
	slot0._aimBiarBarTF = nil
end

slot7_0.AddAimBiasFogFX = function(slot0)
	local slot1
	slot1 = slot0._unitData:GetTemplate().fog_fx

	if slot1 and slot1 ~= "" then
		slot0._fogFx = slot0:AddFX(slot1)
	end
end

slot7_0.OnUpdateHP = function(slot0, slot1)
	slot0:_DealHPPop(slot1.Data)
end

slot7_0._DealHPPop = function(slot0, slot1)
	if slot0._hpPopIndex_put == slot0._hpPopIndex_get and slot0._hpPopCount == 0 then
		slot0:_PlayHPPop(slot1)

		slot0._hpPopCount = 1
	elseif slot0._unitData:IsAlive() then
		slot0._hpPopCatch[slot0._hpPopIndex_put] = slot1
		slot0._hpPopIndex_put = slot0._hpPopIndex_put + 1
	else
		slot0:_PlayHPPop(slot1)
	end
end

slot7_0.UpdateHPPop = function(slot0)
	if slot0._hpPopIndex_put == slot0._hpPopIndex_get then
		return
	else
		slot0._hpPopCount = slot0._hpPopCount + 1

		if slot0:_CalcHPPopCount() <= slot0._hpPopCount then
			slot0:_PlayHPPop(slot0._hpPopCatch[slot0._hpPopIndex_get])

			slot0._hpPopCatch[slot0._hpPopIndex_get] = nil
			slot0._hpPopIndex_get = slot0._hpPopIndex_get + 1
			slot0._hpPopCount = 0
		end
	end
end

slot7_0._PlayHPPop = function(slot0, slot1)
	if slot0._popNumBundle:IsScorePop() then
		return
	end

	slot8 = slot0._popNumBundle:GetPop(slot1.isHeal, slot1.isCri, slot1.isMiss, slot1.dHP, slot1.font)

	slot8:SetReferenceCharacter(slot0, slot1.posOffset or Vector3.zero)
	slot8:Play()
end

slot7_0._CalcHPPopCount = function(slot0)
	if slot0._hpPopIndex_put - slot0._hpPopIndex_get > 5 then
		return 1
	else
		return 5
	end
end

slot7_0.onUpdateScore = function(slot0, slot1)
	slot3 = slot0._popNumBundle:GetScorePop(slot1.Data.score)

	slot3:SetReferenceCharacter(slot0, Vector3.zero)
	slot3:Play()
end

slot7_0.UpdateHpBar = function(slot0)
	local slot1
	slot1 = slot0._unitData:GetCurrentHP()

	if slot0._HPProgress and slot0._cacheHP ~= slot1 then
		slot0._HPProgress.fillAmount = slot0._unitData:GetHPRate()
		slot0._cacheHP = slot1
	end
end

slot7_0.onChangeSize = function(slot0, slot1)
	slot0:doChangeSize(slot1)
end

slot7_0.updateSomkeFX = function(slot0)
	local slot7
	slot1 = slot0._unitData:GetHPRate()

	for slot5, slot6 in ipairs(slot0._smokeList) do
		if slot1 < slot6.rate then
			if slot6.active == false then
				slot6.active = true
				slot7 = slot6.smokes

				for slot11, slot12 in pairs(slot7) do
					if slot11.unInitialize then
						slot13 = slot0:AddFX(slot11.resID)
						slot13.transform.localPosition = slot11.pos
						slot7[slot11] = slot13

						SetActive(slot13, true)

						slot11.unInitialize = false
					else
						SetActive(slot12, true)
					end
				end
			end
		elseif slot6.active == true then
			slot6.active = false

			for slot11, slot12 in pairs(slot6.smokes) do
				if not slot11.unInitialize then
					SetActive(slot12, false)
				end
			end
		end
	end
end

slot7_0.doChangeSize = function(slot0, slot1)
	slot2 = slot0._unitData:GetAttrByName("modelScale")

	slot0:setLocalScale(Vector3(slot2 * slot0._unitData:GetDirection(), slot2, slot2))
end

slot7_0.InitEffectView = function(slot0)
	slot0._effectOb = slot0_0.Battle.BattleEffectComponent.New(slot0)
end

slot7_0.UpdateAniEffect = function(slot0, slot1)
	slot0._effectOb:Update(slot1)
end

slot7_0.UpdateTagEffect = function(slot0, slot1)
	slot2 = slot0._unitData:GetBoxSize().y * 0.5

	for slot6, slot7 in pairs(slot0._tagFXList) do
		slot7:Update(slot1)
		slot7:SetPosition(slot0._referenceVector + Vector3(0, slot2, 0))
	end
end

slot7_0.SetPopup = function(slot0_1, slot1, slot2_1, slot3)
	local slot4
	if slot0_1._voiceTimer then
		if slot0_1._voiceKey == slot3 then
			slot0_1._voiceKey = nil
		else
			return
		end
	end

	if slot0_1._popGO then
		LeanTween.cancel(slot0_1._popGO)

		slot4 = slot0_1._popGO.transform:GetComponent(typeof(Animation))

		if slot4 then
			slot4:Play("popup_out")
			slot0_1._popGO:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
				slot0_1.ChatPopAnimation(slot0_1._popGO, slot2_1)
			end)
		else
			LeanTween.cancel(slot0_1._popGO)
			LeanTween.scale(rtf(slot0_1._popGO.gameObject), Vector3.New(0, 0, 1), 0.1):setEase(LeanTweenType.easeInBack):setOnComplete(System.Action(function ()
				slot0_1.ChatPop(slot0_1._popGO, slot2_1)
			end))
		end
	else
		slot0_1._popGO = slot0_1._factory:MakePopup()
		slot0_1._popTF = slot0_1._popGO.transform

		if slot0_1._popGO.transform:GetComponent(typeof(Animation)) then
			slot0_1.ChatPopAnimation(slot0_1._popGO, slot2_1)
		else
			slot0_1._popTF.localScale = Vector3(0, 0, 0)

			slot0_1.ChatPop(slot0_1._popGO, slot2_1)
		end
	end

	slot7_0.setChatText(slot0_1._popGO, slot1)
	SetActive(slot0_1._popGO, true)
end

slot7_0.ChatPopAnimation = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1.transform:GetComponent(typeof(Animation))

	slot2_1:Play("popup_in")
	LeanTween.delayedCall(slot0_1.gameObject, slot1, System.Action(function ()
		slot2_1:Play("popup_out")
		slot0_1:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			SetActive(slot0_1, false)
		end)
	end))
end

slot7_0.ChatPop = function(slot0_1, slot1_1)
	slot1_1 = slot1_1 or 2.5

	LeanTween.scale(rtf(slot0_1.gameObject), Vector3.New(1, 1, 1), 0.3):setEase(LeanTweenType.easeOutBack):setOnComplete(System.Action(function ()
		LeanTween.scale(rtf(slot0_1.gameObject), Vector3.New(0, 0, 1), 0.3):setEase(LeanTweenType.easeInBack):setDelay(slot1_1):setOnComplete(System.Action(function ()
			SetActive(slot0_1, false)
		end))
	end))
end

slot7_0.setChatText = function(slot0, slot1)
	local slot2
	slot2 = findTF(slot0, "Text"):GetComponent(typeof(Text))
	slot2.text = slot1

	if CHAT_POP_STR_LEN < #slot2.text then
		slot2.alignment = TextAnchor.MiddleLeft
	else
		slot2.alignment = TextAnchor.MiddleCenter
	end
end

slot7_0.Voice = function(slot0_1, slot1, slot2_1)
	if slot0_1._voiceTimer then
		return
	end

	pg.CriMgr.GetInstance():PlayMultipleSound_V3(slot1, function (slot0)
		if slot0 then
			slot0_1._voiceKey = slot2_1
			slot0_1._voicePlaybackInfo = slot0
			slot0_1._voiceTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", 0, slot0_1._voicePlaybackInfo:GetLength() * 0.001, function ()
				pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._voiceTimer)

				slot0_1._voiceTimer = nil
				slot0_1._voiceKey = nil
				slot0_1._voicePlaybackInfo = nil
			end)
		end
	end)
end

slot7_0.setLocalScale = function(slot0, slot1, slot2)
	slot0._tf.localScale = slot1

	if not slot2 then
		slot0._modelScale = slot1
	end
end

slot7_0.SonarAcitve = function(slot0, slot1)
end

slot7_0.SwitchShader = function(slot0, slot1, slot2, slot3)
	LeanTween.cancel(slot0._go)

	slot2 = slot2 or Color.New(0, 0, 0, 0)

	if slot1 then
		slot0._animator:ShiftShader(slot5_0.GetInstance():GetShader(slot1), slot2)

		if slot3 then
			slot0:spineSemiTransparentFade(0, slot3.invisible, 0)
		end
	end

	slot0._shaderType = slot1
	slot0._color = slot2
end

slot7_0.PauseActionAnimation = function(slot0, slot1)
	slot0._animator:GetAnimationState().TimeScale = slot1 and 0 or 1
end

slot7_0.GetFactory = function(slot0)
	return slot0._factory
end

slot7_0.SetFactory = function(slot0, slot1)
	slot0._factory = slot1
end

slot7_0.onSwitchSpine = function(slot0, slot1)
	slot2 = slot1.Data
	slot0._coverSpineHPBarOffset = slot2.HPBarOffset or 0

	slot0:SwitchSpine(slot2.skin)
end

slot7_0.SwitchSpine = function(slot0, slot1)
	slot0:cancelBlinkTween()
	slot0:setBlinkColor(Color.New(0, 0, 0, 0))

	slot0._instantBlink = false
	slot0._blinkList = {}

	slot0._factory:SwitchCharacterSpine(slot0, slot1)
end

slot7_0.onSwitchShader = function(slot0, slot1)
	slot2 = slot1.Data

	slot0:SwitchShader(slot2.shader, slot2.color, slot2.args)
end
