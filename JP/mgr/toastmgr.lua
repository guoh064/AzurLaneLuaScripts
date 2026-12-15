local slot0_0, slot1_0
pg = pg or {}
pg.ToastMgr = singletonClass("ToastMgr")
slot0_0 = pg.ToastMgr
slot1_0 = require("Mgr/Pool/PoolPlural")
slot0_0.TYPE_ATTIRE = "Attire"
slot0_0.TYPE_TECPOINT = "Tecpoint"
slot0_0.TYPE_TROPHY = "Trophy"
slot0_0.TYPE_META = "Meta"
slot0_0.TYPE_CRUSING = "Crusing"
slot0_0.TYPE_VOTE = "Vote"
slot0_0.TYPE_EMOJI = "Emoji"
slot0_0.TYPE_COVER = "Cover"
slot0_0.TYPE_COMBAT_UI = "CombatUI"
slot0_0.ToastInfo = {
	[slot0_0.TYPE_ATTIRE] = {
		Attire = "attire_tpl"
	},
	[slot0_0.TYPE_TECPOINT] = {
		Buff = "buff_tpl",
		Point = "point_tpl"
	},
	[slot0_0.TYPE_TROPHY] = {
		Trophy = "trophy_tpl"
	},
	[slot0_0.TYPE_META] = {
		MetaLevel = "meta_level_tpl",
		MetaExp = "meta_exp_tpl"
	},
	[slot0_0.TYPE_CRUSING] = {
		Crusing = "crusing_pt_tpl"
	},
	[slot0_0.TYPE_VOTE] = {
		Vote = "vote_tpl"
	},
	[slot0_0.TYPE_EMOJI] = {
		Emoji = "emoji_tpl"
	},
	[slot0_0.TYPE_COVER] = {
		Cover = "cover_tpl"
	},
	[slot0_0.TYPE_COMBAT_UI] = {
		CombatUI = "combatui_tpl"
	}
}

slot0_0.Init = function(slot0_1, slot1_1)
	LoadAndInstantiateAsync("ui", "ToastUI", function (slot0)
		local slot1, slot7
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)

		slot0_1._tf = slot0_1._go.transform
		slot0_1.container = slot0_1._tf:Find("container")

		slot0_1._go.transform:SetParent(pg.UIMgr.GetInstance().OverlayToast, false)

		slot0_1.pools = {}
		slot1 = {}

		for slot5, slot6 in pairs(slot0_0.ToastInfo) do
			for slot10, slot11 in pairs(slot6) do
				slot1[slot10 .. "Tpl"] = slot11
			end
		end

		for slot5, slot6 in pairs(slot1) do
			slot7 = slot0_1._tf:Find("resources/" .. slot6)

			if slot6 == "meta_exp_tpl" then
				setText(slot7:Find("ExpFull/Tip"), i18n("meta_toast_fullexp"))
				setText(slot7:Find("ExpAdd/Tip"), i18n("meta_toast_tactics"))
			end

			setActive(slot7, false)

			slot0_1.pools[slot5] = slot1_0.New(slot7.gameObject, 5)
		end

		slot0_1:ResetUIDandHistory()

		if slot1_1 then
			slot1_1()
		end
	end, true, true)
end

slot0_0.ResetUIDandHistory = function(slot0)
	slot0.completedJob = 0
	slot0.actionJob = 0
	slot0.buffer = {}
end

slot0_0.ShowToast = function(slot0, slot1, slot2)
	slot3 = #slot0.buffer

	table.insert(slot0.buffer, {
		state = 0,
		type = slot1,
		info = slot2
	})
	setActive(slot0._tf, true)

	if #slot0.buffer == 1 or slot0.buffer[slot3].state >= 2 then
		slot0:Toast()
	end
end

slot0_0.Toast = function(slot0_1)
	local slot1_1, slot2_1
	if slot0_1.actionJob >= #slot0_1.buffer then
		return
	end

	if slot0_1.buffer[slot0_1.actionJob] and slot0_1.buffer[slot0_1.actionJob].state < 2 then
		return
	elseif slot0_1.buffer[slot0_1.actionJob] and slot0_1.buffer[slot0_1.actionJob].type ~= slot0_1.buffer[slot0_1.actionJob + 1].type and slot0_1.buffer[slot0_1.actionJob].state < 3 then
		return
	end

	slot0_1.actionJob = slot0_1.actionJob + 1
	slot1_1 = slot0_1.buffer[slot0_1.actionJob]
	slot2_1 = slot0_1.actionJob
	slot1_1.state = 1

	slot0_1["Update" .. slot1_1.type](slot0_1, slot1_1, function ()
		slot1_1.state = 2

		slot0_1:Toast()
	end, function ()
		slot1_1.state = 3

		if slot0_1.buffer[slot2_1 + 1] and slot0_1.buffer[slot2_1 + 1].state < 1 then
			slot0_1:Toast()
		end

		slot0_1.completedJob = slot0_1.completedJob + 1

		if slot0_1.completedJob >= #slot0_1.buffer then
			slot0_1:ResetUIDandHistory()
			setActive(slot0_1._tf, false)

			for slot3, slot4 in pairs(slot0_1.pools) do
				slot4:ClearItems(false)
			end
		end
	end)
end

slot0_0.GetAndSet = function(slot0, slot1, slot2)
	slot3 = slot0.pools[slot1 .. "Tpl"]:Dequeue()

	setActive(slot3, true)
	setParent(slot3, slot2)
	slot3.transform:SetAsLastSibling()

	return slot3
end

slot0_0.UpdateAttire = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot6, slot7, slot4_1, slot5_1
	slot4_1 = slot0_1:GetAndSet(slot1_1.type, slot0_1.container)
	slot5_1 = slot4_1:GetComponent(typeof(DftAniEvent))

	slot5_1:SetTriggerEvent(function (slot0)
		if slot2_1 then
			slot2_1()
		end

		slot5_1:SetTriggerEvent(nil)
	end)
	slot5_1:SetEndEvent(function (slot0)
		setActive(slot4_1, false)
		slot0_1.pools[slot1_1.type .. "Tpl"]:Enqueue(slot4_1)
		slot5_1:SetEndEvent(nil)

		if slot3_1 then
			slot3_1()
		end
	end)
	slot4_1:GetComponent(typeof(Animation)):Play("attire")

	slot6 = slot1_1.info

	assert(isa(slot6, AttireFrame))

	slot7 = slot6:getType()

	setActive(slot4_1.transform:Find("bg/icon_frame"), slot7 == AttireConst.TYPE_ICON_FRAME)
	setActive(slot4_1.transform:Find("bg/chat_frame"), slot7 == AttireConst.TYPE_CHAT_FRAME)
	setText(slot4_1.transform:Find("bg/Text"), HXSet.hxLan(slot6:getConfig("name")))
end

slot0_0.UpdateCombatUI = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6, slot4_1
	slot4_1 = slot0_1:GetAndSet(slot1_1.type, slot0_1.container)
	slot5 = pg.item_data_battleui[slot1_1.info.id]

	LoadImageSpriteAsync("Props/" .. slot5.display_icon, slot4_1.transform:Find("content/icon"), true)
	setText(slot4_1.transform:Find("content/name"), slot5.name)
	setText(slot4_1.transform:Find("content/label"), i18n("battle_ui_unlock"))

	slot6 = slot4_1.transform:Find("content")
	slot6.anchoredPosition = Vector2(-550, 0)

	LeanTween.moveX(rtf(slot6), 0, 0.5)
	LeanTween.moveX(rtf(slot6), -550, 0.5):setDelay(5):setOnComplete(System.Action(function ()
		setActive(slot4_1, false)
		slot0_1.pools[slot1_1.type .. "Tpl"]:Enqueue(slot4_1)

		if slot3_1 then
			slot3_1()
		end
	end))

	if slot2 then
		slot2()
	end
end

slot0_0.UpdateEmoji = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot4_1 = slot0_1:GetAndSet(slot1_1.type, slot0_1.container)
	slot5_1 = slot4_1:GetComponent(typeof(DftAniEvent))

	slot5_1:SetTriggerEvent(function (slot0)
		if slot2_1 then
			slot2_1()
		end

		slot5_1:SetTriggerEvent(nil)
	end)
	slot5_1:SetEndEvent(function (slot0)
		setActive(slot4_1, false)
		slot0_1.pools[slot1_1.type .. "Tpl"]:Enqueue(slot4_1)
		slot5_1:SetEndEvent(nil)

		if slot3_1 then
			slot3_1()
		end
	end)
	slot4_1:GetComponent(typeof(Animation)):Play("attire")
	setText(slot4_1.transform:Find("bg/label"), i18n("word_emoji_unlock"))
	setText(slot4_1.transform:Find("bg/Text"), i18n("word_get_emoji", slot1_1.info.item_name))
end

slot0_0.FADE_TIME = 0.4
slot0_0.FADE_OUT_TIME = 1
slot0_0.SHOW_TIME = 1.5
slot0_0.DELAY_TIME = 0.3

slot0_0.UpdateTecpoint = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot7, slot8, slot17, slot18, slot6_1, slot9_1, slot10_1, slot15_1, slot11_1, slot12_1, slot13_1, slot14_1, slot20_1, slot16_1
	slot4 = slot1.info
	slot6_1 = slot4.typeList
	slot7 = slot4.attr
	slot8 = slot4.value
	slot9_1 = slot0_1:GetAndSet("Point", slot0_1.container)
	GetComponent(slot9_1.transform, "CanvasGroup").alpha = 0

	setText(findTF(slot9_1, "PointText"), "+" .. slot4.point)

	slot10_1 = {}

	if slot6_1 then
		for slot14_1 = 1, #slot6_1 do
			local slot21_1
			slot15_1 = slot0_1:GetAndSet("Buff", slot0_1.container)
			GetComponent(slot15_1.transform, "CanvasGroup").alpha = 0
			slot17 = slot15_1.transform:Find("AttrText")
			slot18 = slot15_1.transform:Find("ValueText")

			setImageSprite(slot15_1.transform:Find("TypeImg").transform, GetSpriteFromAtlas("ShipType", "buffitem_tec_" .. slot6_1[slot14_1]))
			setText(slot17.transform, AttributeType.Type2Name(pg.attribute_info_by_type[slot7].name))
			setText(slot18.transform, "+" .. slot8)

			slot21_1 = go(slot15_1)
			slot10_1[slot14_1] = slot21_1
		end
	end

	slot11_1 = function()
		if slot2_1 then
			slot2_1()
		end

		if slot3_1 then
			slot3_1()
		end
	end

	slot12_1 = go(slot9_1)
	slot13_1 = GetComponent(slot9_1, "CanvasGroup")

	slot14_1 = function(slot0)
		slot13_1.alpha = slot0
	end

	slot15_1 = function()
		LeanTween.moveX(rtf(slot12_1), 0, slot0_0.FADE_OUT_TIME)
		LeanTween.value(slot12_1, 1, 0, slot0_0.FADE_OUT_TIME):setOnUpdate(System.Action_float(slot14_1)):setOnComplete(System.Action(function ()
			setActive(slot9_1, false)
			slot0_1.pools.PointTpl:Enqueue(slot9_1)

			if not slot6_1 then
				slot11_1()
			end
		end))
	end

	slot20_1 = slot0_0.FADE_TIME

	LeanTween.value(slot12_1, 0, 1, slot20_1):setOnUpdate(System.Action_float(slot14_1)):setOnComplete(System.Action(function ()
		LeanTween.delayedCall(slot12_1, slot0_0.SHOW_TIME, System.Action(slot15_1))
	end))

	slot16_1 = function(slot0_2, slot1_2, slot2_2)
		local slot3_2, slot4_2, slot5_2
		slot3_2 = GetComponent(slot0_2.transform, "CanvasGroup")

		slot4_2 = function(slot0)
			slot3_2.alpha = slot0
		end

		slot5_2 = function()
			LeanTween.moveX(rtf(slot0_2), 0, slot0_0.FADE_OUT_TIME)
			LeanTween.value(slot0_2, 1, 0, slot0_0.FADE_OUT_TIME):setOnUpdate(System.Action_float(slot4_2)):setOnComplete(System.Action(function ()
				setActive(slot0_2, false)
				slot0_1.pools.BuffTpl:Enqueue(slot0_2)

				if slot2_2 then
					slot11_1()
				end
			end))
		end

		LeanTween.value(slot0_2, 0, 1, slot0_0.FADE_TIME):setOnUpdate(System.Action_float(slot4_2)):setOnComplete(System.Action(function ()
			LeanTween.delayedCall(slot0_2, slot0_0.SHOW_TIME + (slot0_0.FADE_OUT_TIME - slot0_0.DELAY_TIME) * slot1_2, System.Action(slot5_2))
		end))
	end

	for slot20_1, slot21_1 in ipairs(slot10_1) do
		LeanTween.delayedCall(slot12_1, slot20_1 * slot0_0.DELAY_TIME, System.Action(function ()
			slot16_1(slot21_1, slot20_1, slot20_1 == #slot10_1)
		end))
	end
end

slot0_0.UpdateTrophy = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6, slot4_1
	slot4_1 = pg.CriMgr.GetInstance()

	slot4_1:PlaySoundEffect_V3(slot1_1.info.sound or SFX_UI_TIP)

	slot4_1 = slot0_1:GetAndSet(slot1_1.type, slot0_1.container)
	slot5 = pg.medal_template[slot1_1.info.id]

	LoadImageSpriteAsync("medal/s_" .. slot5.icon, slot4_1.transform:Find("content/icon"), true)
	setText(slot4_1.transform:Find("content/name"), slot5.name)
	setText(slot4_1.transform:Find("content/label"), i18n("trophy_achieved"))

	slot6 = slot4_1.transform:Find("content")
	slot6.anchoredPosition = Vector2(-550, 0)

	LeanTween.moveX(rtf(slot6), 0, 0.5)
	LeanTween.moveX(rtf(slot6), -550, 0.5):setDelay(5):setOnComplete(System.Action(function ()
		setActive(slot4_1, false)
		slot0_1.pools[slot1_1.type .. "Tpl"]:Enqueue(slot4_1)

		if slot3_1 then
			slot3_1()
		end
	end))

	if slot2 then
		slot2()
	end
end

slot0_0.UpdateMeta = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot10, slot11, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot21, slot22, slot26, slot7_1, slot8_1, slot20_1, slot25_1, slot23_1, slot24_1
	slot4 = slot1.info
	slot7_1 = slot0_1:GetAndSet("MetaExp", slot0_1.container)
	slot8_1 = slot0_1:GetAndSet("MetaLevel", slot0_1.container)
	slot10, slot11 = MetaCharacterConst.GetMetaCharacterToastPath(MetaCharacterConst.GetMetaShipGroupIDByConfigID(slot4.metaShipVO.configId))

	setImageSprite(slot7_1.transform:Find("ShipImg"), LoadSprite(slot10, slot11))

	slot13 = pg.gameset.meta_skill_exp_max.key_value
	slot14 = slot4.newDayExp
	slot15 = slot4.addDayExp
	slot16 = slot13 <= slot14

	setSlider(slot7_1.transform:Find("Progress"), 0, slot13, slot14)

	slot17 = slot4.curSkillID
	slot18 = slot4.oldSkillLevel
	slot19 = slot4.newSkillLevel
	slot20_1 = slot18 < slot19
	slot21 = slot7_1.transform:Find("ExpFull")
	slot22 = slot7_1.transform:Find("ExpAdd")

	if slot16 then
		setActive(slot21, true)
		setActive(slot22, false)
	else
		setText(slot7_1.transform:Find("ExpAdd/Value"), string.format("+%d", slot15))
		setActive(slot21, false)
		setActive(slot22, slot20_1)
	end

	if slot20_1 then
		setImageSprite(slot8_1.transform:Find("Skill/Icon"), LoadSprite("skillicon/" .. getSkillConfig(slot17).icon))

		slot25_1 = slot8_1.transform:Find("LevelUp")
		slot26 = slot8_1.transform:Find("LevelMax")

		if pg.skill_data_template[slot17].max_level <= slot19 then
			setActive(slot25_1, false)
			setActive(slot26, true)
		else
			setText(slot8_1.transform:Find("LevelUp/Value"), string.format("+%d", slot19 - slot18))
			setActive(slot25_1, true)
			setActive(slot26, false)
		end
	end

	slot23_1 = function()
		if slot2_1 then
			slot2_1()
		end

		if slot3_1 then
			slot3_1()
		end
	end

	slot24_1 = GetComponent(slot7_1, "CanvasGroup")
	slot25_1 = GetComponent(slot8_1, "CanvasGroup")
	slot24_1.alpha = 0
	slot25_1.alpha = 0

	if slot16 or slot20_1 then
		local slot27_1, slot28_1
		slot27_1 = function(slot0)
			slot24_1.alpha = slot0
		end

		slot28_1 = function()
			LeanTween.moveX(rtf(slot7_1.transform), 0, slot0_0.FADE_OUT_TIME)
			LeanTween.value(slot7_1, 1, 0, slot0_0.FADE_OUT_TIME):setOnUpdate(System.Action_float(slot27_1)):setOnComplete(System.Action(function ()
				slot0_1.pools.MetaExpTpl:Enqueue(slot7_1)

				if not slot20_1 then
					slot0_1.pools.MetaLevelTpl:Enqueue(slot8_1)
					slot23_1()
				end
			end))
		end

		LeanTween.value(slot7_1, 0, 1, slot0_0.FADE_TIME):setOnUpdate(System.Action_float(slot27_1)):setOnComplete(System.Action(function ()
			LeanTween.delayedCall(slot7_1, slot0_0.SHOW_TIME, System.Action(slot28_1))
		end))
	end

	if slot20_1 then
		local slot27_1_1, slot28_1_1, slot29_1
		slot27_1_1 = function(slot0)
			slot25_1.alpha = slot0
		end

		slot28_1_1 = function()
			LeanTween.moveX(rtf(slot8_1.transform), 0, slot0_0.FADE_OUT_TIME)
			LeanTween.value(slot8_1, 1, 0, slot0_0.FADE_OUT_TIME):setOnUpdate(System.Action_float(slot27_1_1)):setOnComplete(System.Action(function ()
				slot0_1.pools.MetaLevelTpl:Enqueue(slot8_1)
				slot23_1()
			end))
		end

		slot29_1 = function()
			LeanTween.delayedCall(slot8_1, slot0_0.SHOW_TIME, System.Action(slot28_1_1))
		end

		LeanTween.delayedCall(slot8_1, slot0_0.DELAY_TIME, System.Action(function ()
			LeanTween.value(slot8_1, 0, 1, slot0_0.FADE_TIME):setOnUpdate(System.Action_float(slot27_1_1)):setOnComplete(System.Action(slot29_1))
		end))
	end
end

slot0_0.UpdateCrusing = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot8, slot7_1, slot9_1
	slot4 = slot1_1.info
	slot7_1 = pg.CriMgr.GetInstance()

	slot7_1:PlaySoundEffect_V3(slot1_1.info.sound or SFX_UI_TIP)

	slot7_1 = tf(slot0_1:GetAndSet(slot1_1.type, slot0_1.container))
	slot8 = Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot4.ptId
	})

	LoadImageSpriteAtlasAsync(slot8:getIcon(), "", slot7_1:Find("PointIcon"), true)
	setText(slot7_1:Find("info/name"), slot8:getName())
	setText(slot7_1:Find("info/pt"), "+" .. slot4.ptCount)
	setAnchoredPosition(slot7_1, {
		x = slot7_1.rect.width
	})

	slot9_1 = GetComponent(slot7_1, typeof(CanvasGroup))

	LeanTween.alphaCanvas(slot9_1, 1, 0.5):setFrom(0):setOnComplete(System.Action(function ()
		LeanTween.alphaCanvas(slot9_1, 0, 0.5):setDelay(5):setOnComplete(System.Action(function ()
			setActive(slot7_1, false)
			slot0_1.pools[slot1_1.type .. "Tpl"]:Enqueue(go(slot7_1))

			if slot3_1 then
				slot3_1()
			end
		end))

		if slot2_1 then
			slot2_1()
		end
	end))
end

slot0_0.UpdateVote = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot7, slot8_1, slot9_1
	slot4 = slot1_1.info
	slot7 = Drop.New({
		type = DROP_TYPE_ITEM,
		id = slot4.ptId
	})
	slot8_1 = tf(slot0_1:GetAndSet(slot1_1.type, slot0_1.container))

	LoadImageSpriteAtlasAsync(slot7:getIcon(), "", slot8_1:Find("PointIcon"), true)
	setText(slot8_1:Find("info/name"), slot7:getName())
	setText(slot8_1:Find("info/pt"), "+" .. slot4.ptCount)
	setAnchoredPosition(slot8_1, {
		x = slot8_1.rect.width
	})

	slot9_1 = GetComponent(slot8_1, typeof(CanvasGroup))

	LeanTween.alphaCanvas(slot9_1, 1, 0.5):setFrom(0):setOnComplete(System.Action(function ()
		LeanTween.alphaCanvas(slot9_1, 0, 0.5):setDelay(5):setOnComplete(System.Action(function ()
			setActive(slot8_1, false)
			slot0_1.pools[slot1_1.type .. "Tpl"]:Enqueue(go(slot8_1))

			if slot3_1 then
				slot3_1()
			end
		end))

		if slot2_1 then
			slot2_1()
		end
	end))
end

slot0_0.UpdateCover = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot4_1 = slot0_1:GetAndSet(slot1_1.type, slot0_1.container)
	slot5_1 = slot4_1:GetComponent(typeof(DftAniEvent))

	slot5_1:SetTriggerEvent(function (slot0)
		if slot2_1 then
			slot2_1()
		end

		slot5_1:SetTriggerEvent(nil)
	end)
	slot5_1:SetEndEvent(function (slot0)
		setActive(slot4_1, false)
		slot0_1.pools[slot1_1.type .. "Tpl"]:Enqueue(slot4_1)
		slot5_1:SetEndEvent(nil)

		if slot3_1 then
			slot3_1()
		end
	end)
	slot4_1:GetComponent(typeof(Animation)):Play("attire")
	setText(slot4_1.transform:Find("bg/Text"), HXSet.hxLan(slot1_1.info:getConfig("get_tips")))
end

slot0_0.Dispose = function(slot0)
	setActive(slot0._tf, false)
	slot0:ResetUIDandHistory()

	for slot4, slot5 in pairs(slot0.pools) do
		slot5:Clear(false)
	end
end
