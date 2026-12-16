local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0
slot0_0 = class("CombatUIPreviewer")
slot1_0 = {
	LOOP = 3,
	FILLED = 2,
	UNFILLED = 1,
	USABLE = 4
}
slot0_0.WeaponButtonPreviewMode = slot1_0
slot0_0.EnableLoop = true
slot0_0.LoopWeaponButtons = {
	3
}
slot2_0 = Vector3(0, 1, 40)
slot3_0 = Vector3(35, 1, 40)
slot4_0 = Vector3(30, 0, 0)
slot5_0 = Vector3(330, 0, 0)
slot6_0 = Vector3(-532, 157, 0)
slot7_0 = Vector3(-665, 70, -675)
slot8_0 = Vector3(473, 157, 0)
slot9_0 = Vector3(-791, 70, 0)
slot10_0 = Vector3(464, 70, -675)
slot11_0 = "Spine/Skeleton"

slot0_0.Ctor = function(slot0, slot1)
	slot0.rawImage = slot1

	setActive(slot0.rawImage, false)

	slot0.seaCameraGO = GameObject.Find("BarrageCamera")
	slot0.seaCamera = slot0.seaCameraGO:GetComponent(typeof(Camera))
	slot0.seaCamera.targetTexture = slot0.rawImage.texture
	slot0.seaCamera.enabled = true
end

slot0_0.setDisplayWeapon = function(slot0, slot1, slot2, slot3)
	slot0.weaponIds = slot1
	slot0.equipSkinId = slot2 or 0
end

slot0_0.setHeroHpBarOffset = function(slot0, slot1)
	slot0.heroHpBarOffset = slot1
end

slot0_0.setEnemyHpBarOffset = function(slot0, slot1)
	slot0.enemyHpBarOffset = slot1
end

slot0_0.setCombatUI = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14
	slot0.uiGO = slot1
	slot0.hpBarGO = slot2
	slot0.enemyBarGO = slot3
	slot0.skinKey = slot4
	slot5 = slot1.transform
	slot0.uiTF = slot5
	slot0.chatPop = slot5:Find("popup")
	slot0.chatPopGo = slot0.chatPop.gameObject

	setActive(slot0.chatPop, false)

	slot0.flagShipMark = slot5:Find("flagShipMark")
	slot0.timer = slot5:Find("Timer")

	setActive(slot0.timer, true)
	setText(slot0.timer:Find("Text"), "03:00")

	slot0.buttonContainer = slot5:Find("Weapon_button_container")
	slot0.weaponButtons = {}
	slot6 = {
		slot1_0.UNFILLED,
		slot1_0.FILLED,
		slot1_0.LOOP
	}

	for slot10 = 1, 3 do
		slot11 = nil
		slot11 = (not ys.Battle["BattleWeaponButton" .. slot0.skinKey] or ys.Battle["BattleWeaponButton" .. slot0.skinKey].New()) and ys.Battle.BattleWeaponButton.New()
		slot12 = cloneTplTo(slot5:Find("Weapon_button_progress"), slot0.buttonContainer)

		ys.Battle.BattleSkillView.SetSkillButtonPreferences(slot12, slot10)
		slot11:ConfigSkin(slot12)
		slot11:SwitchIcon(slot10, slot4)
		slot11:SwitchIconEffect(slot10, slot4)
		slot11:SetTextActive(true)
		slot11:SetToCombatUIPreview(slot6[slot10])
		table.insert(slot0.weaponButtons, slot11)

		if slot10 == 3 then
			slot13 = GetOrAddComponent(go(slot12), typeof(UnityEngine.Playables.PlayableDirector))

			if slot13 then
				slot13.enabled = true
			end
		end
	end

	slot0.submarineButton = (ys.Battle["BattleSubmarineButton" .. slot0.skinKey] or ys.Battle.BattleSubmarineButton).New()
	slot8 = cloneTplTo(slot5:Find("Weapon_button"), slot0.buttonContainer)

	slot0.submarineButton:ConfigSkin(slot8)
	slot0.submarineButton:SwitchIcon(4, slot4)
	ys.Battle.BattleSkillView.SetSkillButtonPreferences(slot8, 4)
	slot0.submarineButton:SetToCombatUIPreview(slot1_0.USABLE)

	slot0.heroBar = slot2.transform

	setActive(slot0.heroBar:Find("heroBlood"), true)

	slot0.enemyBar = slot0.enemyBarGO.transform

	setActive(slot0.enemyBar:Find("enemyBlood"), true)
	slot0:updateBarPos()

	slot0.mainArrow = slot5:Find("EnemyArrowContainer/MainArrow")

	setActive(slot0.mainArrow, true)

	slot0.autoBtn = slot5:Find("AutoBtn")

	setActive(slot0.autoBtn, true)
	triggerToggle(slot0.autoBtn, true)

	slot0.enemyHPBar = slot5:Find("EnemyHPBar")

	setActive(slot0.enemyHPBar, false)

	slot0.bossHPBar = slot5:Find("BossBarContainer/heroBlood")

	setActive(slot0.bossHPBar, true)

	slot9 = slot0.bossHPBar:Find("bloodBarContainer")
	slot10 = slot9.childCount - 1

	for slot14 = 0, slot10 do
		slot9:GetChild(slot14):GetComponent(typeof(Image)).fillAmount = 1
		slot14 = slot14 + 1
	end

	slot0.skillContainer = slot5:Find("Skill_Activation/Root")
	slot0.skill = slot5:Find("Skill_Activation/mask")
	slot11 = slot5:Find("Stick/Area/BG/spine")

	if slot11 then
		slot11:GetComponent(typeof(SpineAnimUI)):SetAction("normal", 0)
	end

	slot0.stick = slot5:Find("Stick/Area/Stick")
	slot0.stickTail = slot0.stick:Find("tailGizmos")
end

slot0_0.load = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4, slot5_1)
	local slot8, slot6_1
	assert(not slot0_1.loading and not slot0_1.loaded, "load function can be called only once.")

	slot0_1.loading = true
	slot0_1.shipVO = slot2_1
	slot0_1.enemyVO = slot3_1

	ys.Battle.BattleVariable.Init(true)
	ys.Battle.BattleVariable.UpdateCameraPositionArgs()
	ys.Battle.BattleFXPool.GetInstance():Init()

	slot6_1 = ys.Battle.BattleResourceManager.GetInstance()

	slot6_1:Init()
	slot6_1:AddPreloadResource(slot6_1.GetUIPath("CombatHPPop" .. slot0_1.skinKey))
	slot6_1:AddPreloadResource(slot6_1.GetMapResource(slot1_1))
	slot6_1:AddPreloadResource(slot6_1.GetDisplayCommonResource())

	if slot0_1.equipSkinId > 0 then
		slot6_1:AddPreloadResource(slot6_1.GetEquipSkinPreviewRes(slot0_1.equipSkinId))
	end

	slot6_1:AddPreloadResource(slot6_1.GetShipResource(slot2_1.configId, slot2_1.skinId), false)
	slot6_1:AddPreloadResource(slot6_1.GetShipResource(slot3_1.configId, slot3_1.skinId), false)

	slot8 = pg.UIMgr.GetInstance()

	slot8:LoadingOn()
	slot6_1:StartPreload(function ()
		local slot2, slot4, slot0_2, slot1_2
		slot0_1.seaView = ys.Battle.BattleMap.New(slot1_1)

		slot0_2 = function(slot0)
			local slot3, slot7, slot10, slot1_3, slot4_3, slot5_3
			slot0_1.loading = false
			slot0_1.loaded = true

			pg.UIMgr.GetInstance():LoadingOff()

			slot1_3 = ys.Battle.BattleFXPool.GetInstance()
			slot0_1.seaFXPool = slot1_3
			slot3 = pg.ship_skin_template[slot2_1.skinId].fx_container
			slot4_3 = {}

			for slot8, slot9 in ipairs(ys.Battle.BattleConst.FXContainerIndex) do
				slot10 = slot3[slot8]
				slot4_3[slot8] = Vector3(slot10[1], slot10[2], slot10[3])
			end

			slot5_3 = slot2_1:getConfig("scale") / 50
			slot0_1.seaCharacter = slot0;

			(function (slot0, slot1)
				local slot2, slot5, slot4_4
				slot2 = slot0.transform

				if slot1 then
					slot2.localScale = Vector3(slot5_3 * -1, slot5_3, slot5_3)
				else
					slot2.localScale = Vector3(slot5_3, slot5_3, slot5_3)
				end

				slot2.localEulerAngles = slot4_0

				slot2:GetComponent("SpineAnim"):SetAction(ys.Battle.BattleConst.ActionName.MOVE, 0, true)
				slot0_1:overrideSkeletonShader(slot2:GetComponent("SkeletonRenderer"))

				slot4_4 = GameObject()
				slot5 = slot4_4.transform

				slot5:SetParent(slot2, false)

				slot5.localPosition = Vector3.zero
				slot5.localEulerAngles = slot5_0

				pg.EffectMgr.GetInstance():PlayBattleEffect(slot1_3:GetCharacterFX("movewave", {
					GetGO = function ()
						return slot0_1.seaCharacter
					end,
					GetSpecificFXScale = function ()
						return {}
					end,
					GetAttachPoint = function ()
						return slot4_4
					end,
					GetFXOffsets = function (slot0, slot1)
						return slot4_3[slot1 or 1]
					end
				}), Vector3.zero, true)
			end)(slot0_1.seaCharacter)

			slot0_1.seaCharacter.transform.localPosition = slot2_0

			slot0_1:SeaUpdate()

			slot7 = ys.Battle.BattleResourceManager.GetInstance():GetCharacterSquareIcon(slot0_1.enemyVO:getPrefab())

			setImageSprite(findTF(slot0_1.mainArrow, "icon"), ys.Battle.BattleResourceManager.GetInstance():GetCharacterQIcon(slot0_1.shipVO:getPrefab()))
			setImageSprite(findTF(slot0_1.bossHPBar, "BossIcon/icon"), slot7)
			setText(findTF(slot0_1.bossHPBar, "BossNameBG/BossName"), ys.Battle.BattleDataFunction.GetPlayerShipTmpDataFromID(slot0_1.enemyVO.configId).name)
			setActive(slot0_1.rawImage, true)
			pg.TimeMgr.GetInstance():ResumeBattleTimer()
			slot5_1()
		end

		slot1_2 = function(slot0)
			local slot3, slot10, slot1_3, slot4_3, slot5_3
			slot1_3 = ys.Battle.BattleFXPool.GetInstance()
			slot0_1.seaFXPool = slot1_3
			slot3 = pg.ship_skin_template[slot3_1.skinId].fx_container
			slot4_3 = {}

			for slot8, slot9 in ipairs(ys.Battle.BattleConst.FXContainerIndex) do
				slot10 = slot3[slot8]
				slot4_3[slot8] = Vector3(slot10[1], slot10[2], slot10[3])
			end

			slot5_3 = slot3_1
			slot5_3 = slot5_3:getConfig("scale") / 50
			slot0_1.seaEnemy = slot0;

			(function (slot0, slot1)
				local slot2, slot4, slot3_4
				slot2 = slot0.transform

				if slot1 then
					slot2.localScale = Vector3(slot5_3 * -1, slot5_3, slot5_3)
				else
					slot2.localScale = Vector3(slot5_3, slot5_3, slot5_3)
				end

				slot2.localEulerAngles = slot4_0

				slot2:GetComponent("SpineAnim"):SetAction(ys.Battle.BattleConst.ActionName.MOVE, 0, true)

				slot3_4 = GameObject()
				slot4 = slot3_4.transform

				slot4:SetParent(slot2, false)

				slot4.localPosition = Vector3.zero
				slot4.localEulerAngles = slot5_0

				pg.EffectMgr.GetInstance():PlayBattleEffect(slot1_3:GetCharacterFX("movewave", {
					GetGO = function ()
						return slot0_1.seaCharacter
					end,
					GetSpecificFXScale = function ()
						return {}
					end,
					GetAttachPoint = function ()
						return slot3_4
					end,
					GetFXOffsets = function (slot0, slot1)
						return slot4_3[slot1 or 1]
					end
				}), Vector3.zero, true)
			end)(slot0_1.seaEnemy, true)

			slot0_1.seaEnemy.transform.localPosition = slot3_0
		end

		slot2 = slot6_1
		slot4 = slot3_1

		slot2:InstCharacter(slot4:getPrefab(), function (slot0)
			slot1_2(slot0)
		end)

		slot2 = slot6_1
		slot4 = slot2_1

		slot2:InstCharacter(slot4:getPrefab(), function (slot0)
			slot0_2(slot0)
		end)
	end, nil)
end

slot12_0 = 0.033

slot0_0.loop = function(slot0_1, slot1, slot2_1)
	local slot4
	if slot0_1._roundTimer then
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._roundTimer)

		slot0_1._roundTimer = nil
	end

	for slot6, slot7 in ipairs(slot0_1.weaponButtons) do
		slot7:StopCombatUIPreviewLoop()
	end

	if not slot1 or #slot0_1.weaponButtons == 0 then
		return
	end

	if slot1 and table.isEmpty(slot2_1) then
		slot2_1 = {}

		for slot6, slot7 in ipairs(slot0_1.weaponButtons) do
			table.insert(slot2_1, slot6)
		end
	end

	for slot6, slot7 in ipairs(slot2_1) do
		slot0_1.weaponButtons[slot7]:StartCombatUIPreviewLoop()
	end

	slot4 = pg.TimeMgr.GetInstance()
	slot0_1._roundTimer = slot4:AddBattleTimer("weaponButtonRoundTimer", -1, slot12_0, function ()
		for slot3, slot4 in ipairs(slot2_1) do
			slot0_1.weaponButtons[slot4]:UpdateCombatUIPreviewLoop(slot12_0)
		end
	end)
end

slot0_0.updateBarPos = function(slot0)
	if slot0.seaCharacter then
		slot0.heroBar.localPosition = slot0.heroHpBarOffset or slot6_0
		slot0.flagShipMark.localPosition = slot7_0
	end

	if slot0.seaEnemy then
		slot0.enemyBar.localPosition = slot0.enemyHpBarOffset or slot8_0
	end
end

slot0_0.updatePopUp = function(slot0_1)
	local slot2
	setActive(slot0_1.chatPop, true)

	slot0_1.chatPop.localPosition = slot9_0

	LeanTween.cancel(slot0_1.chatPop)

	if slot0_1.chatPop.transform:GetComponent(typeof(Animation)) then
		ys.Battle.BattleCharacter.ChatPopAnimation(slot0_1.chatPop, 4)
		ys.Battle.BattleCharacter.setChatText(slot0_1.chatPop, pg.ship_skin_words[100000].skill)
	else
		slot2 = LeanTween.scale(rtf(slot0_1.chatPop.gameObject), Vector3.New(0, 0, 1), 0.1)
		slot2 = slot2:setEase(LeanTweenType.easeInBack)

		slot2:setOnComplete(System.Action(function ()
			ys.Battle.BattleCharacter.ChatPop(slot0_1.chatPop, 5)
			ys.Battle.BattleCharacter.setChatText(slot0_1.chatPop, pg.ship_skin_words[100000].skill)
		end))
	end
end

slot0_0.updateSkillFloat = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8
	setActive(slot0_1.skill, true)

	slot1 = ys.Battle.BattleResourceManager.GetInstance()
	slot2 = nil
	slot2 = (slot0_1.skinKey ~= "Standard" or slot1:GetCharacterIcon(slot0_1.shipVO:getPrefab())) and slot1:GetCharacterSquareIcon(slot0_1.shipVO:getPrefab())
	slot3 = slot0_1.skill.transform
	slot0_1.skill.localScale = Vector3(1.5, 1.5, 0)
	slot4 = slot3:GetComponent(typeof(Animation))

	if slot4 then
		slot5 = 1

		while slot4:GetClip("anim_skinui_skill_" .. slot5) do
			slot5 = slot5 + 1
		end

		if slot5 > 1 then
			slot4:Play("anim_skinui_skill_" .. math.random(slot5 - 1))
		end
	end

	setText(findTF(slot3, "skill/skill_name/Text"), HXSet.hxLan(pg.skill_data_template[9033].name))

	slot5 = findTF(slot3, "skill/icon_mask/icon")
	slot6 = findTF(slot3, "skill/skill_name")
	slot5:GetComponent(typeof(Image)).sprite = slot2
	slot7 = Color.New(1, 1, 1, 1)
	slot6:GetComponent(typeof(Image)).color = slot7
	slot8 = findTF(slot3, "skill")
	slot8:GetComponent(typeof(Image)).color = slot7
	slot8 = slot3:GetComponent(typeof(DftAniEvent))

	slot8:SetEndEvent(function (slot0)
		setActive(slot0_1.skill, false)
	end)

	slot3.position = Clone(slot0_1.heroBar.position)
end

slot0_0.updateHPPop = function(slot0)
	local slot3
	if not slot0._popNumMgr then
		slot0._popNumMgr = ys.Battle.BattlePopNumManager.GetInstance()

		slot0._popNumMgr:InitialBundlePool(slot0.uiGO.transform:Find("HPTextCharacterContainer/container"))

		slot0._popNumBundle = slot0._popNumMgr:GetBundle()
	end

	slot3 = slot0._popNumBundle:GetPop(false, math.random(1, 2) > 1, false, 114, {
		math.random(1, 4),
		1
	})
	slot3._tf.localPosition = slot10_0

	slot3:Play()
end

slot13_0 = 250
slot14_0 = 50
slot15_0 = 1000
slot16_0 = 2
slot17_0 = 3

slot0_0.updateStick = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot9, slot10
	if slot0._stickMoveCount and slot0._stickMoveCount <= slot13_0 then
		slot0._stickMoveCount = slot0._stickMoveCount + 1
		slot1 = slot0.stickVX + slot0.stick.localPosition.x
		slot2 = slot0.stickVY + slot0.stick.localPosition.y

		if slot1 * slot1 + slot2 * slot2 > slot15_0 * 2 then
			slot4 = math.atan2(slot2, slot1)
			slot5, slot6 = nil
			slot9 = math.random() * 2 * math.pi
			slot10 = math.random(slot16_0, slot17_0)
			slot0.stickVX = math.cos(slot9) * slot10
			slot0.stickVY = math.sin(slot9) * slot10

			if slot0.stickVX * slot15_0 * math.cos(slot4) / slot15_0 + slot0.stickVY * slot15_0 * math.sin(slot4) / slot15_0 > 0 then
				slot0.stickVX = -slot0.stickVX
				slot0.stickVY = -slot0.stickVY
			end
		else
			slot0.stickPos.x = slot1
			slot0.stickPos.y = slot2
			slot0.stick.localPosition = slot0.stickPos
		end

		if slot13_0 <= slot0._stickMoveCount then
			if slot0.stickTail then
				setActive(slot0.stickTail, false)
			end

			slot0.stick.localPosition = Vector3.zero
			slot0._stickMoveCount = nil
			slot0._stickStopCount = 0
		end
	elseif slot0._stickStopCount and slot0._stickStopCount <= slot14_0 then
		slot0._stickStopCount = slot0._stickStopCount + 1

		if slot14_0 <= slot0._stickStopCount then
			if slot0.stickTail then
				setActive(slot0.stickTail, true)
			end

			slot1 = math.random() * 2 * math.pi
			slot2 = math.random(slot16_0, slot17_0)
			slot0.stickVX = math.cos(slot1) * slot2
			slot0.stickVY = math.cos(slot1) * slot2
			slot0._stickStopCount = nil
			slot0._stickMoveCount = 0
		end
	end
end

slot0_0.SeaUpdate = function(slot0_1)
	pg.TimeMgr.GetInstance():AddBattleTimer("barrageUpdateTimer", -1, 0.033, function ()
		slot0_1:updateBarPos()
	end)

	slot0_1._stickStopCount = 0
	slot0_1.stickPos = Vector2.New(0, 0)

	pg.TimeMgr.GetInstance():AddBattleTimer("stickUpdateTimer", -1, 0.033, function ()
		slot0_1:updateStick()
	end)
	pg.TimeMgr.GetInstance():AddBattleTimer("popupUpdateTimer", -1, 10, function ()
		slot0_1:updatePopUp()
	end)
	pg.TimeMgr.GetInstance():AddBattleTimer("skillFloatUpdateTimer", -1, 10, function ()
		slot0_1:updateSkillFloat()
	end)
	pg.TimeMgr.GetInstance():AddBattleTimer("HPPopUpdateTimer", -1, 3, function ()
		slot0_1:updateHPPop()
	end)
	slot0_1:loop(slot0_0.EnableLoop, slot0_0.LoopWeaponButtons)
end

slot0_0.overrideSkeletonShader = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot10, slot11, slot16, slot17
	if IsNil(slot1) then
		return
	end

	slot2 = pg.ShaderMgr.GetInstance():GetShader(slot11_0)

	if IsNil(slot2) then
		slot2 = Shader.Find(slot11_0)
	end

	if IsNil(slot2) then
		warning("CombatUIPreviewer: shader not found " .. slot11_0)

		return
	end

	slot3 = slot1:GetComponent(typeof(SpineAnim))

	if not IsNil(slot3) then
		slot3:Start()
	end

	slot4 = slot1.CustomMaterialOverride
	slot5 = slot1.skeletonDataAsset.atlasAssets
	slot0.overrideMaterials = slot0.overrideMaterials or {}

	for slot9 = 0, slot5.Length - 1 do
		slot10 = slot5[slot9]
		slot11 = not IsNil(slot10) and slot10.materials

		if slot11 then
			for slot15 = 0, slot11.Length - 1 do
				slot16 = slot11[slot15]

				if not IsNil(slot16) then
					slot17 = Material.New(slot16)
					slot17.shader = slot2

					slot17:SetFloat("_StraightAlphaInput", 1)
					slot17:EnableKeyword("_STRAIGHT_ALPHA_INPUT")
					slot4:set_Item(slot16, slot17)
					table.insert(slot0.overrideMaterials, slot17)
				end
			end
		end
	end
end

slot0_0.clear = function(slot0)
	if slot0.weaponButtons then
		slot0:loop(false)
	end

	pg.TimeMgr.GetInstance():RemoveAllBattleTimer()

	slot0._roundTimer = nil
	slot0.weaponButtons = {}
	slot0.submarineButton = nil

	if slot0.chatPop then
		LeanTween.cancel(go(slot0.chatPop))
	end

	Destroy(slot0.seaCharacter)
	Destroy(slot0.seaEnemy)

	if slot0.overrideMaterials then
		for slot4, slot5 in ipairs(slot0.overrideMaterials) do
			if not IsNil(slot5) then
				Object.Destroy(slot5)
			end
		end

		slot0.overrideMaterials = nil
	end

	if slot0.seaView then
		slot0.seaView:Dispose()

		slot0.seaView = nil
	end

	if slot0._popNumMgr then
		slot0._popNumMgr:Clear()
	end

	if slot0.weaponList then
		for slot4, slot5 in ipairs(slot0.weaponList) do
			for slot9, slot10 in ipairs(slot5.emitterList) do
				slot10:Destroy()
			end
		end

		slot0.weaponList = nil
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

	slot0.seaCamera.enabled = true
	slot0.seaCameraGO = nil
	slot0.seaCamera = nil
	slot0.heroHpBarOffset = nil
	slot0.enemyHpBarOffset = nil
	slot0.loading = false
	slot0.loaded = false
end

return slot0_0
