local slot0_0
slot0_0 = class("WSMapAttachment", import(".WSMapTransform"))
slot0_0.Fields = {
	cell = "table",
	lurkTimer = "table",
	isInit = "boolean",
	map = "table",
	attachment = "table",
	twTimer = "userdata",
	isFighting = "boolean",
	spineChar = "table",
	twBreathId = "number"
}
slot0_0.Listeners = {
	onUpdate = "Update"
}
slot0_0.CharBasePos = Vector2.zero
slot0_0.IconBasePos = Vector2(0, 10)

slot0_0.GetResName = function(slot0)
	if slot0.type == WorldMapAttachment.TypeEvent then
		if slot0:GetReplaceDisplayEnemyConfig() then
			return "enemy_tpl"
		else
			return "event_tpl"
		end
	elseif slot0.type == WorldMapAttachment.TypeBox then
		return "event_tpl"
	elseif WorldMapAttachment.IsEnemyType(slot0.type) then
		return "enemy_tpl"
	elseif slot0.type == WorldMapAttachment.TypePort then
		return "blank_tpl"
	elseif slot0.type == WorldMapAttachment.TypeTransportFleet then
		return "transport_tpl"
	elseif slot0.type == WorldMapAttachment.TypeTrap then
		return "event_tpl"
	else
		assert(false, "invalid attachment type: " .. tostring(slot0.type))
	end
end

slot0_0.Setup = function(slot0, slot1, slot2, slot3)
	assert(slot0.worldMapAttachment == nil)

	slot0.map = slot1
	slot0.cell = slot2

	slot0.cell:AddListener(WorldMapCell.EventUpdateInFov, slot0.onUpdate)
	slot0.cell:AddListener(WorldMap.EventUpdateMapBuff, slot0.onUpdate)

	slot0.attachment = slot3

	slot0:Init()
end

slot0_0.Dispose = function(slot0)
	slot0.cell:RemoveListener(WorldMapCell.EventUpdateInFov, slot0.onUpdate)
	slot0.cell:RemoveListener(WorldMap.EventUpdateMapBuff, slot0.onUpdate)

	if slot0.twBreathId then
		LeanTween.cancel(slot0.twBreathId)
	end

	if slot0.lurkTimer then
		slot0.lurkTimer:Stop()
	end

	slot0.transform.localEulerAngles = Vector3.zero

	slot0_0.super.Dispose(slot0)
end

slot0_0.Init = function(slot0)
	slot0.transform.anchoredPosition3D = Vector3.zero
	slot0.transform.localEulerAngles = Vector3.zero
	slot0.transform.name = slot0.attachment:GetDebugName()

	slot0:SetModelOrder(slot0.attachment:GetModelOrder(), slot0.cell.row)
	slot0:Update()
end

slot0_0.LoadAvatar = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	slot4 = {}

	if slot1_1 and #slot1_1 > 0 then
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadModel(WorldConst.ModelSpine, slot1_1, nil, true, function ()
				slot0_1.model:SetParent(slot2_1, false)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot4, slot3)
end

slot0_0.LoadBoxPrefab = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	slot4 = {}

	if slot1_1 and #slot1_1 > 0 then
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadModel(WorldConst.ModelPrefab, WorldConst.ResBoxPrefab .. slot1_1, slot1_1, true, function ()
				slot0_1.model:SetParent(slot2_1, false)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot4, slot3)
end

slot0_0.LoadChapterPrefab = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	slot4 = {}

	if slot1_1 and #slot1_1 > 0 then
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadModel(WorldConst.ModelPrefab, WorldConst.ResChapterPrefab .. slot1_1, slot1_1, true, function ()
				slot0_1.model:SetParent(slot2_1, false)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot4, slot3)
end

slot0_0.Update = function(slot0, slot1)
	local slot2
	slot2 = slot0.attachment

	if slot2.type == WorldMapAttachment.TypeEvent then
		if slot2:GetReplaceDisplayEnemyConfig() then
			slot0:UpdateEventEnemy(slot1)
		else
			slot0:UpdateEvent(slot1)
		end
	elseif slot2.type == WorldMapAttachment.TypeBox then
		slot0:UpdateBox(slot1)
	elseif slot2.type == WorldMapAttachment.TypePort then
		slot0:UpdatePort(slot1)
	elseif WorldMapAttachment.IsEnemyType(slot2.type) then
		slot0:UpdateEnemy(slot1)
	elseif slot2.type == WorldMapAttachment.TypeTransportFleet then
		slot0:UpdateTransportFleet(slot1)
	elseif slot2.type == WorldMapAttachment.TypeTrap then
		slot0:UpdateTrap(slot1)
	else
		assert(false, "invalid attachment type: " .. slot2.type)
	end

	slot0:UpdateBreathTween()
	slot0:UpdateModelAngles(slot0.attachment:GetMillor() and Vector3(0, 180, 0) or Vector3.zero)
	slot0:UpdateModelScale(slot0.attachment:GetScale())
end

slot0_0.UpdateEvent = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot7, slot9, slot10, slot4_1, slot5_1
	slot2 = slot0_1.map
	slot3 = slot0_1.cell
	slot4_1 = slot0_1.attachment
	slot5_1 = slot0_1.transform
	slot6 = slot2:CheckDisplay(slot4_1)

	setActive(slot5_1, slot6)

	if slot6 then
		slot7 = slot4_1:IsAvatar()

		if slot0_1.isInit and slot1 == WorldMap.EventUpdateMapBuff then
			slot0_1:UpdateMapBuff(slot5_1, slot4_1:GetRadiationBuffs(), slot2:GetBuffList(WorldMap.FactionEnemy, slot4_1))
		end

		if not slot0_1.isInit then
			local slot8_1
			slot0_1.isInit = true
			slot8_1 = slot4_1.config
			slot9 = slot5_1:Find("char")
			slot10 = slot5_1:Find("icon")

			setActive(slot9, slot7)
			setActive(slot10, not slot7)

			if slot7 then
				slot0_1:LoadAvatar(slot8_1.icon, slot9:Find("ship"), function ()
					if #slot8_1.icon > 0 then
						setAnchoredPosition(slot0_1.model, slot4_1:GetDeviation())
					end
				end)
			elseif math.floor(slot8_1.enemyicon / 2) == 2 then
				slot0_1:LoadChapterPrefab(slot8_1.icon, slot10, function ()
					if #slot8_1.icon > 0 then
						setAnchoredPosition(slot0_1.model, slot4_1:GetDeviation())
					end
				end)
			elseif math.floor(slot8_1.enemyicon / 2) == 0 then
				slot0_1:LoadBoxPrefab(slot8_1.icon, slot10, function ()
					if #slot8_1.icon > 0 then
						setAnchoredPosition(slot0_1.model, slot4_1:GetDeviation())
					end
				end)
			else
				assert(false, "enemyicon error from id: " .. slot4_1.id)
			end

			slot0_1:UpdateBuffList(slot5_1, slot4_1:GetBuffList())
			slot0_1:UpdateMapBuff(slot5_1, slot4_1:GetRadiationBuffs(), slot2:GetBuffList(WorldMap.FactionEnemy, slot4_1))
		end

		if slot1 == WorldMapAttachment.EventUpdateLurk and slot3:GetInFOV() and not slot4_1.lurk then
			setActive(slot5_1:Find("effect_found"), true)

			slot0_1.lurkTimer = Timer.New(function ()
				setActive(slot5_1:Find("effect_found"), false)
			end, 3, 1)

			slot0_1.lurkTimer:Start()
		else
			setActive(slot5_1:Find("effect_found"), false)
		end
	end
end

slot0_0.UpdateEventEnemy = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot6_1
	slot2 = slot0.map
	slot3 = slot0.cell
	slot4 = slot0.attachment
	slot5 = slot0.transform
	slot6_1 = slot5:Find("live")
	slot7 = slot5:Find("dead")
	slot8 = slot2:CheckDisplay(slot4)

	setActive(slot5, slot8)

	if slot8 then
		slot9 = slot4:IsAlive()
		slot10 = slot4:IsAvatar()

		if slot0.isInit and slot1 == WorldMap.EventUpdateMapBuff then
			slot0:UpdateMapBuff(slot6_1, slot4:GetRadiationBuffs(), slot2:GetBuffList(WorldMap.FactionEnemy, slot4))
		end

		if not slot0.isInit then
			slot0.isInit = true
			slot11 = slot4:GetReplaceDisplayEnemyConfig()
			slot12 = slot6_1:Find("char")
			slot13 = slot6_1:Find("icon")

			setActive(slot12, slot10)
			setActive(slot13, not slot10)

			if slot10 then
				slot0:LoadAvatar(slot11.icon, slot12:Find("ship"))
			else
				GetImageSpriteFromAtlasAsync("enemies/" .. slot11.icon, "", slot13:Find("pic"))

				slot14 = WorldConst.EnemySize[slot11.type]

				setActive(slot13:Find("size/bg_s"), slot14 == 1 or not slot14)
				setActive(slot13:Find("size/bg_m"), slot14 == 2)
				setActive(slot13:Find("size/bg_h"), slot14 == 3)
				setActive(slot13:Find("size/bg_boss"), slot14 == 99)

				if slot11.difficulty == ys.Battle.BattleConst.Difficulty.WORLD then
					setActive(slot13:Find("size/bg_boss"), false)
					setText(slot13:Find("lv/Text"), WorldConst.WorldLevelCorrect(slot2.config.expedition_level, slot11.type))
				else
					setText(slot13:Find("lv/Text"), slot11.level)
				end

				GetImageSpriteFromAtlasAsync("enemies/" .. slot11.icon .. "_d_blue", "", slot7:Find("icon"))
			end

			slot0:UpdateHP(slot6_1:Find("hp"), slot4:GetHP(), slot4:GetMaxHP())
			slot0:UpdateBuffList(slot6_1, slot4:GetBuffList())
			slot0:UpdateMapBuff(slot6_1, slot4:GetRadiationBuffs(), slot2:GetBuffList(WorldMap.FactionEnemy, slot4))
		end

		setActive(slot6_1, slot9)
		setActive(slot7, false)
		setActive(slot6_1:Find("fighting"), false)

		if slot1 == WorldMapAttachment.EventUpdateLurk and slot3:GetInFOV() and not slot4.lurk then
			setActive(slot6_1:Find("effect_found"), true)

			slot0.lurkTimer = Timer.New(function ()
				setActive(slot6_1:Find("effect_found"), false)
			end, 3, 1)

			slot0.lurkTimer:Start()
		else
			setActive(slot6_1:Find("effect_found"), false)
		end
	end
end

slot0_0.UpdateBox = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot3 = slot0.cell
	slot4 = slot0.attachment
	slot5 = slot0.transform
	slot6 = slot0.map:CheckDisplay(slot4)

	setActive(slot5, slot6)

	if slot6 then
		slot7 = slot4:IsAvatar()

		if not slot0.isInit then
			slot0.isInit = true
			slot8 = slot4.config
			slot9 = slot5:Find("char")
			slot10 = slot5:Find("icon")

			setActive(slot9, slot7)
			setActive(slot10, not slot7)
			setAnchoredPosition(slot9, slot0_0.CharBasePos)
			setAnchoredPosition(slot10, slot0_0.IconBasePos)

			if slot7 then
				slot0:LoadAvatar(slot8.icon, slot9:Find("ship"))
			else
				slot0:LoadBoxPrefab(slot8.icon, slot10)
			end

			slot0:UpdateBuffList(slot5, {})
			slot0:UpdateMapBuff(slot5, {}, {})
		end
	end
end

slot0_0.UpdateEnemy = function(slot0, slot1)
	local slot2, slot4, slot6, slot7, slot9, slot10, slot11, slot12, slot13, slot14
	slot2 = slot0.map
	slot3 = slot0.cell
	slot4 = slot0.attachment
	slot5 = slot0.transform
	slot6 = slot5:Find("live")
	slot7 = slot5:Find("dead")
	slot8 = slot2:CheckDisplay(slot4)

	setActive(slot5, slot8)

	if slot8 then
		slot9 = slot4:IsAlive()
		slot10 = slot4:IsAvatar()

		if slot0.isInit and slot1 == WorldMap.EventUpdateMapBuff then
			slot0:UpdateMapBuff(slot6, slot4:GetRadiationBuffs(), slot2:GetBuffList(WorldMap.FactionEnemy, slot4))
		end

		if not slot0.isInit then
			slot0.isInit = true
			slot11 = slot4.config
			slot12 = slot6:Find("char")
			slot13 = slot6:Find("icon")

			setActive(slot12, slot10)
			setActive(slot13, not slot10)

			if slot10 then
				slot0:LoadAvatar(slot11.icon, slot12:Find("ship"))
			else
				GetImageSpriteFromAtlasAsync("enemies/" .. slot11.icon, "", slot13:Find("pic"))

				slot14 = WorldConst.EnemySize[slot11.type]

				setActive(slot13:Find("size/bg_s"), slot14 == 1 or not slot14)
				setActive(slot13:Find("size/bg_m"), slot14 == 2)
				setActive(slot13:Find("size/bg_h"), slot14 == 3)
				setActive(slot13:Find("size/bg_boss"), slot14 == 99)

				if slot11.difficulty == ys.Battle.BattleConst.Difficulty.WORLD then
					setActive(slot13:Find("size/bg_boss"), false)
					setText(slot13:Find("lv/Text"), WorldConst.WorldLevelCorrect(slot2.config.expedition_level, slot11.type))
				else
					setText(slot13:Find("lv/Text"), slot11.level)
				end

				GetImageSpriteFromAtlasAsync("enemies/" .. slot11.icon .. "_d_blue", "", slot7:Find("icon"))
			end

			slot0:UpdateHP(slot6:Find("hp"), slot4:GetHP(), slot4:GetMaxHP())
			slot0:UpdateBuffList(slot6, slot4:GetBuffList())
			slot0:UpdateMapBuff(slot6, slot4:GetRadiationBuffs(), slot2:GetBuffList(WorldMap.FactionEnemy, slot4))
		end

		setActive(slot6, slot9)
		setActive(slot7, not slot10 and slot4.flag == 1)

		if slot9 then
			setActive(slot6:Find("fighting"), slot0.isFighting)
		end
	end
end

slot0_0.UpdatePort = function(slot0, slot1)
	setActive(slot0.transform, false)
end

slot0_0.UpdateTransportFleet = function(slot0, slot1)
	local slot4, slot5
	slot3 = slot0.cell
	slot4 = slot0.attachment
	slot5 = slot0.transform
	slot6 = slot0.map:CheckDisplay(slot4)

	setActive(slot5, slot6)

	if slot6 and not slot0.isInit then
		slot0.isInit = true

		GetImageSpriteFromAtlasAsync("enemies/" .. slot4.config.icon, "", slot5:Find("ship/icon"))
	end
end

slot0_0.UpdateTrap = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot3 = slot0.cell
	slot4 = slot0.attachment
	slot5 = slot0.transform
	slot6 = slot0.map:CheckDisplay(slot4)

	setActive(slot5, slot6)

	if slot6 then
		slot7 = slot4:IsAvatar()

		if not slot0.isInit then
			slot0.isInit = true
			slot8 = slot4.config
			slot9 = slot5:Find("char")
			slot10 = slot5:Find("icon")

			setActive(slot9, slot7)
			setActive(slot10, not slot7)
			setAnchoredPosition(slot9, slot0_0.CharBasePos)
			setAnchoredPosition(slot10, slot0_0.IconBasePos)

			if slot7 then
				slot0:LoadAvatar(slot8.trap_fx, slot9:Find("ship"))
			else
				slot0:LoadBoxPrefab(slot8.trap_fx, slot10)
			end

			slot0:UpdateBuffList(slot5, {})
			slot0:UpdateMapBuff(slot5, {}, {})
		end
	end
end

slot0_0.UpdateBuffList = function(slot0, slot1, slot2_1)
	local slot3, slot4
	slot3 = slot1:Find("buffs")

	setActive(slot3, #slot2_1 > 0)

	slot4 = UIItemList.New(slot3, slot3:GetChild(0))

	slot4:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			GetImageSpriteFromAtlasAsync("world/buff/" .. slot2_1[slot1].config.icon, "", slot2)
		end
	end)
	slot4:align(#slot2_1)
	setAnchoredPosition(slot3, {
		y = slot0.modelType == WorldConst.ModelSpine and 100 or 0
	})
end

slot0_0.UpdateMapBuff = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot1:Find("map_buff")
	slot5 = false

	if #slot2 > 0 then
		slot5 = "wifi"
		slot6, slot7, slot8 = unpack(slot2[1])

		GetImageSpriteFromAtlasAsync("world/mapbuff/" .. pg.world_SLGbuff_data[slot7].icon, "", slot4:Find("Image"))
	elseif #slot3 > 0 then
		slot5 = "arrow"

		GetImageSpriteFromAtlasAsync("world/mapbuff/" .. slot3[1].config.icon, "", slot4:Find("Image"))
	end

	setActive(slot4:Find("wifi"), slot5 == "wifi")
	setActive(slot4:Find("arrow"), slot5 == "arrow")
	setActive(slot4, slot5)
end

slot0_0.UpdateHP = function(slot0, slot1, slot2, slot3)
	setActive(slot1, slot2 and slot3)

	if slot2 and slot3 then
		setSlider(slot1, 0, slot3, slot2)
	end
end

slot0_0.UpdateBreathTween = function(slot0)
	local slot1
	slot1 = slot0.attachment

	if slot1:IsFloating() and slot1:IsAlive() and slot1:IsVisible() then
		if not slot0.twBreathId then
			slot0.transform.localPosition = Vector3(0, 40, 0)
			slot2 = LeanTween.moveY(slot0.transform, 50, 1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()
			slot2.passed = slot0.twTimer.passed
			slot2.direction = slot0.twTimer.direction
			slot0.twBreathId = slot2.uniqueId
		end
	elseif slot0.twBreathId then
		LeanTween.cancel(slot0.twBreathId)

		slot0.twBreathId = nil
		slot0.transform.localPosition = Vector3(0, 40, 0)
	end
end

slot0_0.UpdateIsFighting = function(slot0, slot1)
	assert(WorldMapAttachment.IsEnemyType(slot0.attachment.type))

	if slot0.isFighting ~= slot1 then
		slot0.isFighting = slot1

		slot0:UpdateEnemy()
	end
end

slot0_0.TrapAnimDisplay = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = slot0_1.model
	slot3_1 = slot3_1:GetChild(0)

	table.insert(slot2, function (slot0)
		slot3_1:GetComponent("DftAniEvent"):SetEndEvent(slot0)
		slot3_1:GetComponent("Animator"):Play("disappear")
	end)
	table.insert(slot2, function (slot0)
		slot0_1:UpdateModelScale(slot0_1.attachment:GetScale(slot0_1.attachment.config.trap_range[1]))
		slot3_1:GetComponent("DftAniEvent"):SetEndEvent(slot0)
		slot3_1:GetComponent("Animator"):Play("vortexAnimation")
	end)
	table.insert(slot2, function (slot0)
		slot0_1:UpdateModelScale(Vector3.zero)
		slot3_1:GetComponent("Animator"):Play("loop")
		slot0()
	end)
	seriesAsync(slot2, slot1)
end

return slot0_0
